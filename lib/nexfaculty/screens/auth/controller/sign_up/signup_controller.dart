import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexfaculty/nexfaculty/services/auth_api_service.dart';
import 'package:nexfaculty/nexfaculty/services/auth_service.dart';
import 'package:nexfaculty/nexfaculty/services/faculty_api_service.dart';
import 'package:nexfaculty/nexfaculty/services/mock_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../models/faculty_profile.dart';
import '../../model/sign_up/signup_state.dart';

part 'signup_controller.g.dart';

@riverpod
class SignupController extends _$SignupController {
  final AuthApiService _authApiService = AuthApiService();
  final FacultyApiService _facultyApiService = FacultyApiService();

  static const _prefilledPhone = '9876543210';
  static const _prefilledEducation = 'Ph.D in Physics';
  static const _prefilledExperience = '8+ Years';
  static const _prefilledSubjects = 'Physics, Mathematics';
  static const _prefilledExams = 'JEE, CBSE Class 12';
  static const _prefilledClasses = '11th Grade, 12th Grade';
  static const _prefilledAccountHolder = 'Nex Faculty Demo';
  static const _prefilledBankName = 'HDFC Bank';
  static const _prefilledAccountNumber = '123456789012';
  static const _prefilledIfsc = 'HDFC0001234';
  static const _prefilledUpi = 'nexfaculty@upi';

  @override
  SignupState build() {
    return _prefilledOnboardingState();
  }

  SignupState _prefilledOnboardingState() {
    return const SignupState(
      phone: _prefilledPhone,
      education: _prefilledEducation,
      experience: _prefilledExperience,
      subjects: _prefilledSubjects,
      exams: _prefilledExams,
      classes: _prefilledClasses,
      accountHolder: _prefilledAccountHolder,
      bankName: _prefilledBankName,
      accountNumber: _prefilledAccountNumber,
      ifsc: _prefilledIfsc,
      upi: _prefilledUpi,
      isPhoneVerified: true,
    );
  }

  Future<void> _saveField(String field, String val) async {
    if (state.email.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'mock_signup_${state.email.toLowerCase()}_$field',
      val,
    );
  }

