import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question_summary.dart';

class QuestionWorkflowStorageService {
  static const String _key = 'question_workflow_state';

  Future<void> saveQuestions(List<QuestionSummary> questions) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(questions.map((q) => q.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  Future<List<QuestionSummary>?> loadQuestions() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_key);
    if (encoded == null) return null;

    final List<dynamic> data = json.decode(encoded);
    return data.map((json) => QuestionSummary.fromJson(json)).toList();
  }
}
