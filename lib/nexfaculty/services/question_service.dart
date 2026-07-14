import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/question_summary.dart';

class QuestionService {
  Future<List<QuestionSummary>> fetchQuestions() async {
    final String response = await rootBundle.loadString('assets/data/NexFaculty/questions.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => QuestionSummary.fromJson(json)).toList();
  }

  Future<QuestionSummary?> fetchQuestionById(String id) async {
    final questions = await fetchQuestions();
    try {
      return questions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }
}