  List<String> _listFromState(String value) {
    return value
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  String _listToState(List<String> values) => values.join(', ');

  void loadFacultyProfile(FacultyProfile profile) {
    state = state.copyWith(
      name: profile.displayName,
      email: profile.email,
      education: profile.education ?? _prefilledEducation,
      experience: profile.experience ?? _prefilledExperience,
      subjects: profile.subjects.isEmpty
          ? _prefilledSubjects
          : _listToState(profile.subjects),
      exams: profile.exams.isEmpty
          ? _prefilledExams
          : _listToState(profile.exams),
      classes: profile.classes.isEmpty
          ? _prefilledClasses
          : _listToState(profile.classes),
      currentStep: profile.onboardingStep,
      authProvider: 'backend',
      isPhoneVerified: true,
    );
  }

  void startBackendOnboarding(String email) {
    state = _prefilledOnboardingState().copyWith(
      email: email,
      name: email.split('@').first,
      authProvider: 'backend',
      currentStep: 0,
    );
  }

  Future<void> loadStateForUser(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final name =
        prefs.getString('mock_signup_${email.toLowerCase()}_name') ?? '';
    final storedPhone =
        prefs.getString('mock_signup_${email.toLowerCase()}_phone') ??
        _prefilledPhone;
    final phoneMatch = RegExp(r'(\d{10})$').firstMatch(storedPhone);
    final phone = phoneMatch?.group(1) ?? storedPhone;
    final password =
        prefs.getString('mock_signup_${email.toLowerCase()}_password') ?? '';
    final confirmPassword =
        prefs.getString('mock_signup_${email.toLowerCase()}_confirmPassword') ??
        '';
    final education =
        prefs.getString('mock_signup_${email.toLowerCase()}_education') ??
        _prefilledEducation;
    final experience =
        prefs.getString('mock_signup_${email.toLowerCase()}_experience') ??
        _prefilledExperience;
    final subjects =
        prefs.getString('mock_signup_${email.toLowerCase()}_subjects') ??
        _prefilledSubjects;
    final exams =
        prefs.getString('mock_signup_${email.toLowerCase()}_exams') ??
        _prefilledExams;
    final classes =
        prefs.getString('mock_signup_${email.toLowerCase()}_classes') ??
        _prefilledClasses;
    final accountHolder =
        prefs.getString('mock_signup_${email.toLowerCase()}_accountHolder') ??
        _prefilledAccountHolder;
    final bankName =
        prefs.getString('mock_signup_${email.toLowerCase()}_bankName') ??
        _prefilledBankName;
    final accountNumber =
        prefs.getString('mock_signup_${email.toLowerCase()}_accountNumber') ??
        _prefilledAccountNumber;
    final ifsc =
        prefs.getString('mock_signup_${email.toLowerCase()}_ifsc') ??
        _prefilledIfsc;
    final upi =
        prefs.getString('mock_signup_${email.toLowerCase()}_upi') ??
        _prefilledUpi;
    final authProvider =
        prefs.getString('mock_signup_${email.toLowerCase()}_authProvider') ??
        'email';

    final step = await MockAuth.getUserCurrentStep(email);
    final isPhoneVerified =
        (await MockAuth.isMobileVerified(email)) || phone == _prefilledPhone;

    state = state.copyWith(
      name: name,
      email: email,
      phone: phone,
      password: password,
      confirmPassword: confirmPassword,
      education: education,
      experience: experience,
      subjects: subjects,
      exams: exams,
      classes: classes,
      accountHolder: accountHolder,
      bankName: bankName,
      accountNumber: accountNumber,
      ifsc: ifsc,
      upi: upi,
      currentStep: step,
      isPhoneVerified: isPhoneVerified,
      authProvider: authProvider,
    );
  }

  // Update methods for each field
  void updateName(String val) {
    state = state.copyWith(name: val, errorMessage: null);
  }

  void updateEmail(String val) {
    state = state.copyWith(email: val, errorMessage: null);
    _saveField('email', val);
  }

  void updatePhone(String val) {
    state = state.copyWith(phone: val, errorMessage: null);
    _saveField('phone', val);
  }

  void updatePassword(String val) {
    state = state.copyWith(password: val, errorMessage: null);
    _saveField('password', val);
  }

  void updateConfirmPassword(String val) {
    state = state.copyWith(confirmPassword: val, errorMessage: null);
    _saveField('confirmPassword', val);
  }

  void updateEducation(String val) {
    state = state.copyWith(education: val);
  }

  void updateExperience(String val) {
    state = state.copyWith(experience: val);
  }

  void updateSubjects(String val) {
    state = state.copyWith(subjects: val);
  }

  void updateExams(String val) {
    state = state.copyWith(exams: val);
  }

  void updateClasses(String val) {
    state = state.copyWith(classes: val);
  }

  void updateAccountHolder(String val) {
    state = state.copyWith(accountHolder: val);
    _saveField('accountHolder', val);
  }

  void updateBankName(String val) {
    state = state.copyWith(bankName: val);
    _saveField('bankName', val);
  }

  void updateAccountNumber(String val) {
    state = state.copyWith(accountNumber: val);
    _saveField('accountNumber', val);
  }

  void updateIfsc(String val) {
    state = state.copyWith(ifsc: val);
    _saveField('ifsc', val);
  }

  void updateUpi(String val) {
    state = state.copyWith(upi: val);
    _saveField('upi', val);
  }

  void togglePasswordVisibility() =>
      state = state.copyWith(obscurePassword: !state.obscurePassword);
  void toggleConfirmPasswordVisibility() => state = state.copyWith(
    obscureConfirmPassword: !state.obscureConfirmPassword,
  );

  // Multi-Step Onboarding Wizard Helpers
  void setStep(int step) =>
      state = state.copyWith(currentStep: step, errorMessage: null);

  Future<bool> nextStep() async {
    final current = state.currentStep;
    if (current == 0) {
      if (state.name.isEmpty || state.email.isEmpty) {
        state = state.copyWith(errorMessage: 'Please enter name and email');
        return false;
      }
      if (state.authProvider == 'email' && state.password.length < 8) {
        state = state.copyWith(
          errorMessage: 'Password must be at least 8 characters',
        );
        return false;
      }
      state = state.copyWith(isLoading: true, errorMessage: null);
      final loginPwd = state.authProvider == 'email'
          ? state.password
          : '${state.authProvider}_login_oauth';
      try {
        final isAlreadyAuthenticated = ref
            .read(authServiceProvider)
            .isAuthenticated;
        if (!isAlreadyAuthenticated) {
          final tokens = await _authApiService.register(
            email: state.email.trim(),
            username: _usernameFromSignup(),
            password: loginPwd,
          );
          await ref.read(authServiceProvider.notifier).setTokens(tokens);
        }
        await _createOrUpdateProfile(onboardingStep: 1);
      } on AuthApiException catch (error) {
        state = state.copyWith(isLoading: false, errorMessage: error.message);
        return false;
      } on FacultyApiException catch (error) {
        state = state.copyWith(isLoading: false, errorMessage: error.message);
        return false;
      } catch (_) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Unable to start onboarding. Please try again.',
        );
        return false;
      }
      await MockAuth.register(state.email, loginPwd);
      await MockAuth.setCurrentUser(state.email);
      state = state.copyWith(isLoading: false, currentStep: 1);
      return true;
    } else if (current == 1) {
      if (!state.isPhoneVerified) {
        state = state.copyWith(errorMessage: 'Mobile number must be verified');
        return false;
      }
      try {
        await _facultyApiService.saveOnboarding(onboardingStep: 2);
      } on FacultyApiException catch (error) {
        state = state.copyWith(errorMessage: error.message);
        return false;
      }
      state = state.copyWith(currentStep: 2);
      return true;
    } else if (current == 2) {
      if (state.education.isEmpty ||
          state.experience.isEmpty ||
          state.subjects.isEmpty ||
          state.exams.isEmpty ||
          state.classes.isEmpty) {
        state = state.copyWith(
          errorMessage: 'Please complete all professional details',
        );
        return false;
      }
      try {
        await _facultyApiService.saveOnboarding(
          displayName: state.name,
          education: state.education,
          experience: state.experience,
          subjects: _listFromState(state.subjects),
          exams: _listFromState(state.exams),
          classes: _listFromState(state.classes),
          onboardingStep: 3,
        );
      } on FacultyApiException catch (error) {
        state = state.copyWith(errorMessage: error.message);
        return false;
      }
      state = state.copyWith(currentStep: 3);
      return true;
    }
    return false;
  }

  void prevStep() {
    if (state.currentStep > 0) {
      final prev = state.currentStep - 1;
      state = state.copyWith(currentStep: prev, errorMessage: null);
    }
  }

  void setAuthProvider(String provider) {
    state = state.copyWith(authProvider: provider);
    _saveField('authProvider', provider);
  }

  void decrementOtpTimer() {
    if (state.otpTimer > 0) {
      state = state.copyWith(otpTimer: state.otpTimer - 1);
    }
  }

  void prefillSocialAuth(String name, String email, String provider) {
    state = state.copyWith(
      name: name,
      email: email,
      authProvider: provider,
      isVerified: true, // Social auth pre-verifies email
      password: '',
      confirmPassword: '',
      errorMessage: null,
      successMessage:
          'Successfully connected via $provider! Basic profile prefilled.',
    );
    if (email.isNotEmpty) {
      final loginPwd = '${provider}_login_oauth';
      MockAuth.register(email, loginPwd);
      MockAuth.setCurrentUser(email);
      MockAuth.setUserCurrentStep(email, 1);
      _saveField('name', name);
      _saveField('authProvider', provider);
    }
  }

  Future<void> sendOtp() async {
    if (state.email.isEmpty || !state.email.contains('@')) {
      state = state.copyWith(
        errorMessage: 'Please enter a valid email for verification',
      );
      return;
    }
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    state = state.copyWith(
      isLoading: false,
      isOtpSent: true,
      successMessage: 'Verification code sent to ${state.email}',
    );
  }

  Future<bool> verifyOtp(String code) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    if (code == '123456') {
      state = state.copyWith(
        isLoading: false,
        isVerified: true,
        isOtpSent: false,
        successMessage: 'Email verified successfully!',
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid OTP code. Try 123456',
      );
      return false;
    }
  }

  Future<void> sendMobileOtp() async {
    final digitsOnly = state.phone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length != 10) {
      state = state.copyWith(
        errorMessage: 'Please enter a valid 10-digit mobile number',
      );
      return;
    }
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    state = state.copyWith(
      isLoading: false,
      isOtpSent: true,
      otpTimer: 30,
      successMessage: 'Mobile OTP sent successfully! Use 123456',
    );
  }

  Future<bool> verifyMobileOtp(String code) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    if (code == '123456') {
      state = state.copyWith(
        isLoading: false,
        isPhoneVerified: true,
        successMessage: 'Mobile number verified successfully!',
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid OTP code. Try 123456',
      );
      return false;
    }
  }

  Future<bool> signup() async {
    // 1. Validate required fields based on provider type
    if (state.name.isEmpty || state.email.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please complete account creation details',
      );
      return false;
    }

    if (state.authProvider == 'email') {
      if (state.password.isEmpty || state.confirmPassword.isEmpty) {
        state = state.copyWith(errorMessage: 'Password fields cannot be empty');
        return false;
      }
      if (state.password != state.confirmPassword) {
        state = state.copyWith(errorMessage: 'Passwords do not match');
        return false;
      }
    }

    if (!state.isPhoneVerified) {
      state = state.copyWith(
        errorMessage: 'Mobile verification is required to complete signup',
      );
      return false;
    }

    if (state.education.isEmpty ||
        state.experience.isEmpty ||
        state.subjects.isEmpty ||
        state.exams.isEmpty ||
        state.classes.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Please fill all required professional details',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _facultyApiService.saveOnboarding(
        displayName: state.name,
        education: state.education,
        experience: state.experience,
        subjects: _listFromState(state.subjects),
        exams: _listFromState(state.exams),
        classes: _listFromState(state.classes),
        onboardingStep: 3,
      );
      await _facultyApiService.completeOnboarding();

      state = state.copyWith(
        isLoading: false,
        successMessage: 'Registration successful!',
      );
      return true;
    } on FacultyApiException catch (error) {
      state = state.copyWith(isLoading: false, errorMessage: error.message);
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'An error occurred',
      );
      return false;
    }
  }

  // In signup_controller.dart
  void reset() {
    state = _prefilledOnboardingState();
    // Optionally clear MockAuth saved signup data if needed
  }

  String _usernameFromSignup() {
    final base = state.name.trim().isNotEmpty
        ? state.name.trim()
        : state.email.split('@').first;
    final username = base.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    if (username.length >= 3) return username;
    return '${username}user'.substring(0, 3);
  }

  Future<void> _createOrUpdateProfile({required int onboardingStep}) async {
    try {
      await _facultyApiService.createMyProfile(
        displayName: state.name,
        onboardingStep: onboardingStep,
      );
    } on FacultyApiException catch (error) {
      if (!error.isNotFound && error.statusCode != 409) rethrow;
      await _facultyApiService.saveOnboarding(
        displayName: state.name,
        onboardingStep: onboardingStep,
      );
    }
  }
}
