// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuestionSummary _$QuestionSummaryFromJson(Map<String, dynamic> json) {
  return _QuestionSummary.fromJson(json);
}

/// @nodoc
mixin _$QuestionSummary {
  String get id => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  @JsonKey(name: 'class')
  String get standard => throw _privateConstructorUsedError;
  String get exam => throw _privateConstructorUsedError;
  QuestionType get questionType => throw _privateConstructorUsedError;
  DateTime get submissionDate => throw _privateConstructorUsedError;
  String get previewLatex => throw _privateConstructorUsedError;
  String get fullQuestionText => throw _privateConstructorUsedError;
  List<String> get options => throw _privateConstructorUsedError;
  String get answerText => throw _privateConstructorUsedError;
  String get solutionText => throw _privateConstructorUsedError;
  QuestionStatus get status => throw _privateConstructorUsedError;
  String? get rejectionReason => throw _privateConstructorUsedError;
  List<TagRegion> get tags => throw _privateConstructorUsedError;
  int get difficultyLevel => throw _privateConstructorUsedError;
  String get chapter => throw _privateConstructorUsedError;
  String get concept => throw _privateConstructorUsedError;
  String get topic => throw _privateConstructorUsedError;

  /// Serializes this QuestionSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionSummaryCopyWith<QuestionSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionSummaryCopyWith<$Res> {
  factory $QuestionSummaryCopyWith(
    QuestionSummary value,
    $Res Function(QuestionSummary) then,
  ) = _$QuestionSummaryCopyWithImpl<$Res, QuestionSummary>;
  @useResult
  $Res call({
    String id,
    String subject,
    @JsonKey(name: 'class') String standard,
    String exam,
    QuestionType questionType,
    DateTime submissionDate,
    String previewLatex,
    String fullQuestionText,
    List<String> options,
    String answerText,
    String solutionText,
    QuestionStatus status,
    String? rejectionReason,
    List<TagRegion> tags,
    int difficultyLevel,
    String chapter,
    String concept,
    String topic,
  });
}

/// @nodoc
class _$QuestionSummaryCopyWithImpl<$Res, $Val extends QuestionSummary>
    implements $QuestionSummaryCopyWith<$Res> {
  _$QuestionSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subject = null,
    Object? standard = null,
    Object? exam = null,
    Object? questionType = null,
    Object? submissionDate = null,
    Object? previewLatex = null,
    Object? fullQuestionText = null,
    Object? options = null,
    Object? answerText = null,
    Object? solutionText = null,
    Object? status = null,
    Object? rejectionReason = freezed,
    Object? tags = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            standard: null == standard
                ? _value.standard
                : standard // ignore: cast_nullable_to_non_nullable
                      as String,
            exam: null == exam
                ? _value.exam
                : exam // ignore: cast_nullable_to_non_nullable
                      as String,
            questionType: null == questionType
                ? _value.questionType
                : questionType // ignore: cast_nullable_to_non_nullable
                      as QuestionType,
            submissionDate: null == submissionDate
                ? _value.submissionDate
                : submissionDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            previewLatex: null == previewLatex
                ? _value.previewLatex
                : previewLatex // ignore: cast_nullable_to_non_nullable
                      as String,
            fullQuestionText: null == fullQuestionText
                ? _value.fullQuestionText
                : fullQuestionText // ignore: cast_nullable_to_non_nullable
                      as String,
            options: null == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            answerText: null == answerText
                ? _value.answerText
                : answerText // ignore: cast_nullable_to_non_nullable
                      as String,
            solutionText: null == solutionText
                ? _value.solutionText
                : solutionText // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as QuestionStatus,
            rejectionReason: freezed == rejectionReason
                ? _value.rejectionReason
                : rejectionReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<TagRegion>,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuestionSummaryImplCopyWith<$Res>
    implements $QuestionSummaryCopyWith<$Res> {
  factory _$$QuestionSummaryImplCopyWith(
    _$QuestionSummaryImpl value,
    $Res Function(_$QuestionSummaryImpl) then,
  ) = __$$QuestionSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String subject,
    @JsonKey(name: 'class') String standard,
    String exam,
    QuestionType questionType,
    DateTime submissionDate,
    String previewLatex,
    String fullQuestionText,
    List<String> options,
    String answerText,
    String solutionText,
    QuestionStatus status,
    String? rejectionReason,
    List<TagRegion> tags,
    int difficultyLevel,
    String chapter,
    String concept,
    String topic,
  });
}

