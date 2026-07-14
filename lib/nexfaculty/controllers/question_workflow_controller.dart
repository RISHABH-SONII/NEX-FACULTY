import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';
import '../models/question_summary.dart';
import '../providers/service_providers.dart';

part 'question_workflow_controller.g.dart';

@riverpod
class QuestionWorkflowController extends _$QuestionWorkflowController {
  @override
  FutureOr<List<QuestionSummary>> build() async {
    final repository = ref.watch(questionRepositoryProvider);
    return await repository.getAllQuestions();
  }

  Future<void> addQuestion(QuestionSummary question) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final current = state.value ?? [];
      final updated = [question, ...current];
      await _persistState(updated);
      return updated;
    });
  }

  Future<void> approveQuestion(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final questions = state.value ?? [];
      final updated = questions.map((q) {
        if (q.id == id) {
          return q.copyWith(status: QuestionStatus.approved);
        }
        return q;
      }).toList();
      await _persistState(updated);
      return updated;
    });
  }

  Future<void> rejectQuestion(String id, String reason) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final current = state.value ?? [];
      final updated = current.map((q) => q.id == id ? q.copyWith(status: QuestionStatus.rejected, rejectionReason: reason) : q).toList();
      await _persistState(updated);
      return updated;
    });
  }

  Future<void> resetWorkflow() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(questionRepositoryProvider);
      // Clear local storage
      await repository.updateQuestions([]);
      // Reload from assets
      return await repository.getAllQuestions();
    });
  }

  Future<void> _persistState(List<QuestionSummary> questions) async {
    final repository = ref.read(questionRepositoryProvider);
    await repository.updateQuestions(questions);
  }
}
