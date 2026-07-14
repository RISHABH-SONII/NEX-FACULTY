import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/submission_draft.dart';

class SubmissionDraftStorageService {
  static const String _key = 'submission_draft_state';

  Future<void> saveDraft(SubmissionDraft draft) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(draft.toJson());
    await prefs.setString(_key, encoded);
  }

  Future<SubmissionDraft?> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encoded = prefs.getString(_key);
    if (encoded == null) return null;

    return SubmissionDraft.fromJson(json.decode(encoded));
  }

  Future<void> clearDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
