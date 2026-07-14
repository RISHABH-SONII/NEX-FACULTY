import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_source_state.freezed.dart';

@freezed
class UploadSourceState with _$UploadSourceState {
  const factory UploadSourceState({
    @Default([]) List<String> uploadedFiles,
    @Default(false) bool isUploading,
    String? errorMessage,
  }) = _UploadSourceState;
}
