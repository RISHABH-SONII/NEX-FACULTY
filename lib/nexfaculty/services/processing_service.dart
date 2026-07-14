import 'package:nexfaculty_contract/enums.dart';
import '../models/submission_draft.dart';
import '../models/question_summary.dart';

class ProcessingService {
  /// Simulates the final processing of a submission draft.
  /// In production, this would send files to a backend for cropping and OCR/merging.
  static Future<QuestionSummary> processSubmission(SubmissionDraft draft) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    
    // Create a mock summary based on the draft
    return QuestionSummary(
      id: id,
      subject: draft.subject ?? 'Unknown',
      standard: draft.standard ?? 'Unknown',
      exam: draft.exam ?? 'Unknown',
      questionType: draft.questionType ?? QuestionType.singleOption,
      submissionDate: DateTime.now(),
      status: QuestionStatus.pending,
      previewLatex: _simulateLatexExtraction(draft),
      fullQuestionText: 'This is a processed version of the tagged content.',
      options: _simulateOptionExtraction(draft),
      answerText: draft.questionType == QuestionType.numerical
          ? draft.numericalCorrectAnswer
          : (List<String>.from(draft.mcqCorrectAnswers)..sort()).join(', '),
      solutionText: 'Step-by-step solution based on tagged Solution Area.',
      tags: draft.tags,
      difficultyLevel: draft.difficultyLevel,
      chapter: draft.chapter,
      concept: draft.concept,
      topic: draft.topic,
    );
  }

  static String _simulateLatexExtraction(SubmissionDraft draft) {
    if (draft.subject?.toLowerCase() == 'mathematics') {
      return r'\int_{0}^{\infty} e^{-x^2} dx = \frac{\sqrt{\pi}}{2}';
    }
    return 'Question statement processed from tags.';
  }

  static List<String> _simulateOptionExtraction(SubmissionDraft draft) {
    if (draft.questionType == QuestionType.numerical) return [];
    return List.generate(draft.optionCount, (i) => 'Option ${String.fromCharCode(65 + i)}');
  }

  /// Generates the Final Payload JSON
  static Map<String, dynamic> generatePayload(SubmissionDraft draft) {
    return {
      'metadata': draft.toJson(),
      'system_info': {
        'processed_at': DateTime.now().toIso8601String(),
        'platform': 'NexFaculty Web',
        'version': '1.0.0',
      }
    };
  }
}
