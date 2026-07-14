import 'dart:async';

abstract class SignupService {
  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    String? education,
    String? experience,
    String? subjects,
    String? exams,
    String? classes,
    String? accountHolder,
    String? bankName,
    String? accountNumber,
    String? ifsc,
    String? upi,
  });
}

class MockSignupService implements SignupService {
  @override
  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    String? education,
    String? experience,
    String? subjects,
    String? exams,
    String? classes,
    String? accountHolder,
    String? bankName,
    String? accountNumber,
    String? ifsc,
    String? upi,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    // In a real app, this would hit an API
    return true;
  }
}
