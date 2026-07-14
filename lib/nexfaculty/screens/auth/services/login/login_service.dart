import 'dart:async';

abstract class LoginService {
  Future<bool> login(String email, String password);
}

class MockLoginService implements LoginService {
  @override
  Future<bool> login(String email, String password) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));
    // Simple mock logic
    return email.isNotEmpty && password.length >= 6;
  }
}
