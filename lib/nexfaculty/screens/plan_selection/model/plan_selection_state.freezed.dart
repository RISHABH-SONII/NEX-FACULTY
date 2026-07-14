// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PlanSelectionState {
  String? get selectedSubject => throw _privateConstructorUsedError;
  String? get selectedClass => throw _privateConstructorUsedError;
  int get selectedPlanIndex => throw _privateConstructorUsedError;
  List<String> get subjects => throw _privateConstructorUsedError;
  List<String> get classes => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of PlanSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlanSelectionStateCopyWith<PlanSelectionState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlanSelectionStateCopyWith<$Res> {
  factory $PlanSelectionStateCopyWith(
    PlanSelectionState value,
    $Res Function(PlanSelectionState) then,
  ) = _$PlanSelectionStateCopyWithImpl<$Res, PlanSelectionState>;
  @useResult
  $Res call({
    String? selectedSubject,
    String? selectedClass,
    int selectedPlanIndex,
    List<String> subjects,
    List<String> classes,
    bool isLoading,
    String? errorMessage,
  });
}

/// @nodoc
class _$PlanSelectionStateCopyWithImpl<$Res, $Val extends PlanSelectionState>
    implements $PlanSelectionStateCopyWith<$Res> {
  _$PlanSelectionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlanSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedSubject = freezed,
    Object? selectedClass = freezed,
    Object? selectedPlanIndex = null,
    Object? subjects = null,
    Object? classes = null,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            selectedSubject: freezed == selectedSubject
                ? _value.selectedSubject
                : selectedSubject // ignore: cast_nullable_to_non_nullable
                      as String?,
            selectedClass: freezed == selectedClass
                ? _value.selectedClass
                : selectedClass // ignore: cast_nullable_to_non_nullable
                      as String?,
            selectedPlanIndex: null == selectedPlanIndex
                ? _value.selectedPlanIndex
                : selectedPlanIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            subjects: null == subjects
                ? _value.subjects
                : subjects // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            classes: null == classes
                ? _value.classes
                : classes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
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
abstract class _$$PlanSelectionStateImplCopyWith<$Res>
    implements $PlanSelectionStateCopyWith<$Res> {
  factory _$$PlanSelectionStateImplCopyWith(
    _$PlanSelectionStateImpl value,
    $Res Function(_$PlanSelectionStateImpl) then,
  ) = __$$PlanSelectionStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? selectedSubject,
    String? selectedClass,
    int selectedPlanIndex,
    List<String> subjects,
    List<String> classes,
    bool isLoading,
    String? errorMessage,
  });
}

/// @nodoc
class __$$PlanSelectionStateImplCopyWithImpl<$Res>
    extends _$PlanSelectionStateCopyWithImpl<$Res, _$PlanSelectionStateImpl>
    implements _$$PlanSelectionStateImplCopyWith<$Res> {
  __$$PlanSelectionStateImplCopyWithImpl(
    _$PlanSelectionStateImpl _value,
    $Res Function(_$PlanSelectionStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlanSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedSubject = freezed,
    Object? selectedClass = freezed,
    Object? selectedPlanIndex = null,
    Object? subjects = null,
    Object? classes = null,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$PlanSelectionStateImpl(
        selectedSubject: freezed == selectedSubject
            ? _value.selectedSubject
            : selectedSubject // ignore: cast_nullable_to_non_nullable
                  as String?,
        selectedClass: freezed == selectedClass
            ? _value.selectedClass
            : selectedClass // ignore: cast_nullable_to_non_nullable
                  as String?,
        selectedPlanIndex: null == selectedPlanIndex
            ? _value.selectedPlanIndex
            : selectedPlanIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        subjects: null == subjects
            ? _value._subjects
            : subjects // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        classes: null == classes
            ? _value._classes
            : classes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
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

class _$PlanSelectionStateImpl implements _PlanSelectionState {
  const _$PlanSelectionStateImpl({
    this.selectedSubject,
    this.selectedClass,
    this.selectedPlanIndex = 1,
    final List<String> subjects = const [],
    final List<String> classes = const [],
    this.isLoading = false,
    this.errorMessage,
  }) : _subjects = subjects,
       _classes = classes;

  @override
  final String? selectedSubject;
  @override
  final String? selectedClass;
  @override
  @JsonKey()
  final int selectedPlanIndex;
  final List<String> _subjects;
  @override
  @JsonKey()
  List<String> get subjects {
    if (_subjects is EqualUnmodifiableListView) return _subjects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subjects);
  }

  final List<String> _classes;
  @override
  @JsonKey()
  List<String> get classes {
    if (_classes is EqualUnmodifiableListView) return _classes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_classes);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'PlanSelectionState(selectedSubject: $selectedSubject, selectedClass: $selectedClass, selectedPlanIndex: $selectedPlanIndex, subjects: $subjects, classes: $classes, isLoading: $isLoading, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlanSelectionStateImpl &&
            (identical(other.selectedSubject, selectedSubject) ||
                other.selectedSubject == selectedSubject) &&
            (identical(other.selectedClass, selectedClass) ||
                other.selectedClass == selectedClass) &&
            (identical(other.selectedPlanIndex, selectedPlanIndex) ||
                other.selectedPlanIndex == selectedPlanIndex) &&
            const DeepCollectionEquality().equals(other._subjects, _subjects) &&
            const DeepCollectionEquality().equals(other._classes, _classes) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    selectedSubject,
    selectedClass,
    selectedPlanIndex,
    const DeepCollectionEquality().hash(_subjects),
    const DeepCollectionEquality().hash(_classes),
    isLoading,
    errorMessage,
  );

  /// Create a copy of PlanSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlanSelectionStateImplCopyWith<_$PlanSelectionStateImpl> get copyWith =>
      __$$PlanSelectionStateImplCopyWithImpl<_$PlanSelectionStateImpl>(
        this,
        _$identity,
      );
}

abstract class _PlanSelectionState implements PlanSelectionState {
  const factory _PlanSelectionState({
    final String? selectedSubject,
    final String? selectedClass,
    final int selectedPlanIndex,
    final List<String> subjects,
    final List<String> classes,
    final bool isLoading,
    final String? errorMessage,
  }) = _$PlanSelectionStateImpl;

  @override
  String? get selectedSubject;
  @override
  String? get selectedClass;
  @override
  int get selectedPlanIndex;
  @override
  List<String> get subjects;
  @override
  List<String> get classes;
  @override
  bool get isLoading;
  @override
  String? get errorMessage;

  /// Create a copy of PlanSelectionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlanSelectionStateImplCopyWith<_$PlanSelectionStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
