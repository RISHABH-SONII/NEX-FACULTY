import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';
import '../models/submission_draft.dart';
import '../providers/service_providers.dart';

part 'submission_draft_controller.g.dart';

@riverpod
class SubmissionDraftController extends _$SubmissionDraftController {
  @override
  SubmissionDraft build() {
    _loadInitialDraft();
    return const SubmissionDraft();
  }

  Future<void> _loadInitialDraft() async {
    final storage = ref.read(draftStorageProvider);
    final draft = await storage.loadDraft();
    if (draft != null) {
      state = draft;
    }
  }

  void updateCategory({
    String? subject,
    String? standard,
    String? exam,
    QuestionType? type,
    int? difficultyLevel,
    String? chapter,
    String? concept,
    String? topic,
  }) {
    state = state.copyWith(
      subject: subject ?? state.subject,
      standard: standard ?? state.standard,
      exam: exam ?? state.exam,
      questionType: type ?? state.questionType,
      difficultyLevel: difficultyLevel ?? state.difficultyLevel,
      chapter: chapter ?? state.chapter,
      concept: concept ?? state.concept,
      topic: topic ?? state.topic,
    );
    _persistDraft();
  }

  void updateOptionCount(int count) {
    state = state.copyWith(optionCount: count);
    _persistDraft();
  }

  void setUploadedFiles(List<String> files) {
    state = state.copyWith(uploadedFiles: files);
    _persistDraft();
  }

  void addTag(MetadataType type, CoordinateRegion region, SourceReference source, {String? customTypeName, String? id}) {
    final newTag = TagRegion(
      id: id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      type: customTypeName ?? type.name,
      region: region,
      source: source,
    );
    state = state.copyWith(tags: [...state.tags, newTag]);
    _persistDraft();
  }

  void removeTag(String id) {
    state = state.copyWith(tags: state.tags.where((t) => t.id != id).toList());
    _persistDraft();
  }

  void updateMcqCorrectAnswers(List<String> answers) {
    state = state.copyWith(mcqCorrectAnswers: answers);
    _persistDraft();
  }

  void updateNumericalCorrectAnswer(String answer) {
    state = state.copyWith(numericalCorrectAnswer: answer);
    _persistDraft();
  }

  Future<void> _persistDraft() async {
    final storage = ref.read(draftStorageProvider);
    await storage.saveDraft(state);
  }

  Future<void> clearDraft() async {
    final storage = ref.read(draftStorageProvider);
    await storage.clearDraft();
    state = const SubmissionDraft();
  }
}
