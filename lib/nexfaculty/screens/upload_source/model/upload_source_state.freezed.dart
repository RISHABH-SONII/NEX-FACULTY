// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_source_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UploadSourceState {
  List<String> get uploadedFiles => throw _privateConstructorUsedError;
  bool get isUploading => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of UploadSourceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UploadSourceStateCopyWith<UploadSourceState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadSourceStateCopyWith<$Res> {
  factory $UploadSourceStateCopyWith(
    UploadSourceState value,
    $Res Function(UploadSourceState) then,
  ) = _$UploadSourceStateCopyWithImpl<$Res, UploadSourceState>;
  @useResult
  $Res call({
    List<String> uploadedFiles,
    bool isUploading,
    String? errorMessage,
  });
}

/// @nodoc
class _$UploadSourceStateCopyWithImpl<$Res, $Val extends UploadSourceState>
    implements $UploadSourceStateCopyWith<$Res> {
  _$UploadSourceStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadSourceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uploadedFiles = null,
    Object? isUploading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            uploadedFiles: null == uploadedFiles
                ? _value.uploadedFiles
                : uploadedFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isUploading: null == isUploading
                ? _value.isUploading
                : isUploading // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$UploadSourceStateImplCopyWith<$Res>
    implements $UploadSourceStateCopyWith<$Res> {
  factory _$$UploadSourceStateImplCopyWith(
    _$UploadSourceStateImpl value,
    $Res Function(_$UploadSourceStateImpl) then,
  ) = __$$UploadSourceStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> uploadedFiles,
    bool isUploading,
    String? errorMessage,
  });
}

/// @nodoc
class __$$UploadSourceStateImplCopyWithImpl<$Res>
    extends _$UploadSourceStateCopyWithImpl<$Res, _$UploadSourceStateImpl>
    implements _$$UploadSourceStateImplCopyWith<$Res> {
  __$$UploadSourceStateImplCopyWithImpl(
    _$UploadSourceStateImpl _value,
    $Res Function(_$UploadSourceStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UploadSourceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uploadedFiles = null,
    Object? isUploading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$UploadSourceStateImpl(
        uploadedFiles: null == uploadedFiles
            ? _value._uploadedFiles
            : uploadedFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isUploading: null == isUploading
            ? _value.isUploading
            : isUploading // ignore: cast_nullable_to_non_nullable
                  as bool,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UploadSourceStateImpl implements _UploadSourceState {
  const _$UploadSourceStateImpl({
    final List<String> uploadedFiles = const [],
    this.isUploading = false,
    this.errorMessage,
  }) : _uploadedFiles = uploadedFiles;

  final List<String> _uploadedFiles;
  @override
  @JsonKey()
  List<String> get uploadedFiles {
    if (_uploadedFiles is EqualUnmodifiableListView) return _uploadedFiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_uploadedFiles);
  }

  @override
  @JsonKey()
  final bool isUploading;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'UploadSourceState(uploadedFiles: $uploadedFiles, isUploading: $isUploading, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadSourceStateImpl &&
            const DeepCollectionEquality().equals(
              other._uploadedFiles,
              _uploadedFiles,
            ) &&
            (identical(other.isUploading, isUploading) ||
                other.isUploading == isUploading) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_uploadedFiles),
    isUploading,
    errorMessage,
  );

  /// Create a copy of UploadSourceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadSourceStateImplCopyWith<_$UploadSourceStateImpl> get copyWith =>
      __$$UploadSourceStateImplCopyWithImpl<_$UploadSourceStateImpl>(
        this,
        _$identity,
      );
}

abstract class _UploadSourceState implements UploadSourceState {
  const factory _UploadSourceState({
    final List<String> uploadedFiles,
    final bool isUploading,
    final String? errorMessage,
  }) = _$UploadSourceStateImpl;

  @override
  List<String> get uploadedFiles;
  @override
  bool get isUploading;
  @override
  String? get errorMessage;

  /// Create a copy of UploadSourceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadSourceStateImplCopyWith<_$UploadSourceStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