/// @nodoc
class __$$QuestionSummaryImplCopyWithImpl<$Res>
    extends _$QuestionSummaryCopyWithImpl<$Res, _$QuestionSummaryImpl>
    implements _$$QuestionSummaryImplCopyWith<$Res> {
  __$$QuestionSummaryImplCopyWithImpl(
    _$QuestionSummaryImpl _value,
    $Res Function(_$QuestionSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subject = null,
    Object? standard = null,
    Object? exam = null,
    Object? questionType = null,
    Object? submissionDate = null,
    Object? previewLatex = null,
    Object? fullQuestionText = null,
    Object? options = null,
    Object? answerText = null,
    Object? solutionText = null,
    Object? status = null,
    Object? rejectionReason = freezed,
    Object? tags = null,
    Object? difficultyLevel = null,
    Object? chapter = null,
    Object? concept = null,
    Object? topic = null,
  }) {
    return _then(
      _$QuestionSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        standard: null == standard
            ? _value.standard
            : standard // ignore: cast_nullable_to_non_nullable
                  as String,
        exam: null == exam
            ? _value.exam
            : exam // ignore: cast_nullable_to_non_nullable
                  as String,
        questionType: null == questionType
            ? _value.questionType
            : questionType // ignore: cast_nullable_to_non_nullable
                  as QuestionType,
        submissionDate: null == submissionDate
            ? _value.submissionDate
            : submissionDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        previewLatex: null == previewLatex
            ? _value.previewLatex
            : previewLatex // ignore: cast_nullable_to_non_nullable
                  as String,
        fullQuestionText: null == fullQuestionText
            ? _value.fullQuestionText
            : fullQuestionText // ignore: cast_nullable_to_non_nullable
                  as String,
        options: null == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        answerText: null == answerText
            ? _value.answerText
            : answerText // ignore: cast_nullable_to_non_nullable
                  as String,
        solutionText: null == solutionText
            ? _value.solutionText
            : solutionText // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as QuestionStatus,
        rejectionReason: freezed == rejectionReason
            ? _value.rejectionReason
            : rejectionReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<TagRegion>,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionSummaryImpl implements _QuestionSummary {
  const _$QuestionSummaryImpl({
    required this.id,
    required this.subject,
    @JsonKey(name: 'class') required this.standard,
    required this.exam,
    required this.questionType,
    required this.submissionDate,
    required this.previewLatex,
    required this.fullQuestionText,
    required final List<String> options,
    required this.answerText,
    required this.solutionText,
    required this.status,
    this.rejectionReason,
    final List<TagRegion> tags = const [],
    this.difficultyLevel = 1,
    this.chapter = '',
    this.concept = '',
    this.topic = '',
  }) : _options = options,
       _tags = tags;

  factory _$QuestionSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String subject;
  @override
  @JsonKey(name: 'class')
  final String standard;
  @override
  final String exam;
  @override
  final QuestionType questionType;
  @override
  final DateTime submissionDate;
  @override
  final String previewLatex;
  @override
  final String fullQuestionText;
  final List<String> _options;
  @override
  List<String> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  final String answerText;
  @override
  final String solutionText;
  @override
  final QuestionStatus status;
  @override
  final String? rejectionReason;
  final List<TagRegion> _tags;
  @override
  @JsonKey()
  List<TagRegion> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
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

  @override
  String toString() {
    return 'QuestionSummary(id: $id, subject: $subject, standard: $standard, exam: $exam, questionType: $questionType, submissionDate: $submissionDate, previewLatex: $previewLatex, fullQuestionText: $fullQuestionText, options: $options, answerText: $answerText, solutionText: $solutionText, status: $status, rejectionReason: $rejectionReason, tags: $tags, difficultyLevel: $difficultyLevel, chapter: $chapter, concept: $concept, topic: $topic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.standard, standard) ||
                other.standard == standard) &&
            (identical(other.exam, exam) || other.exam == exam) &&
            (identical(other.questionType, questionType) ||
                other.questionType == questionType) &&
            (identical(other.submissionDate, submissionDate) ||
                other.submissionDate == submissionDate) &&
            (identical(other.previewLatex, previewLatex) ||
                other.previewLatex == previewLatex) &&
            (identical(other.fullQuestionText, fullQuestionText) ||
                other.fullQuestionText == fullQuestionText) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.answerText, answerText) ||
                other.answerText == answerText) &&
            (identical(other.solutionText, solutionText) ||
                other.solutionText == solutionText) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.rejectionReason, rejectionReason) ||
                other.rejectionReason == rejectionReason) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.difficultyLevel, difficultyLevel) ||
                other.difficultyLevel == difficultyLevel) &&
            (identical(other.chapter, chapter) || other.chapter == chapter) &&
            (identical(other.concept, concept) || other.concept == concept) &&
            (identical(other.topic, topic) || other.topic == topic));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    subject,
    standard,
    exam,
    questionType,
    submissionDate,
    previewLatex,
    fullQuestionText,
    const DeepCollectionEquality().hash(_options),
    answerText,
    solutionText,
    status,
    rejectionReason,
    const DeepCollectionEquality().hash(_tags),
    difficultyLevel,
    chapter,
    concept,
    topic,
  );

  /// Create a copy of QuestionSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionSummaryImplCopyWith<_$QuestionSummaryImpl> get copyWith =>
      __$$QuestionSummaryImplCopyWithImpl<_$QuestionSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionSummaryImplToJson(this);
  }
}

abstract class _QuestionSummary implements QuestionSummary {
  const factory _QuestionSummary({
    required final String id,
    required final String subject,
    @JsonKey(name: 'class') required final String standard,
    required final String exam,
    required final QuestionType questionType,
    required final DateTime submissionDate,
    required final String previewLatex,
    required final String fullQuestionText,
    required final List<String> options,
    required final String answerText,
    required final String solutionText,
    required final QuestionStatus status,
    final String? rejectionReason,
    final List<TagRegion> tags,
    final int difficultyLevel,
    final String chapter,
    final String concept,
    final String topic,
  }) = _$QuestionSummaryImpl;

  factory _QuestionSummary.fromJson(Map<String, dynamic> json) =
      _$QuestionSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get subject;
  @override
  @JsonKey(name: 'class')
  String get standard;
  @override
  String get exam;
  @override
  QuestionType get questionType;
  @override
  DateTime get submissionDate;
  @override
  String get previewLatex;
  @override
  String get fullQuestionText;
  @override
  List<String> get options;
  @override
  String get answerText;
  @override
  String get solutionText;
  @override
  QuestionStatus get status;
  @override
  String? get rejectionReason;
  @override
  List<TagRegion> get tags;
  @override
  int get difficultyLevel;
  @override
  String get chapter;
  @override
  String get concept;
  @override
  String get topic;

  /// Create a copy of QuestionSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionSummaryImplCopyWith<_$QuestionSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
