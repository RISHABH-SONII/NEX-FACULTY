import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_state.freezed.dart';

@freezed
class SignupState with _$SignupState {
  const factory SignupState({
    // Basic Info
    @Default('') String name,
    @Default('') String email,
    @Default('') String phone,
    @Default('') String password,
    @Default('') String confirmPassword,
    
    // Professional Details
    @Default('') String education,
    @Default('') String experience,
    @Default('') String subjects,
    @Default('') String exams,
    @Default('') String classes,
    
    // Payment Info
    @Default('') String accountHolder,
    @Default('') String bankName,
    @Default('') String accountNumber,
    @Default('') String ifsc,
    @Default('') String upi,

    @Default(false) bool isLoading,
    @Default(true) bool obscurePassword,
    @Default(true) bool obscureConfirmPassword,
    @Default(false) bool isOtpSent,
    @Default(false) bool isVerified,
    String? errorMessage,
    String? successMessage,
    
    // Multi-Step Onboarding states
    @Default(0) int currentStep,
    @Default('email') String authProvider,
    @Default(false) bool isPhoneVerified,
    @Default(0) int otpTimer,
  }) = _SignupState;
}
