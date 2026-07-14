import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../../tagging/controller/tagging_controller.dart';
import '../../../services/pdf_rasterizer.dart';

/// Raster cache for review PDFs on web: maps filePath -> PNG bytes
final _reviewRasterProvider = StateProvider<Map<String, Uint8List>>((ref) => {});

class ReviewCanvas extends ConsumerStatefulWidget {
  const ReviewCanvas({super.key, required this.question});
  final dynamic question;

  @override
  ConsumerState<ReviewCanvas> createState() => _ReviewCanvasState();
}

class _ReviewCanvasState extends ConsumerState<ReviewCanvas> {
  bool _rasterizing = false;

  @override
  Widget build(BuildContext context) {
    if (widget.question.tags.isEmpty) {
      return Container(
        color: AppColors.gray200,
        child: Center(
          child: Text(
            AppStrings.noTaggingDataAvailable,
            style: TextStyle(color: AppColors.gray400, fontSize: 16.sp),
          ),
        ),
      );
    }

    final firstTag = widget.question.tags.first as TagRegion;
    final imagePath = firstTag.source.filePath;
    final isPdf = imagePath.toLowerCase().endsWith('.pdf');

    final webCache = ref.watch(webFileCacheProvider);
    final rasterCache = ref.watch(_reviewRasterProvider);

    // On web: trigger rasterization for PDFs if bytes are cached
    if (kIsWeb && isPdf && webCache.containsKey(imagePath) &&
        !rasterCache.containsKey(imagePath) && !_rasterizing) {
      _rasterizing = true;
      rasterizePdfPage(webCache[imagePath]!, 0).then((bytes) {
        if (bytes != null && mounted) {
          ref.read(_reviewRasterProvider.notifier).update((s) => {...s, imagePath: bytes});
        }
        _rasterizing = false;
      });
    }

    return Container(
      color: AppColors.gray200,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(40.r),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final displaySize = Size(
                constraints.maxWidth.clamp(0, 700),
                constraints.maxHeight.clamp(0, 900),
              );

              return Stack(
                children: [
                  SizedBox(
                    width: displaySize.width,
                    height: displaySize.height,
                    child: _buildDocumentWidget(imagePath, isPdf, webCache, rasterCache, displaySize),
                  ),

                  ...widget.question.tags.map(
                    (tag) => _buildTagOverlay(tag as TagRegion, imagePath, displaySize),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentWidget(
    String path,
    bool isPdf,
    Map<String, Uint8List> webCache,
    Map<String, Uint8List> rasterCache,
    Size displaySize,
  ) {
    if (path.startsWith('assets/')) {
      return Image.asset(path, fit: BoxFit.contain, width: displaySize.width, height: displaySize.height);
    }

    if (kIsWeb) {
      if (isPdf) {
        if (rasterCache.containsKey(path)) {
          return Image.memory(rasterCache[path]!, fit: BoxFit.contain, width: displaySize.width, height: displaySize.height);
        }
        if (webCache.containsKey(path)) {
          // PDF bytes cached but not yet rasterized â€” show loading
          return const Center(child: CircularProgressIndicator());
        }
        // Bytes not in cache at all (different session) â€” show placeholder
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.picture_as_pdf, size: 64, color: AppColors.redAccent),
              SizedBox(height: 12.h),
              Text('PDF preview not available\n(re-upload to regenerate)', textAlign: TextAlign.center, style: TextStyle(color: AppColors.gray500)),
            ],
          ),
        );
      } else {
        // Image
        if (webCache.containsKey(path)) {
          return Image.memory(webCache[path]!, fit: BoxFit.contain, width: displaySize.width, height: displaySize.height);
        }
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.image_not_supported, size: 64, color: AppColors.gray400),
              SizedBox(height: 12.h),
              Text('Image preview not available\n(re-upload to regenerate)', textAlign: TextAlign.center, style: TextStyle(color: AppColors.gray500)),
            ],
          ),
        );
      }
    } else {
      // Native
      if (isPdf) {
        return const Center(child: Text('PDF review not implemented on native yet.'));
      }
      return Image.file(File(path), fit: BoxFit.contain, width: displaySize.width, height: displaySize.height);
    }
  }

  Widget _buildTagOverlay(TagRegion tag, String path, Size containerSize) {
    final taggingState = ref.read(taggingControllerProvider);
    final fileIndex = taggingState.uploadedFiles.indexOf(path);
    final imageSize = fileIndex != -1 ? taggingState.imageSizes[fileIndex] : null;

    Size renderedSize = containerSize;
    Offset renderedOffset = Offset.zero;

    if (imageSize != null) {
      final double scaleX = containerSize.width / imageSize.width;
      final double scaleY = containerSize.height / imageSize.height;
      final double scale = scaleX < scaleY ? scaleX : scaleY;
      renderedSize = Size(imageSize.width * scale, imageSize.height * scale);
      renderedOffset = Offset(
        (containerSize.width - renderedSize.width) / 2,
        (containerSize.height - renderedSize.height) / 2,
      );
    }

    final bool isIgnore = tag.type == MetadataType.ignoreArea.name;
    final color = _getTagColor(tag.type);
    
    return Positioned(
      left: tag.region.x * renderedSize.width + renderedOffset.dx,
      top: tag.region.y * renderedSize.height + renderedOffset.dy,
      width: tag.region.width * renderedSize.width,
      height: tag.region.height * renderedSize.height,
      child: Container(
        decoration: BoxDecoration(
          color: isIgnore 
              ? AppColors.black.withValues(alpha: 0.6) // Darker for ignore (redacted look)
              : color.withValues(alpha: 0.2),
          border: Border.all(
            color: color, 
            width: isIgnore ? 1 : 2,
            style: isIgnore ? BorderStyle.solid : BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            color: color,
            child: Text(
              tag.type.contains('_')
                  ? 'OPTION ${tag.type.split('_')[1]}'
                  : tag.type.replaceAll('Area', '').toUpperCase(),
              style: TextStyle(
                color: AppColors.white, 
                fontSize: 7.sp, 
                fontWeight: FontWeight.bold,
                decoration: isIgnore ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getTagColor(String type) {
    if (type.startsWith(MetadataType.optionArea.name)) return AppColors.orange;
    if (type == MetadataType.questionArea.name) return AppColors.red;
    if (type == MetadataType.correctAnswerArea.name) return AppColors.green;
    if (type == MetadataType.numericalAnswerArea.name) return AppColors.green;
    if (type == MetadataType.solutionArea.name) return AppColors.purple;
    if (type == MetadataType.ignoreArea.name) return AppColors.gray500;
    return AppColors.blueBright;
  }
}

