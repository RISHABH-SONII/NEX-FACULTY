import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/faculty_profile.dart';
import 'api_client.dart';
import 'auth_api_service.dart';

class FacultyApiException implements Exception {
  final int statusCode;
  final String message;

  const FacultyApiException(this.statusCode, this.message);

  bool get isNotFound => statusCode == 404;

  @override
  String toString() => message;
}

class FacultyApiService {
  static const _baseUrl = AuthApiService.baseUrl;

  final ApiClient _client;

  FacultyApiService({ApiClient? client}) : _client = client ?? ApiClient();

  Future<FacultyProfile> getMyProfile() async {
    final response = await _client.get(Uri.parse('$_baseUrl/faculty/me'));
    return _profileResponse(response);
  }

  Future<FacultyProfile> createMyProfile({
    required String displayName,
    String? education,
    String? experience,
    List<String> subjects = const [],
    List<String> exams = const [],
    List<String> classes = const [],
    String? bio,
    int onboardingStep = 0,
  }) async {
    final response = await _client.postJson(Uri.parse('$_baseUrl/faculty/me'), {
      'displayName': displayName,
      'education': education,
      'experience': experience,
      'subjects': subjects,
      'exams': exams,
      'classes': classes,
      'bio': bio,
      'onboardingStep': onboardingStep,
    });
    return _profileResponse(response);
  }

  Future<FacultyProfile> updateMyProfile(Map<String, dynamic> values) async {
    final response = await _client.patchJson(
      Uri.parse('$_baseUrl/faculty/me'),
      values,
    );
    return _profileResponse(response);
  }

  Future<Map<String, dynamic>> getOnboardingStatus() async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/faculty/onboarding/status'),
    );
    return _jsonResponse(response);
  }

  Future<FacultyProfile> saveOnboarding({
    String? displayName,
    String? education,
    String? experience,
    List<String>? subjects,
    List<String>? exams,
    List<String>? classes,
    String? bio,
    int? onboardingStep,
  }) async {
    final body = <String, dynamic>{
      if (displayName != null) 'displayName': displayName,
      if (education != null) 'education': education,
      if (experience != null) 'experience': experience,
      if (subjects != null) 'subjects': subjects,
      if (exams != null) 'exams': exams,
      if (classes != null) 'classes': classes,
      if (bio != null) 'bio': bio,
      if (onboardingStep != null) 'onboardingStep': onboardingStep,
    };
    final response = await _client.patchJson(
      Uri.parse('$_baseUrl/faculty/onboarding'),
      body,
    );
    return _profileResponse(response);
  }

  Future<FacultyProfile> completeOnboarding() async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/faculty/onboarding/complete'),
    );
    return _profileResponse(response);
  }

  FacultyProfile _profileResponse(http.Response response) {
    return FacultyProfile.fromJson(_jsonResponse(response));
  }

  Map<String, dynamic> _jsonResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw FacultyApiException(response.statusCode, _errorMessage(response));
    }
    if (response.body.isEmpty) return const {};
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  String _errorMessage(http.Response response) {
    try {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final detail = body['detail'];
      if (detail is String) return detail;
      if (detail is Map && detail['message'] != null) {
        return detail['message'].toString();
      }
      return body['message']?.toString() ??
          body['error']?.toString() ??
          'Faculty request failed';
    } catch (_) {
      return 'Faculty request failed';
    }
  }
}
