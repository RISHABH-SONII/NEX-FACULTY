import '../models/question_summary.dart';
import '../services/question_service.dart';
import '../services/workflow_storage_service.dart';

class QuestionRepository {
  final QuestionService _service;
  final QuestionWorkflowStorageService _storage;

  QuestionRepository(this._service, this._storage);

  Future<List<QuestionSummary>> getAllQuestions() async {
    // 1. Try to load from storage
    final localQuestions = await _storage.loadQuestions();
    if (localQuestions != null && localQuestions.isNotEmpty) {
      return localQuestions;
    }

    // 2. If empty, fetch from assets
    final remoteQuestions = await _service.fetchQuestions();
    
    // 3. Persist initial state
    await _storage.saveQuestions(remoteQuestions);
    
    return remoteQuestions;
  }

  Future<void> updateQuestions(List<QuestionSummary> questions) async {
    await _storage.saveQuestions(questions);
  }
}
