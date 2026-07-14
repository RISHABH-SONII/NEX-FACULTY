import 'dart:typed_data';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/upload_source_state.dart';

part 'upload_source_controller.g.dart';

// Provider to temporarily cache file bytes for Web preview
final webFileCacheProvider = StateProvider<Map<String, Uint8List>>((ref) => {});

@riverpod
class UploadSourceController extends _$UploadSourceController {
  @override
  UploadSourceState build() {
    return const UploadSourceState();
  }

  Future<void> pickFiles() async {
    state = state.copyWith(isUploading: true, errorMessage: null);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
        allowMultiple: true,
      );

      if (result == null) {
        state = state.copyWith(isUploading: false);
        return;
      }

      // On Flutter Web, result.paths is null. We must use result.files.map((f) => f.name).
      final newFiles = result.files.map((f) => f.name).toList();
      
      // Save bytes to cache for Web preview
      final currentCache = ref.read(webFileCacheProvider);
      final updatedCache = Map<String, Uint8List>.from(currentCache);
      for (var file in result.files) {
        if (file.bytes != null) {
          updatedCache[file.name] = file.bytes!;
        }
      }
      ref.read(webFileCacheProvider.notifier).state = updatedCache;
      final hasPdf = newFiles.any((f) => f.toLowerCase().endsWith('.pdf'));
      final hasImages = newFiles.any((f) => !f.toLowerCase().endsWith('.pdf'));

      // Rule: No mixing PDF and Images
      if (hasPdf && hasImages) {
        state = state.copyWith(isUploading: false, errorMessage: 'Cannot upload PDF and Images together.');
        return;
      }

      // Rule: If list already has files, must match type
      if (state.uploadedFiles.isNotEmpty) {
        final existingIsPdf = state.uploadedFiles.any((f) => f.toLowerCase().endsWith('.pdf'));
        if (existingIsPdf || hasPdf) {
          state = state.copyWith(isUploading: false, errorMessage: 'PDF must be uploaded alone.');
          return;
        }
      }

      // Rule: Only 1 PDF allowed
      if (hasPdf && newFiles.length > 1) {
        state = state.copyWith(isUploading: false, errorMessage: 'Only one PDF allowed per submission.');
        return;
      }

      state = state.copyWith(
        uploadedFiles: [...state.uploadedFiles, ...newFiles],
        isUploading: false,
      );
    } catch (e) {
      state = state.copyWith(isUploading: false, errorMessage: 'Failed to pick files');
    }
  }

  void removeFile(int index) {
    final newList = List<String>.from(state.uploadedFiles)..removeAt(index);
    state = state.copyWith(uploadedFiles: newList);
  }

  void reorderFiles(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final newList = List<String>.from(state.uploadedFiles);
    final item = newList.removeAt(oldIndex);
    newList.insert(newIndex, item);
    state = state.copyWith(uploadedFiles: newList);
  }
}
