import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

part 'question_summary.freezed.dart';
part 'question_summary.g.dart';

@freezed
class QuestionSummary with _$QuestionSummary {
  const factory QuestionSummary({
    required String id,
    required String subject,
    @JsonKey(name: 'class') required String standard,
    required String exam,
    required QuestionType questionType,
    required DateTime submissionDate,
    required String previewLatex,
    required String fullQuestionText,
    required List<String> options,
    required String answerText,
    required String solutionText,
    required QuestionStatus status,
    String? rejectionReason,
    @Default([]) List<TagRegion> tags,
    @Default(1) int difficultyLevel,
    @Default('') String chapter,
    @Default('') String concept,
    @Default('') String topic,
  }) = _QuestionSummary;

  factory QuestionSummary.fromJson(Map<String, dynamic> json) =>
      _$QuestionSummaryFromJson(json);
}
