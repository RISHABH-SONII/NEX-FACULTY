// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submission_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SubmissionDraft _$SubmissionDraftFromJson(Map<String, dynamic> json) {
  return _SubmissionDraft.fromJson(json);
}

/// @nodoc
mixin _$SubmissionDraft {
  String? get subject => throw _privateConstructorUsedError;
  String? get standard => throw _privateConstructorUsedError;
  String? get exam => throw _privateConstructorUsedError;
  QuestionType? get questionType => throw _privateConstructorUsedError;
  int get optionCount => throw _privateConstructorUsedError;
  List<TagRegion> get tags => throw _privateConstructorUsedError;
  List<String> get uploadedFiles => throw _privateConstructorUsedError;
  int get difficultyLevel => throw _privateConstructorUsedError;
  String get chapter => throw _privateConstructorUsedError;
  String get concept => throw _privateConstructorUsedError;
  String get topic => throw _privateConstructorUsedError;
  List<String> get mcqCorrectAnswers => throw _privateConstructorUsedError;
  String get numericalCorrectAnswer => throw _privateConstructorUsedError;

  /// Serializes this SubmissionDraft to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmissionDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmissionDraftCopyWith<SubmissionDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmissionDraftCopyWith<$Res> {
  factory $SubmissionDraftCopyWith(
    SubmissionDraft value,
    $Res Function(SubmissionDraft) then,
  ) = _$SubmissionDraftCopyWithImpl<$Res, SubmissionDraft>;
  @useResult
  $Res call({
    String? subject,
    String? standard,
    String? exam,
    QuestionType? questionType,
    int optionCount,
    List<TagRegion> tags,
    List<String> uploadedFiles,
    int difficultyLevel,
    String chapter,
    String concept,
    String topic,
    List<String> mcqCorrectAnswers,
    String numericalCorrectAnswer,
  });
}

