import 'dart:convert';

import 'package:nexfaculty_contract/enums.dart';

class AuthUser {
  final String id;
  final String? email;
  final String? username;
  final UserRole role;
  final DateTime? expiresAt;

  const AuthUser({
    required this.id,
    required this.email,
    required this.username,
    required this.role,
    required this.expiresAt,
  });

  factory AuthUser.fromAccessToken(String accessToken) {
    final parts = accessToken.split('.');
    if (parts.length < 2) {
      throw const FormatException('Invalid access token');
    }

    final payload =
        jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))))
            as Map<String, dynamic>;
    final exp = payload['exp'];

    return AuthUser(
      id: payload['sub']?.toString() ?? '',
      email: payload['email']?.toString(),
      username: payload['username']?.toString(),
      role: _parseRole(payload['role']?.toString()),
      expiresAt: exp is num
          ? DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000)
          : null,
    );
  }

  static UserRole _parseRole(String? role) {
    switch (role?.toUpperCase()) {
      case 'REVIEWER':
        return UserRole.reviewer;
      case 'VALIDATOR':
        return UserRole.validator;
      case 'ADMIN':
        return UserRole.admin;
      case 'SUBMITTER':
      case 'PROFESSOR':
      default:
        return UserRole.professor;
    }
  }
}
