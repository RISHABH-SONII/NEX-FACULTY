// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$QuestionListState {
  String get searchQuery => throw _privateConstructorUsedError;
  String? get filterSubject => throw _privateConstructorUsedError;
  String? get filterExam => throw _privateConstructorUsedError;
  QuestionType? get filterType => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of QuestionListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionListStateCopyWith<QuestionListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionListStateCopyWith<$Res> {
  factory $QuestionListStateCopyWith(
    QuestionListState value,
    $Res Function(QuestionListState) then,
  ) = _$QuestionListStateCopyWithImpl<$Res, QuestionListState>;
  @useResult
  $Res call({
    String searchQuery,
    String? filterSubject,
    String? filterExam,
    QuestionType? filterType,
    bool isLoading,
    String? errorMessage,
  });
}

/// @nodoc
class _$QuestionListStateCopyWithImpl<$Res, $Val extends QuestionListState>
    implements $QuestionListStateCopyWith<$Res> {
  _$QuestionListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchQuery = null,
    Object? filterSubject = freezed,
    Object? filterExam = freezed,
    Object? filterType = freezed,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            searchQuery: null == searchQuery
                ? _value.searchQuery
                : searchQuery // ignore: cast_nullable_to_non_nullable
                      as String,
            filterSubject: freezed == filterSubject
                ? _value.filterSubject
                : filterSubject // ignore: cast_nullable_to_non_nullable
                      as String?,
            filterExam: freezed == filterExam
                ? _value.filterExam
                : filterExam // ignore: cast_nullable_to_non_nullable
                      as String?,
            filterType: freezed == filterType
                ? _value.filterType
                : filterType // ignore: cast_nullable_to_non_nullable
                      as QuestionType?,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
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
abstract class _$$QuestionListStateImplCopyWith<$Res>
    implements $QuestionListStateCopyWith<$Res> {
  factory _$$QuestionListStateImplCopyWith(
    _$QuestionListStateImpl value,
    $Res Function(_$QuestionListStateImpl) then,
  ) = __$$QuestionListStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String searchQuery,
    String? filterSubject,
    String? filterExam,
    QuestionType? filterType,
    bool isLoading,
    String? errorMessage,
  });
}

/// @nodoc
class __$$QuestionListStateImplCopyWithImpl<$Res>
    extends _$QuestionListStateCopyWithImpl<$Res, _$QuestionListStateImpl>
    implements _$$QuestionListStateImplCopyWith<$Res> {
  __$$QuestionListStateImplCopyWithImpl(
    _$QuestionListStateImpl _value,
    $Res Function(_$QuestionListStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchQuery = null,
    Object? filterSubject = freezed,
    Object? filterExam = freezed,
    Object? filterType = freezed,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$QuestionListStateImpl(
        searchQuery: null == searchQuery
            ? _value.searchQuery
            : searchQuery // ignore: cast_nullable_to_non_nullable
                  as String,
        filterSubject: freezed == filterSubject
            ? _value.filterSubject
            : filterSubject // ignore: cast_nullable_to_non_nullable
                  as String?,
        filterExam: freezed == filterExam
            ? _value.filterExam
            : filterExam // ignore: cast_nullable_to_non_nullable
                  as String?,
        filterType: freezed == filterType
            ? _value.filterType
            : filterType // ignore: cast_nullable_to_non_nullable
                  as QuestionType?,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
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

class _$QuestionListStateImpl implements _QuestionListState {
  const _$QuestionListStateImpl({
    this.searchQuery = '',
    this.filterSubject,
    this.filterExam,
    this.filterType,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  @JsonKey()
  final String searchQuery;
  @override
  final String? filterSubject;
  @override
  final String? filterExam;
  @override
  final QuestionType? filterType;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'QuestionListState(searchQuery: $searchQuery, filterSubject: $filterSubject, filterExam: $filterExam, filterType: $filterType, isLoading: $isLoading, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionListStateImpl &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.filterSubject, filterSubject) ||
                other.filterSubject == filterSubject) &&
            (identical(other.filterExam, filterExam) ||
                other.filterExam == filterExam) &&
            (identical(other.filterType, filterType) ||
                other.filterType == filterType) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    searchQuery,
    filterSubject,
    filterExam,
    filterType,
    isLoading,
    errorMessage,
  );

  /// Create a copy of QuestionListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionListStateImplCopyWith<_$QuestionListStateImpl> get copyWith =>
      __$$QuestionListStateImplCopyWithImpl<_$QuestionListStateImpl>(
        this,
        _$identity,
      );
}

abstract class _QuestionListState implements QuestionListState {
  const factory _QuestionListState({
    final String searchQuery,
    final String? filterSubject,
    final String? filterExam,
    final QuestionType? filterType,
    final bool isLoading,
    final String? errorMessage,
  }) = _$QuestionListStateImpl;

  @override
  String get searchQuery;
  @override
  String? get filterSubject;
  @override
  String? get filterExam;
  @override
  QuestionType? get filterType;
  @override
  bool get isLoading;
  @override
  String? get errorMessage;

  /// Create a copy of QuestionListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionListStateImplCopyWith<_$QuestionListStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