/// @nodoc
class _$SubmissionDraftCopyWithImpl<$Res, $Val extends SubmissionDraft>
    implements $SubmissionDraftCopyWith<$Res> {
  _$SubmissionDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmissionDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = freezed,
    Object? standard = freezed,
    Object? exam = freezed,
    Object? questionType = freezed,
    Object? optionCount = null,
    Object? tags = null,
    Object? uploadedFiles = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
    Object? mcqCorrectAnswers = null,
    Object? numericalCorrectAnswer = null,
  }) {
    return _then(
      _value.copyWith(
            subject: freezed == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String?,
            standard: freezed == standard
                ? _value.standard
                : standard // ignore: cast_nullable_to_non_nullable
                      as String?,
            exam: freezed == exam
                ? _value.exam
                : exam // ignore: cast_nullable_to_non_nullable
                      as String?,
            questionType: freezed == questionType
                ? _value.questionType
                : questionType // ignore: cast_nullable_to_non_nullable
                      as QuestionType?,
            optionCount: null == optionCount
                ? _value.optionCount
                : optionCount // ignore: cast_nullable_to_non_nullable
                      as int,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<TagRegion>,
            uploadedFiles: null == uploadedFiles
                ? _value.uploadedFiles
                : uploadedFiles // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            difficultyLevel: null == difficultyLevel
                ? _value.difficultyLevel
                : difficultyLevel // ignore: cast_nullable_to_non_nullable
                      as int,
            chapter: null == chapter
                ? _value.chapter
                : chapter // ignore: cast_nullable_to_non_nullable
                      as String,
            concept: null == concept
                ? _value.concept
                : concept // ignore: cast_nullable_to_non_nullable
                      as String,
            topic: null == topic
                ? _value.topic
                : topic // ignore: cast_nullable_to_non_nullable
                      as String,
            mcqCorrectAnswers: null == mcqCorrectAnswers
                ? _value.mcqCorrectAnswers
                : mcqCorrectAnswers // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            numericalCorrectAnswer: null == numericalCorrectAnswer
                ? _value.numericalCorrectAnswer
                : numericalCorrectAnswer // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubmissionDraftImplCopyWith<$Res>
    implements $SubmissionDraftCopyWith<$Res> {
  factory _$$SubmissionDraftImplCopyWith(
    _$SubmissionDraftImpl value,
    $Res Function(_$SubmissionDraftImpl) then,
  ) = __$$SubmissionDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? subject,
    String? standard,
    String? exam,
    QuestionType? questionType,
    int optionCount,
    List<TagRegion> tags,
    List<String> uploadedFiles,
    int difficultyLevel,
    String chapter,
    String concept,
    String topic,
    List<String> mcqCorrectAnswers,
    String numericalCorrectAnswer,
  });
}

/// @nodoc
class __$$SubmissionDraftImplCopyWithImpl<$Res>
    extends _$SubmissionDraftCopyWithImpl<$Res, _$SubmissionDraftImpl>
    implements _$$SubmissionDraftImplCopyWith<$Res> {
  __$$SubmissionDraftImplCopyWithImpl(
    _$SubmissionDraftImpl _value,
    $Res Function(_$SubmissionDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubmissionDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = freezed,
    Object? standard = freezed,
    Object? exam = freezed,
    Object? questionType = freezed,
    Object? optionCount = null,
    Object? tags = null,
    Object? uploadedFiles = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
    Object? mcqCorrectAnswers = null,
    Object? numericalCorrectAnswer = null,
  }) {
    return _then(
      _$SubmissionDraftImpl(
        subject: freezed == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String?,
        standard: freezed == standard
            ? _value.standard
            : standard // ignore: cast_nullable_to_non_nullable
                  as String?,
        exam: freezed == exam
            ? _value.exam
            : exam // ignore: cast_nullable_to_non_nullable
                  as String?,
        questionType: freezed == questionType
            ? _value.questionType
            : questionType // ignore: cast_nullable_to_non_nullable
                  as QuestionType?,
        optionCount: null == optionCount
            ? _value.optionCount
            : optionCount // ignore: cast_nullable_to_non_nullable
                  as int,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<TagRegion>,
        uploadedFiles: null == uploadedFiles
            ? _value._uploadedFiles
            : uploadedFiles // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        difficultyLevel: null == difficultyLevel
            ? _value.difficultyLevel
            : difficultyLevel // ignore: cast_nullable_to_non_nullable
                  as int,
        chapter: null == chapter
            ? _value.chapter
            : chapter // ignore: cast_nullable_to_non_nullable
                  as String,
        concept: null == concept
            ? _value.concept
            : concept // ignore: cast_nullable_to_non_nullable
                  as String,
        topic: null == topic
            ? _value.topic
            : topic // ignore: cast_nullable_to_non_nullable
                  as String,
        mcqCorrectAnswers: null == mcqCorrectAnswers
            ? _value._mcqCorrectAnswers
            : mcqCorrectAnswers // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        numericalCorrectAnswer: null == numericalCorrectAnswer
            ? _value.numericalCorrectAnswer
            : numericalCorrectAnswer // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmissionDraftImpl extends _SubmissionDraft {
  const _$SubmissionDraftImpl({
    this.subject,
    this.standard,
    this.exam,
    this.questionType,
    this.optionCount = 4,
    final List<TagRegion> tags = const [],
    final List<String> uploadedFiles = const [],
    this.difficultyLevel = 1,
    this.chapter = '',
    this.concept = '',
    this.topic = '',
    final List<String> mcqCorrectAnswers = const [],
    this.numericalCorrectAnswer = '',
  }) : _tags = tags,
       _uploadedFiles = uploadedFiles,
       _mcqCorrectAnswers = mcqCorrectAnswers,
       super._();

  factory _$SubmissionDraftImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmissionDraftImplFromJson(json);

  @override
  final String? subject;
  @override
  final String? standard;
  @override
  final String? exam;
  @override
  final QuestionType? questionType;
  @override
  @JsonKey()
  final int optionCount;
  final List<TagRegion> _tags;
  @override
  @JsonKey()
  List<TagRegion> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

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
  final int difficultyLevel;
  @override
  @JsonKey()
  final String chapter;
  @override
  @JsonKey()
  final String concept;
  @override
  @JsonKey()
  final String topic;
  final List<String> _mcqCorrectAnswers;
  @override
  @JsonKey()
  List<String> get mcqCorrectAnswers {
    if (_mcqCorrectAnswers is EqualUnmodifiableListView)
      return _mcqCorrectAnswers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mcqCorrectAnswers);
  }

  @override
  @JsonKey()
  final String numericalCorrectAnswer;

  @override
  String toString() {
    return 'SubmissionDraft(subject: $subject, standard: $standard, exam: $exam, questionType: $questionType, optionCount: $optionCount, tags: $tags, uploadedFiles: $uploadedFiles, difficultyLevel: $difficultyLevel, chapter: $chapter, concept: $concept, topic: $topic, mcqCorrectAnswers: $mcqCorrectAnswers, numericalCorrectAnswer: $numericalCorrectAnswer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmissionDraftImpl &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.standard, standard) ||
                other.standard == standard) &&
            (identical(other.exam, exam) || other.exam == exam) &&
            (identical(other.questionType, questionType) ||
                other.questionType == questionType) &&
            (identical(other.optionCount, optionCount) ||
                other.optionCount == optionCount) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(
              other._uploadedFiles,
              _uploadedFiles,
            ) &&
            (identical(other.difficultyLevel, difficultyLevel) ||
                other.difficultyLevel == difficultyLevel) &&
            (identical(other.chapter, chapter) || other.chapter == chapter) &&
            (identical(other.concept, concept) || other.concept == concept) &&
            (identical(other.topic, topic) || other.topic == topic) &&
            const DeepCollectionEquality().equals(
              other._mcqCorrectAnswers,
              _mcqCorrectAnswers,
            ) &&
            (identical(other.numericalCorrectAnswer, numericalCorrectAnswer) ||
                other.numericalCorrectAnswer == numericalCorrectAnswer));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    subject,
    standard,
    exam,
    questionType,
    optionCount,
    const DeepCollectionEquality().hash(_tags),
    const DeepCollectionEquality().hash(_uploadedFiles),
    difficultyLevel,
    chapter,
    concept,
    topic,
    const DeepCollectionEquality().hash(_mcqCorrectAnswers),
    numericalCorrectAnswer,
  );

  /// Create a copy of SubmissionDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmissionDraftImplCopyWith<_$SubmissionDraftImpl> get copyWith =>
      __$$SubmissionDraftImplCopyWithImpl<_$SubmissionDraftImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmissionDraftImplToJson(this);
  }
}

abstract class _SubmissionDraft extends SubmissionDraft {
  const factory _SubmissionDraft({
    final String? subject,
    final String? standard,
    final String? exam,
    final QuestionType? questionType,
    final int optionCount,
    final List<TagRegion> tags,
    final List<String> uploadedFiles,
    final int difficultyLevel,
    final String chapter,
    final String concept,
    final String topic,
    final List<String> mcqCorrectAnswers,
    final String numericalCorrectAnswer,
  }) = _$SubmissionDraftImpl;
  const _SubmissionDraft._() : super._();

  factory _SubmissionDraft.fromJson(Map<String, dynamic> json) =
      _$SubmissionDraftImpl.fromJson;

  @override
  String? get subject;
  @override
  String? get standard;
  @override
  String? get exam;
  @override
  QuestionType? get questionType;
  @override
  int get optionCount;
  @override
  List<TagRegion> get tags;
  @override
  List<String> get uploadedFiles;
  @override
  int get difficultyLevel;
  @override
  String get chapter;
  @override
  String get concept;
  @override
  String get topic;
  @override
  List<String> get mcqCorrectAnswers;
  @override
  String get numericalCorrectAnswer;

  /// Create a copy of SubmissionDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmissionDraftImplCopyWith<_$SubmissionDraftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
