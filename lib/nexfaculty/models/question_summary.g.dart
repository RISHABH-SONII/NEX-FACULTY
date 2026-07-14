// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionSummaryImpl _$$QuestionSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$QuestionSummaryImpl(
  id: json['id'] as String,
  subject: json['subject'] as String,
  standard: json['class'] as String,
  exam: json['exam'] as String,
  questionType: $enumDecode(_$QuestionTypeEnumMap, json['questionType']),
  submissionDate: DateTime.parse(json['submissionDate'] as String),
  previewLatex: json['previewLatex'] as String,
  fullQuestionText: json['fullQuestionText'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  answerText: json['answerText'] as String,
  solutionText: json['solutionText'] as String,
  status: $enumDecode(_$QuestionStatusEnumMap, json['status']),
  rejectionReason: json['rejectionReason'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => TagRegion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  difficultyLevel: (json['difficultyLevel'] as num?)?.toInt() ?? 1,
  chapter: json['chapter'] as String? ?? '',
  concept: json['concept'] as String? ?? '',
  topic: json['topic'] as String? ?? '',
);

Map<String, dynamic> _$$QuestionSummaryImplToJson(
  _$QuestionSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'subject': instance.subject,
  'class': instance.standard,
  'exam': instance.exam,
  'questionType': _$QuestionTypeEnumMap[instance.questionType]!,
  'submissionDate': instance.submissionDate.toIso8601String(),
  'previewLatex': instance.previewLatex,
  'fullQuestionText': instance.fullQuestionText,
  'options': instance.options,
  'answerText': instance.answerText,
  'solutionText': instance.solutionText,
  'status': _$QuestionStatusEnumMap[instance.status]!,
  'rejectionReason': instance.rejectionReason,
  'tags': instance.tags,
  'difficultyLevel': instance.difficultyLevel,
  'chapter': instance.chapter,
  'concept': instance.concept,
  'topic': instance.topic,
};

const _$QuestionTypeEnumMap = {
  QuestionType.singleOption: 'singleOption',
  QuestionType.multipleOption: 'multipleOption',
  QuestionType.numerical: 'numerical',
};

const _$QuestionStatusEnumMap = {
  QuestionStatus.pending: 'pending',
  QuestionStatus.approved: 'approved',
  QuestionStatus.rejected: 'rejected',
  QuestionStatus.reviewPending: 'reviewPending',
};
