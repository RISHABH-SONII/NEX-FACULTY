import 'dart:convert';

import 'package:http/http.dart' as http;

import 'token_storage_service.dart';

class AuthApiException implements Exception {
  final String message;

  const AuthApiException(this.message);

  @override
  String toString() => message;
}

class AuthApiService {
  static const baseUrl = String.fromEnvironment(
    'NEX_API_BASE_URL',
    defaultValue: 'http://localhost:9050',
  );

  final http.Client _client;

  AuthApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<AuthTokens> register({
    required String email,
    required String username,
    required String password,
  }) async {
    await _post('/auth/register', {
      'email': email,
      'username': username,
      'password': password,
    });
    return login(identifier: email, password: password);
  }

  Future<AuthTokens> login({
    required String identifier,
    required String password,
  }) async {
    final data = await _post('/auth/login', {
      'identifier': identifier,
      'password': password,
    });
    return _tokensFromJson(data);
  }

  Future<AuthTokens> refresh(String refreshToken) async {
    final data = await _post('/auth/refresh', {'refreshToken': refreshToken});
    return _tokensFromJson(data);
  }

  Future<void> logout(String refreshToken) async {
    await _post('/auth/logout', {'refreshToken': refreshToken});
  }

  Future<void> logoutAll(String refreshToken) async {
    await _post('/auth/logout-all', {'refreshToken': refreshToken});
  }

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final response = await _client.post(
      Uri.parse('$baseUrl$path'),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AuthApiException(_errorMessage(response));
    }
    if (response.body.isEmpty) return const {};

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  AuthTokens _tokensFromJson(Map<String, dynamic> json) {
    final expiresIn = (json['expiresIn'] as num).toInt();
    return AuthTokens(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      tokenType: json['tokenType'] as String? ?? 'Bearer',
      expiresAt: DateTime.now().add(Duration(seconds: expiresIn)),
    );
  }

  String _errorMessage(http.Response response) {
    try {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      return body['message']?.toString() ??
          body['error']?.toString() ??
          'Authentication failed';
    } catch (_) {
      return 'Authentication failed';
    }
  }
}
