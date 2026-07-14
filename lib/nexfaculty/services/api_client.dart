import 'dart:convert';

import 'package:http/http.dart' as http;

import 'auth_api_service.dart';
import 'token_storage_service.dart';

class ApiClient {
  final http.Client _client;
  final AuthApiService _authApiService;
  final TokenStorageService _tokenStorageService;

  ApiClient({
    http.Client? client,
    AuthApiService? authApiService,
    TokenStorageService? tokenStorageService,
  }) : _client = client ?? http.Client(),
       _authApiService = authApiService ?? AuthApiService(),
       _tokenStorageService = tokenStorageService ?? TokenStorageService();

  Future<http.Response> get(Uri uri, {Map<String, String>? headers}) {
    return _sendWithAuth((authHeaders) {
      return _client.get(uri, headers: {...?headers, ...authHeaders});
    });
  }

  Future<http.Response> post(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) {
    return _sendWithAuth((authHeaders) {
      return _client.post(
        uri,
        headers: {...?headers, ...authHeaders},
        body: body,
      );
    });
  }

  Future<http.Response> postJson(Uri uri, Map<String, dynamic> body) {
    return post(
      uri,
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
  }

  Future<http.Response> patch(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
  }) {
    return _sendWithAuth((authHeaders) {
      return _client.patch(
        uri,
        headers: {...?headers, ...authHeaders},
        body: body,
      );
    });
  }

  Future<http.Response> patchJson(Uri uri, Map<String, dynamic> body) {
    return patch(
      uri,
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
  }

  Future<http.Response> _sendWithAuth(
    Future<http.Response> Function(Map<String, String> headers) request,
  ) async {
    var tokens = await _tokenStorageService.loadTokens();
    if (tokens == null) return request(const {});

    var response = await request(_authHeaders(tokens));
    if (response.statusCode != 401) return response;

    try {
      tokens = await _authApiService.refresh(tokens.refreshToken);
      await _tokenStorageService.saveTokens(
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken,
        tokenType: tokens.tokenType,
        expiresAt: tokens.expiresAt,
      );
      response = await request(_authHeaders(tokens));
      if (response.statusCode != 401) return response;
    } catch (_) {
      // Fall through to clearing tokens below.
    }

    await _tokenStorageService.clearTokens();
    return response;
  }

  Map<String, String> _authHeaders(AuthTokens tokens) {
    return {'Authorization': '${tokens.tokenType} ${tokens.accessToken}'};
  }
}
