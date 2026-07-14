// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tagging_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$TaggingState {
  int get currentPageIndex => throw _privateConstructorUsedError;
  Map<int, Size> get imageSizes =>
      throw _privateConstructorUsedError; // original sizes per page index
  double get zoomScale => throw _privateConstructorUsedError;
  Offset get panOffset => throw _privateConstructorUsedError;
  bool get isDrawing => throw _privateConstructorUsedError;
  Rect? get currentDrawingRect => throw _privateConstructorUsedError;
  List<String> get uploadedFiles => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of TaggingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaggingStateCopyWith<TaggingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaggingStateCopyWith<$Res> {
  factory $TaggingStateCopyWith(
    TaggingState value,
    $Res Function(TaggingState) then,
  ) = _$TaggingStateCopyWithImpl<$Res, TaggingState>;
  @useResult
  $Res call({
    int currentPageIndex,
    Map<int, Size> imageSizes,
    double zoomScale,
    Offset panOffset,
    bool isDrawing,
    Rect? currentDrawingRect,
    List<String> uploadedFiles,
    String? errorMessage,
  });
}

/// @nodoc
class _$TaggingStateCopyWithImpl<$Res, $Val extends TaggingState>
    implements $TaggingStateCopyWith<$Res> {
  _$TaggingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaggingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPageIndex = null,
    Object? imageSizes = null,
    Object? zoomScale = null,
    Object? panOffset = null,
    Object? isDrawing = null,
    Object? currentDrawingRect = freezed,
    Object? uploadedFiles = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            currentPageIndex: null == currentPageIndex
                ? _value.currentPageIndex
                : currentPageIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            imageSizes: null == imageSizes
                ? _value.imageSizes
                : imageSizes // ignore: cast_nullable_to_non_nullable
                      as Map<int, Size>,
            zoomScale: null == zoomScale
                ? _value.zoomScale
                : zoomScale // ignore: cast_nullable_to_non_nullable
                      as double,
            panOffset: null == panOffset
                ? _value.panOffset
                : panOffset // ignore: cast_nullable_to_non_nullable
                      as Offset,
            isDrawing: null == isDrawing
                ? _value.isDrawing
                : isDrawing // ignore: cast_nullable_to_non_nullable
                      as bool,
            currentDrawingRect: freezed == currentDrawingRect
                ? _value.currentDrawingRect
                : currentDrawingRect // ignore: cast_nullable_to_non_nullable
                      as Rect?,
            uploadedFiles: null == uploadedFiles
                ? _value.uploadedFiles
                : uploadedFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaggingStateImplCopyWith<$Res>
    implements $TaggingStateCopyWith<$Res> {
  factory _$$TaggingStateImplCopyWith(
    _$TaggingStateImpl value,
    $Res Function(_$TaggingStateImpl) then,
  ) = __$$TaggingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int currentPageIndex,
    Map<int, Size> imageSizes,
    double zoomScale,
    Offset panOffset,
    bool isDrawing,
    Rect? currentDrawingRect,
    List<String> uploadedFiles,
    String? errorMessage,
  });
}

