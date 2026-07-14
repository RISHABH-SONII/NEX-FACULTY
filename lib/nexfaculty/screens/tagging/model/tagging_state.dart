import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tagging_state.freezed.dart';

@freezed
class TaggingState with _$TaggingState {
  const factory TaggingState({
    @Default(0) int currentPageIndex,
    @Default({}) Map<int, Size> imageSizes, // original sizes per page index
    @Default(1.0) double zoomScale,
    @Default(Offset.zero) Offset panOffset,
    @Default(false) bool isDrawing,
    Rect? currentDrawingRect,
    @Default([]) List<String> uploadedFiles,
    String? errorMessage,
  }) = _TaggingState;
}
