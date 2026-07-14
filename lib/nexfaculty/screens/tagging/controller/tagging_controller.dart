import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';
import 'package:collection/collection.dart';
import '../model/tagging_state.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../upload_source/controller/upload_source_controller.dart';

part 'tagging_controller.g.dart';

/// Cache: maps "filePath_pageIndex" -> rasterized PNG bytes
final rasterCacheProvider = StateProvider<Map<String, Uint8List>>((ref) => {});

final pdfPageCountProvider = FutureProvider<int>((ref) async {
  print('pdfPageCountProvider: computing page count');
  final uploadedFiles = ref.watch(
    submissionDraftControllerProvider.select((s) => s.uploadedFiles),
  );
  if (uploadedFiles.isEmpty) return 0;
  final firstFile = uploadedFiles.first;
  if (!firstFile.toLowerCase().endsWith('.pdf')) {
    return uploadedFiles.length;
  }

  try {
    if (kIsWeb) {
      final webCache = ref.watch(webFileCacheProvider);
      final bytes = webCache[firstFile];
      if (bytes != null) {
        final doc = PdfDocument(inputBytes: bytes);
        final count = doc.pages.count;
        doc.dispose();
        return count;
      }
    } else {
      final bytes = await File(firstFile).readAsBytes();
      final doc = PdfDocument(inputBytes: bytes);
      final count = doc.pages.count;
      doc.dispose();
      return count;
    }
  } catch (e) {
    debugPrint('Error getting PDF page count: $e');
  }
  return 1;
});

@riverpod
class TaggingController extends _$TaggingController {
  List<String>? _lastFiles;
  TaggingState? _lastState;

  @override
  set state(TaggingState value) {
    super.state = value;
    _lastState = value;
  }

  @override
  TaggingState build() {
    print('TaggingController build() called');
    final uploadedFiles = ref.watch(
      submissionDraftControllerProvider.select((s) => s.uploadedFiles),
    );

    final listEquals = const ListEquality().equals(_lastFiles, uploadedFiles);
    if (listEquals && _lastState != null) {
      print('TaggingController: files are identical, preserving previous state');
      return _lastState!;
    }

    print('TaggingController: files changed or first build, resetting state');
    _lastFiles = uploadedFiles;
    final newState = TaggingState(uploadedFiles: uploadedFiles);
    _lastState = newState;
    return newState;
  }

  void setPageIndex(int index) {
    print('TaggingController setPageIndex() to $index');
    state = state.copyWith(currentPageIndex: index);
  }

  Future<void> updateImageSize(int index, String path, {ui.Size? knownSize, Uint8List? bytes}) async {
    if (state.imageSizes.containsKey(index) && (knownSize == null || state.imageSizes[index] == knownSize)) {
      return;
    }

    if (knownSize != null) {
      print('TaggingController updateImageSize() for page $index: $knownSize');
      state = state.copyWith(imageSizes: {...state.imageSizes, index: knownSize});
      return;
    }

    try {
      final ui.Image uiImage;
      if (bytes != null) {
        final completer = Completer<ui.Image>();
        ui.decodeImageFromList(bytes, (img) => completer.complete(img));
        uiImage = await completer.future;
      } else {
        if (kIsWeb) return; // Cannot use File on web
        final completer = Completer<ui.Image>();
        final image = Image.file(File(path));
        image.image.resolve(const ImageConfiguration()).addListener(
          ImageStreamListener((info, _) => completer.complete(info.image)),
        );
        uiImage = await completer.future;
      }

      final size = Size(uiImage.width.toDouble(), uiImage.height.toDouble());
      print('TaggingController updateImageSize() (decoded) for page $index: $size');
      state = state.copyWith(
        imageSizes: {...state.imageSizes, index: size},
      );
    } catch (e) {
      debugPrint('Error getting image size: $e');
    }
  }


  void startDrawing(Offset start) {
    state = state.copyWith(isDrawing: true, currentDrawingRect: Rect.fromPoints(start, start));
  }

  void updateDrawing(Offset current) {
    if (state.currentDrawingRect == null) return;
    state = state.copyWith(
      currentDrawingRect: Rect.fromPoints(state.currentDrawingRect!.topLeft, current),
    );
  }

  void endDrawing(Rect rect, Size viewSize) {
    if (rect.width < 10 || rect.height < 10) {
      state = state.copyWith(isDrawing: false, currentDrawingRect: null);
      return;
    }
    state = state.copyWith(isDrawing: false, currentDrawingRect: rect);
  }

  void cancelDrawing() {
    state = state.copyWith(isDrawing: false, currentDrawingRect: null);
  }

  /// Normalizes a logical rect to 0-1 relative coordinates based on original image size
  CoordinateRegion normalizeRect(Rect rect, Size containerSize) {
    final imageSize = state.imageSizes[state.currentPageIndex];
    if (imageSize == null || imageSize.width == 0 || imageSize.height == 0) {
      // Fallback: normalize to container size
      return CoordinateRegion(
        x: (rect.left / containerSize.width).clamp(0, 1),
        y: (rect.top / containerSize.height).clamp(0, 1),
        width: (rect.width / containerSize.width).clamp(0, 1),
        height: (rect.height / containerSize.height).clamp(0, 1),
      );
    }

    // Calculate the rendered image dimensions within the BoxFit.contain container
    final double scaleX = containerSize.width / imageSize.width;
    final double scaleY = containerSize.height / imageSize.height;
    final double scale = scaleX < scaleY ? scaleX : scaleY;

    final Size renderedSize = Size(imageSize.width * scale, imageSize.height * scale);
    final Offset renderedOffset = Offset(
      (containerSize.width - renderedSize.width) / 2,
      (containerSize.height - renderedSize.height) / 2,
    );

    // Shift rect to be relative to rendered image top-left
    final Rect relative = rect.shift(-renderedOffset);

    // Normalize to 0-1 by dividing by rendered image size (= original * scale)
    return CoordinateRegion(
      x: (relative.left / renderedSize.width).clamp(0.0, 1.0),
      y: (relative.top / renderedSize.height).clamp(0.0, 1.0),
      width: (relative.width / renderedSize.width).clamp(0.0, 1.0),
      height: (relative.height / renderedSize.height).clamp(0.0, 1.0),
    );
  }

  /// Checks if a new tag overlaps with existing tags (except ignoreArea)
  bool checkOverlap(CoordinateRegion newRegion, List<TagRegion> existingTags, MetadataType type) {
    if (type == MetadataType.ignoreArea) return false; // Ignore areas can overlap

    final newRect = Rect.fromLTWH(newRegion.x, newRegion.y, newRegion.width, newRegion.height);
    
    for (final tag in existingTags) {
      if (tag.type == MetadataType.ignoreArea.name) continue;
      
      // Only check for overlap if the tag is on the same file/page
      if (tag.source.filePath != state.uploadedFiles[state.currentPageIndex]) continue;
      
      final existingRect = Rect.fromLTWH(tag.region.x, tag.region.y, tag.region.width, tag.region.height);
      if (newRect.overlaps(existingRect)) {
        return true;
      }
    }
    return false;
  }
}
