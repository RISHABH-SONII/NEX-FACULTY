// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_draft.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubmissionDraftImpl _$$SubmissionDraftImplFromJson(
  Map<String, dynamic> json,
) => _$SubmissionDraftImpl(
  subject: json['subject'] as String?,
  standard: json['standard'] as String?,
  exam: json['exam'] as String?,
  questionType: $enumDecodeNullable(
    _$QuestionTypeEnumMap,
    json['questionType'],
  ),
  optionCount: (json['optionCount'] as num?)?.toInt() ?? 4,
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => TagRegion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  uploadedFiles:
      (json['uploadedFiles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  difficultyLevel: (json['difficultyLevel'] as num?)?.toInt() ?? 1,
  chapter: json['chapter'] as String? ?? '',
  concept: json['concept'] as String? ?? '',
  topic: json['topic'] as String? ?? '',
  mcqCorrectAnswers:
      (json['mcqCorrectAnswers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  numericalCorrectAnswer: json['numericalCorrectAnswer'] as String? ?? '',
);

Map<String, dynamic> _$$SubmissionDraftImplToJson(
  _$SubmissionDraftImpl instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'standard': instance.standard,
  'exam': instance.exam,
  'questionType': _$QuestionTypeEnumMap[instance.questionType],
  'optionCount': instance.optionCount,
  'tags': instance.tags,
  'uploadedFiles': instance.uploadedFiles,
  'difficultyLevel': instance.difficultyLevel,
  'chapter': instance.chapter,
  'concept': instance.concept,
  'topic': instance.topic,
  'mcqCorrectAnswers': instance.mcqCorrectAnswers,
  'numericalCorrectAnswer': instance.numericalCorrectAnswer,
};

const _$QuestionTypeEnumMap = {
  QuestionType.singleOption: 'singleOption',
  QuestionType.multipleOption: 'multipleOption',
  QuestionType.numerical: 'numerical',
};
