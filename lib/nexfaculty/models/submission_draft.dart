import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

part 'submission_draft.freezed.dart';
part 'submission_draft.g.dart';

@freezed
class SubmissionDraft with _$SubmissionDraft {
  const SubmissionDraft._();

  const factory SubmissionDraft({
    String? subject,
    String? standard,
    String? exam,
    QuestionType? questionType,
    @Default(4) int optionCount,
    @Default([]) List<TagRegion> tags,
    @Default([]) List<String> uploadedFiles,
    @Default(1) int difficultyLevel,
    @Default('') String chapter,
    @Default('') String concept,
    @Default('') String topic,
    @Default([]) List<String> mcqCorrectAnswers,
    @Default('') String numericalCorrectAnswer,
  }) = _SubmissionDraft;

  factory SubmissionDraft.fromJson(Map<String, dynamic> json) =>
      _$SubmissionDraftFromJson(json);

  bool get hasRequiredTags {
    if (questionType == null) return false;

    if (questionType == QuestionType.numerical) {
      bool hasQuestion = tags.any((t) => t.type == MetadataType.questionArea.name);
      bool hasSelectedAnswer = numericalCorrectAnswer.trim().isNotEmpty;
      return hasQuestion && hasSelectedAnswer;
    } else {
      bool hasQuestion = tags.any((t) => t.type == MetadataType.questionArea.name);
      bool hasSelectedAnswer = mcqCorrectAnswers.isNotEmpty;
      
      // Verify every option (A, B, C, D...) has at least one tagged region
      bool optionsMatch = true;
      for (int i = 0; i < optionCount; i++) {
        final letter = String.fromCharCode(65 + i);
        final optionName = '${MetadataType.optionArea.name}_$letter';
        final hasOption = tags.any((t) => t.type == optionName);
        if (!hasOption) {
          optionsMatch = false;
          break;
        }
      }
      
      return hasQuestion && optionsMatch && hasSelectedAnswer;
    }
  }
}