/// @nodoc
class __$$TaggingStateImplCopyWithImpl<$Res>
    extends _$TaggingStateCopyWithImpl<$Res, _$TaggingStateImpl>
    implements _$$TaggingStateImplCopyWith<$Res> {
  __$$TaggingStateImplCopyWithImpl(
    _$TaggingStateImpl _value,
    $Res Function(_$TaggingStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TaggingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPageIndex = null,
    Object? imageSizes = null,
    Object? zoomScale = null,
    Object? panOffset = null,
    Object? isDrawing = null,
    Object? currentDrawingRect = freezed,
    Object? uploadedFiles = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$TaggingStateImpl(
        currentPageIndex: null == currentPageIndex
            ? _value.currentPageIndex
            : currentPageIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        imageSizes: null == imageSizes
            ? _value._imageSizes
            : imageSizes // ignore: cast_nullable_to_non_nullable
                  as Map<int, Size>,
        zoomScale: null == zoomScale
            ? _value.zoomScale
            : zoomScale // ignore: cast_nullable_to_non_nullable
                  as double,
        panOffset: null == panOffset
            ? _value.panOffset
            : panOffset // ignore: cast_nullable_to_non_nullable
                  as Offset,
        isDrawing: null == isDrawing
            ? _value.isDrawing
            : isDrawing // ignore: cast_nullable_to_non_nullable
                  as bool,
        currentDrawingRect: freezed == currentDrawingRect
            ? _value.currentDrawingRect
            : currentDrawingRect // ignore: cast_nullable_to_non_nullable
                  as Rect?,
        uploadedFiles: null == uploadedFiles
            ? _value._uploadedFiles
            : uploadedFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$TaggingStateImpl implements _TaggingState {
  const _$TaggingStateImpl({
    this.currentPageIndex = 0,
    final Map<int, Size> imageSizes = const {},
    this.zoomScale = 1.0,
    this.panOffset = Offset.zero,
    this.isDrawing = false,
    this.currentDrawingRect,
    final List<String> uploadedFiles = const [],
    this.errorMessage,
  }) : _imageSizes = imageSizes,
       _uploadedFiles = uploadedFiles;

  @override
  @JsonKey()
  final int currentPageIndex;
  final Map<int, Size> _imageSizes;
  @override
  @JsonKey()
  Map<int, Size> get imageSizes {
    if (_imageSizes is EqualUnmodifiableMapView) return _imageSizes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_imageSizes);
  }

  // original sizes per page index
  @override
  @JsonKey()
  final double zoomScale;
  @override
  @JsonKey()
  final Offset panOffset;
  @override
  @JsonKey()
  final bool isDrawing;
  @override
  final Rect? currentDrawingRect;
  final List<String> _uploadedFiles;
  @override
  @JsonKey()
  List<String> get uploadedFiles {
    if (_uploadedFiles is EqualUnmodifiableListView) return _uploadedFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_uploadedFiles);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'TaggingState(currentPageIndex: $currentPageIndex, imageSizes: $imageSizes, zoomScale: $zoomScale, panOffset: $panOffset, isDrawing: $isDrawing, currentDrawingRect: $currentDrawingRect, uploadedFiles: $uploadedFiles, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaggingStateImpl &&
            (identical(other.currentPageIndex, currentPageIndex) ||
                other.currentPageIndex == currentPageIndex) &&
            const DeepCollectionEquality().equals(
              other._imageSizes,
              _imageSizes,
            ) &&
            (identical(other.zoomScale, zoomScale) ||
                other.zoomScale == zoomScale) &&
            (identical(other.panOffset, panOffset) ||
                other.panOffset == panOffset) &&
            (identical(other.isDrawing, isDrawing) ||
                other.isDrawing == isDrawing) &&
            (identical(other.currentDrawingRect, currentDrawingRect) ||
                other.currentDrawingRect == currentDrawingRect) &&
            const DeepCollectionEquality().equals(
              other._uploadedFiles,
              _uploadedFiles,
            ) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentPageIndex,
    const DeepCollectionEquality().hash(_imageSizes),
    zoomScale,
    panOffset,
    isDrawing,
    currentDrawingRect,
    const DeepCollectionEquality().hash(_uploadedFiles),
    errorMessage,
  );

  /// Create a copy of TaggingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaggingStateImplCopyWith<_$TaggingStateImpl> get copyWith =>
      __$$TaggingStateImplCopyWithImpl<_$TaggingStateImpl>(this, _$identity);
}

abstract class _TaggingState implements TaggingState {
  const factory _TaggingState({
    final int currentPageIndex,
    final Map<int, Size> imageSizes,
    final double zoomScale,
    final Offset panOffset,
    final bool isDrawing,
    final Rect? currentDrawingRect,
    final List<String> uploadedFiles,
    final String? errorMessage,
  }) = _$TaggingStateImpl;

  @override
  int get currentPageIndex;
  @override
  Map<int, Size> get imageSizes; // original sizes per page index
  @override
  double get zoomScale;
  @override
  Offset get panOffset;
  @override
  bool get isDrawing;
  @override
  Rect? get currentDrawingRect;
  @override
  List<String> get uploadedFiles;
  @override
  String? get errorMessage;

  /// Create a copy of TaggingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaggingStateImplCopyWith<_$TaggingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
