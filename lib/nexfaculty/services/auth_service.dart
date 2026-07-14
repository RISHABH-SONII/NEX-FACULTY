import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';

import '../models/auth_user.dart';
import 'auth_api_service.dart';
import 'token_storage_service.dart';

part 'auth_service.g.dart';

class AuthState {
  final AuthUser? currentUser;
  final UserRole currentRole;
  final List<UserRole> availableRoles;
  final bool isAuthenticated;

  AuthState({
    required this.currentUser,
    required this.currentRole,
    required this.availableRoles,
    required this.isAuthenticated,
  });
}

@riverpod
class AuthService extends _$AuthService {
  final List<UserRole> _roles = [
    UserRole.professor,
    UserRole.reviewer,
    UserRole.validator,
  ];
  final TokenStorageService _tokenStorageService = TokenStorageService();
  final AuthApiService _authApiService = AuthApiService();

  @override
  AuthState build() {
    return AuthState(
      currentUser: null,
      currentRole: _roles[0],
      availableRoles: _roles,
      isAuthenticated: false,
    );
  }

  Future<void> setTokens(AuthTokens tokens) async {
    await _tokenStorageService.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
      tokenType: tokens.tokenType,
      expiresAt: tokens.expiresAt,
    );
    setCurrentUserFromAccessToken(tokens.accessToken);
  }

  void setCurrentUserFromAccessToken(String accessToken) {
    final user = AuthUser.fromAccessToken(accessToken);
    state = AuthState(
      currentUser: user,
      currentRole: user.role,
      availableRoles: _roles,
      isAuthenticated: true,
    );
  }

  Future<bool> restoreSession() async {
    final tokens = await _tokenStorageService.loadTokens();
    if (tokens == null) return false;

    if (tokens.expiresAt.isAfter(DateTime.now())) {
      setCurrentUserFromAccessToken(tokens.accessToken);
      return true;
    }

    try {
      final refreshed = await _authApiService.refresh(tokens.refreshToken);
      await setTokens(refreshed);
      return true;
    } catch (_) {
      await _tokenStorageService.clearTokens();
      return false;
    }
  }

  Future<void> logout() async {
    final tokens = await _tokenStorageService.loadTokens();
    if (tokens != null) {
      try {
        await _authApiService.logout(tokens.refreshToken);
      } catch (_) {
        // Local logout should still succeed if the backend is unavailable.
      }
    }
    await _tokenStorageService.clearTokens();
    state = AuthState(
      currentUser: null,
      currentRole: _roles[0],
      availableRoles: _roles,
      isAuthenticated: false,
    );
  }

  void switchRole() {
    final currentIndex = _roles.indexOf(state.currentRole);
    final nextIndex = (currentIndex + 1) % _roles.length;
    state = AuthState(
      currentUser: state.currentUser,
      currentRole: _roles[nextIndex],
      availableRoles: _roles,
      isAuthenticated: state.isAuthenticated,
    );
  }

  void setRole(UserRole role) {
    if (_roles.contains(role)) {
      state = AuthState(
        currentUser: state.currentUser,
        currentRole: role,
        availableRoles: _roles,
        isAuthenticated: state.isAuthenticated,
      );
    }
  }

  bool hasPermission(UserRole requiredRole) {
    return state.currentRole == requiredRole ||
        state.currentRole == UserRole.admin;
  }
}
