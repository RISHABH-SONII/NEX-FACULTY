import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:nexfaculty/nexfaculty/theme/app_colors.dart';
import 'package:nexfaculty/nexfaculty/theme/app_strings.dart';
import 'package:nexfaculty/nexfaculty/theme/app_screen.dart';
import 'package:nexfaculty/nexfaculty/services/mock_auth.dart';
import 'package:nexfaculty/nexfaculty/services/oauth_service.dart';

import '../../controller/sign_up/signup_controller.dart';
import '../../model/sign_up/signup_state.dart';

class NexScholarsSignupFormWidget extends ConsumerStatefulWidget {
  final bool isDesktop;
  final int? initialStep;
  final VoidCallback? onLogin;

  const NexScholarsSignupFormWidget({
    super.key,
    this.isDesktop = true,
    this.initialStep,
    this.onLogin,
  });

  @override
  ConsumerState<NexScholarsSignupFormWidget> createState() =>
      _NexScholarsSignupFormWidgetState();
}

class _NexScholarsSignupFormWidgetState
    extends ConsumerState<NexScholarsSignupFormWidget>
    with TickerProviderStateMixin {
  // Controller references
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  final _pwCtrl = TextEditingController();
  final _confirmPwCtrl = TextEditingController();

  final _educationCtrl = TextEditingController();
  final _experienceCtrl = TextEditingController();

  final _accountHolderCtrl = TextEditingController();
  final _bankNameCtrl = TextEditingController();
  final _accountNumberCtrl = TextEditingController();
  final _ifscCtrl = TextEditingController();
  final _upiCtrl = TextEditingController();

  late AnimationController _fadeController;
  late AnimationController _slideController;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();

    // Set initial text controllers on build post-frame to match state if preserved
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final notifier = ref.read(signupControllerProvider.notifier);

      // IMPORTANT: Reset state when coming fresh from login or new signup
      final isComingFromLogin =
          widget.initialStep == null; // or use a better flag
      final hasPreparedOnboardingState = ref
          .read(signupControllerProvider)
          .email
          .isNotEmpty;
      if (isComingFromLogin && !hasPreparedOnboardingState) {
        notifier.reset(); // â† Add this
        _nameCtrl.clear();
        _emailCtrl.clear();
        _mobileCtrl.clear();
        _pwCtrl.clear();
        _confirmPwCtrl.clear();
        _educationCtrl.clear();
        _experienceCtrl.clear();
        _accountHolderCtrl.clear();
        _bankNameCtrl.clear();
        _accountNumberCtrl.clear();
        _ifscCtrl.clear();
        _upiCtrl.clear();
      }

      final currentUser = await MockAuth.getCurrentUser();
      if (currentUser != null) {
        await notifier.loadStateForUser(currentUser);
      }
      if (widget.initialStep != null) {
        notifier.setStep(widget.initialStep!);
      }

      if (mounted) {
        final state = ref.read(signupControllerProvider);
        _nameCtrl.text = state.name;
        _emailCtrl.text = state.email;
        _mobileCtrl.text = state.phone;
        _pwCtrl.text = state.password;
        _confirmPwCtrl.text = state.confirmPassword;
        _educationCtrl.text = state.education;
        _experienceCtrl.text = state.experience;
        _accountHolderCtrl.text = state.accountHolder;
        _bankNameCtrl.text = state.bankName;
        _accountNumberCtrl.text = state.accountNumber;
        _ifscCtrl.text = state.ifsc;
        _upiCtrl.text = state.upi;
      }
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _mobileCtrl.dispose();
    _pwCtrl.dispose();
    _confirmPwCtrl.dispose();
    _educationCtrl.dispose();
    _experienceCtrl.dispose();
    _accountHolderCtrl.dispose();
    _bankNameCtrl.dispose();
    _accountNumberCtrl.dispose();
    _ifscCtrl.dispose();
    _upiCtrl.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  // Real-time email validation
  bool _isValidEmail(String email) {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);
  }

  // Strong password validation
  bool _isStrongPassword(String password) {
    if (password.length < 6) return false;
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasDigits = password.contains(RegExp(r'[0-9]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    return hasUppercase && hasDigits && hasLowercase;
  }

  // Validate current step
  bool _canContinue(SignupState state) {
    switch (state.currentStep) {
      case 0:
        if (state.name.isEmpty ||
            state.email.isEmpty ||
            !_isValidEmail(state.email)) {
          return false;
        }
        if (state.authProvider == 'email') {
          return state.password.isNotEmpty &&
              _isStrongPassword(state.password) &&
              state.password == state.confirmPassword;
        }
        return true;
      case 1:
        return state.isPhoneVerified;
      case 2:
        return state.education.isNotEmpty &&
            state.experience.isNotEmpty &&
            state.subjects.isNotEmpty &&
            state.exams.isNotEmpty &&
            state.classes.isNotEmpty;
      case 3:
        return true; // Optional step
      default:
        return false;
    }
  }

  void _startGoogleOAuth() async {
    FocusManager.instance.primaryFocus?.unfocus();
    try {
      await OAuthService().startGoogleOAuth();
    } on OAuthLaunchException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.message),
          backgroundColor: AppColors.redAccent,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to start Google sign-in'),
          backgroundColor: AppColors.redAccent,
        ),
      );
    }
  }

  // Launch Microsoft / Apple social auth mock dialog.
  void _triggerSocialAuth(
    String provider,
    Color accentColor,
    Widget logo,
    List<Map<String, String>> accounts,
  ) async {
    final notifier = ref.read(signupControllerProvider.notifier);
    final email = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return _SocialSignInDialog(
          providerName: provider,
          logo: logo,
          accentColor: accentColor,
          accounts: accounts,
        );
      },
    );

    if (email != null && mounted) {
      final name = accounts.firstWhere(
        (element) => element['email'] == email,
        orElse: () => {'name': email.split('@').first, 'email': email},
      )['name']!;

      notifier.prefillSocialAuth(name, email, provider.toLowerCase());
      _nameCtrl.text = name;
      _emailCtrl.text = email;

      // Automatically advance to Step 2 (Mobile Verification)
      notifier.setStep(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signupControllerProvider);
    final notifier = ref.read(signupControllerProvider.notifier);
    final screenWidth = AppScreen.width;
    final isMobile = screenWidth < 480;

    final double computedMaxWidth = (screenWidth >= 1000 && screenWidth <= 1200)
        ? 380
        : 420;

    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
          .animate(
            CurvedAnimation(
              parent: _slideController,
              curve: Curves.fastOutSlowIn,
            ),
          ),
      child: FadeTransition(
        opacity: _fadeController,
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(maxWidth: computedMaxWidth),
          decoration: BoxDecoration(
            color: isMobile ? AppColors.surfaceMobile : AppColors.white,
            borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
            boxShadow: isMobile
                ? null
                : [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.05),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 36,
              vertical: isMobile ? 24 : 36,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress Stepper Bar
                _StepperProgress(
                  currentStep: state.currentStep,
                  isDesktop: widget.isDesktop,
                ),
                const SizedBox(height: 24),

                // Form Header Title
                _buildHeaderTitle(state),
                const SizedBox(height: 24),

                // Steps Animated Swapper
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.08, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    );
                  },
                  child: _buildStepContent(state, notifier),
                ),
                const SizedBox(height: 32),

                // Navigation Control Actions
                _buildNavigationActions(state, notifier),

                const SizedBox(height: 20),
                if (state.currentStep == 0)
                  Center(
                    child: _LoginLink(
                      onTap:
                          widget.onLogin ??
                          () {
                            if (Navigator.of(context).canPop()) {
                              Navigator.of(context).pop();
                            }
                            context.go(AppStrings.routeLogin);
                          },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Steps Builder Router
  Widget _buildStepContent(SignupState state, SignupController notifier) {
    switch (state.currentStep) {
      case 0:
        return _buildStepAccountCreation(state, notifier);
      case 1:
        return _buildStepMobileVerification(state, notifier);
      case 2:
        return _buildStepProfessionalDetails(state, notifier);
      case 3:
        return _buildStepPaymentInformation(state, notifier);
      default:
        return const SizedBox.shrink();
    }
  }

  // STEP 1 - Account Creation Layout
  Widget _buildStepAccountCreation(
    SignupState state,
    SignupController notifier,
  ) {
    final isSocial = state.authProvider != 'email';
    return Column(
      key: const ValueKey('step_account_creation'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!isSocial) ...[
          const _SocialLabel(label: 'Register with Social Profile'),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SocialButton(
                child: Image.asset(
                  'assets/images/google.png',
                  width: 24,
                  height: 24,
                ),
                onTap: _startGoogleOAuth,
              ),
              const SizedBox(width: 16),
              _SocialButton(
                child: const FaIcon(
                  FontAwesomeIcons.microsoft,
                  color: AppColors.microsoftBlue,
                  size: 24,
                ),
                onTap: () => _triggerSocialAuth(
                  'Microsoft',
                  AppColors.microsoftBlue,
                  const FaIcon(
                    FontAwesomeIcons.microsoft,
                    color: AppColors.microsoftBlue,
                    size: 32,
                  ),
                  const [
                    {
                      'name': 'Rishabh NexScholars',
                      'email': 'rishabh@nexscholars.com',
                    },
                  ],
                ),
              ),
              const SizedBox(width: 16),
              _SocialButton(
                child: const FaIcon(
                  FontAwesomeIcons.apple,
                  color: AppColors.black,
                  size: 24,
                ),
                onTap: () => _triggerSocialAuth(
                  'Apple',
                  AppColors.black,
                  const FaIcon(
                    FontAwesomeIcons.apple,
                    color: AppColors.black,
                    size: 32,
                  ),
                  const [
                    {'name': 'Rishabh AppleID', 'email': 'r.sharma@icloud.com'},
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const _OrDivider(),
          const SizedBox(height: 24),
        ],

        if (isSocial) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.amber50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.amber200),
            ),
            child: Row(
              children: [
                Icon(Icons.verified_user_rounded, color: AppColors.amber800),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Signed in via ${state.authProvider.toUpperCase()}',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.amber900,
                      fontSize: 13,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    notifier.prefillSocialAuth('', '', 'email');
                    _nameCtrl.clear();
                    _emailCtrl.clear();
                  },
                  child: const Text(
                    'Reset',
                    style: TextStyle(color: AppColors.redAccent),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        // Full Name Field
        _buildInputFieldWithLabel(
          label: 'Full Name',
          controller: _nameCtrl,
          hint: 'Enter your full name',
          prefixIcon: Icons.person_outline,
          readOnly: isSocial,
          onChanged: notifier.updateName,
        ),
        const SizedBox(height: 16),

        // Email Field
        _buildInputFieldWithLabel(
          label: 'Email Address',
          controller: _emailCtrl,
          hint: 'Enter your email address',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
          readOnly: isSocial,
          onChanged: notifier.updateEmail,
          suffix: (state.email.isNotEmpty && _isValidEmail(state.email))
              ? const Icon(Icons.check_circle, color: AppColors.green)
              : null,
        ),
        const SizedBox(height: 16),

        // Password & Confirm Password (only for email provider)
        if (!isSocial) ...[
          _buildPasswordFieldWithLabel(
            label: 'Password',
            controller: _pwCtrl,
            hint: 'Password (min. 6 chars, A-Z, 0-9)',
            isObscured: state.obscurePassword,
            onToggle: notifier.togglePasswordVisibility,
            onChanged: notifier.updatePassword,
          ),
          const SizedBox(height: 16),
          _buildPasswordFieldWithLabel(
            label: 'Confirm Password',
            controller: _confirmPwCtrl,
            hint: 'Re-enter your password',
            isObscured: state.obscureConfirmPassword,
            onToggle: notifier.toggleConfirmPasswordVisibility,
            onChanged: notifier.updateConfirmPassword,
          ),
        ],
      ],
    );
  }

  // STEP 2 - Mobile Verification Layout
  Widget _buildStepMobileVerification(
    SignupState state,
    SignupController notifier,
  ) {
    return _Step2MobileVerification(
      key: const ValueKey('step_mobile_verification'),
      state: state,
      notifier: notifier,
      mobileCtrl: _mobileCtrl,
    );
  }

  // STEP 3 - Professional Details Layout
  Widget _buildStepProfessionalDetails(
    SignupState state,
    SignupController notifier,
  ) {
    return Column(
      key: const ValueKey('step_professional_details'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildInputFieldWithLabel(
          label: 'Highest Qualification',
          controller: _educationCtrl,
          hint: 'e.g. Ph.D in Physics, Master of Arts',
          prefixIcon: Icons.school_outlined,
          onChanged: notifier.updateEducation,
        ),
        const SizedBox(height: 16),

        _buildInputFieldWithLabel(
          label: 'Years of Teaching Experience',
          controller: _experienceCtrl,
          hint: 'e.g. 5 Years, 8+ Years',
          prefixIcon: Icons.work_outline,
          onChanged: notifier.updateExperience,
        ),
        const SizedBox(height: 16),

        // Subjects Searchable Multi-Select
        _SearchableMultiSelectChips(
          label: 'Subjects Teaching',
          hintText: 'Select one or more subjects',
          selectedItemsString: state.subjects,
          allItems: const [
            'Mathematics',
            'Physics',
            'Chemistry',
            'Biology',
            'English',
            'Computer Science',
            'History',
            'Geography',
          ],
          onChanged: notifier.updateSubjects,
        ),
        const SizedBox(height: 16),

        // Exams Searchable Multi-Select
        _SearchableMultiSelectChips(
          label: 'Exams Preparing For',
          hintText: 'Select exams you prepare students for',
          selectedItemsString: state.exams,
          allItems: const [
            'JEE',
            'NEET',
            'CBSE Class 10',
            'CBSE Class 12',
            'Olympiad',
            'SAT',
            'IB',
            'ICSE',
          ],
          onChanged: notifier.updateExams,
        ),
        const SizedBox(height: 16),

        // Classes Searchable Multi-Select
        _SearchableMultiSelectChips(
          label: 'Classes Teaching',
          hintText: 'Select classes or grade levels',
          selectedItemsString: state.classes,
          allItems: const [
            '9th Grade',
            '10th Grade',
            '11th Grade',
            '12th Grade',
            'Undergraduate',
            'Postgraduate',
          ],
          onChanged: notifier.updateClasses,
        ),
      ],
    );
  }

  // STEP 4 - Optional Payment Information Layout
  Widget _buildStepPaymentInformation(
    SignupState state,
    SignupController notifier,
  ) {
    return Column(
      key: const ValueKey('step_payment_information'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.blueBright50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.blueBright100),
          ),
          child: Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: AppColors.blueBright700,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'This step is completely optional. You can skip this step and complete the registration immediately.',
                  style: TextStyle(
                    color: AppColors.blueBright900,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        _buildInputFieldWithLabel(
          label: 'Account Holder Name',
          controller: _accountHolderCtrl,
          hint: 'As listed on Bank Statement',
          prefixIcon: Icons.badge_outlined,
          onChanged: notifier.updateAccountHolder,
        ),
        const SizedBox(height: 16),

        _buildInputFieldWithLabel(
          label: 'Bank Name',
          controller: _bankNameCtrl,
          hint: 'e.g. State Bank of India, HDFC',
          prefixIcon: Icons.account_balance_outlined,
          onChanged: notifier.updateBankName,
        ),
        const SizedBox(height: 16),

        _buildInputFieldWithLabel(
          label: 'Account Number',
          controller: _accountNumberCtrl,
          hint: 'Enter your Bank Account number',
          prefixIcon: Icons.numbers_outlined,
          keyboardType: TextInputType.number,
          onChanged: notifier.updateAccountNumber,
        ),
        const SizedBox(height: 16),

        _buildInputFieldWithLabel(
          label: 'IFSC Code',
          controller: _ifscCtrl,
          hint: 'e.g. SBIN0001234',
          prefixIcon: Icons.qr_code_outlined,
          onChanged: notifier.updateIfsc,
        ),
        const SizedBox(height: 16),

        _buildInputFieldWithLabel(
          label: 'UPI ID (Optional fallback)',
          controller: _upiCtrl,
          hint: 'e.g. name@upi',
          prefixIcon: Icons.payment_outlined,
          onChanged: notifier.updateUpi,
        ),
      ],
    );
  }

  // Interactive Header Text Dynamic by Step
  Widget _buildHeaderTitle(SignupState state) {
    String title = 'Create Account';
    String subtitle = 'Enter basic credentials to begin onboarding';

    switch (state.currentStep) {
      case 0:
        title = 'Account Creation';
        subtitle = 'Setup your secure login details';
        break;
      case 1:
        title = 'Mobile Verification';
        subtitle = 'Secure your faculty profile via SMS OTP';
        break;
      case 2:
        title = 'Professional Profile';
        subtitle = 'Add qualifications & educational expertise';
        break;
      case 3:
        title = 'Payout Information';
        subtitle = 'Add direct deposit bank details (Optional)';
        break;
    }

    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.blue,
            fontFamily: 'DM Sans',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.gray600,
            fontWeight: FontWeight.w500,
            fontFamily: 'DM Sans',
          ),
        ),
      ],
    );
  }

  // Navigation Control Actions Row
  Widget _buildNavigationActions(SignupState state, SignupController notifier) {
    final isFirstStep = state.currentStep == 0;
    final isLastStep = state.currentStep == 3;
    final nextValid = _canContinue(state);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (!isFirstStep || widget.onLogin != null)
              SizedBox(
                width: 90,
                child: OutlinedButton(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          if (isFirstStep) {
                            widget.onLogin?.call();
                          } else {
                            notifier.prevStep();
                          }
                        },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.gray300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Back',
                    style: TextStyle(
                      color: AppColors.gray600,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            if (!isFirstStep || widget.onLogin != null)
              const SizedBox(width: 12),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  gradient: nextValid && !state.isLoading
                      ? const LinearGradient(
                          colors: [AppColors.blue, AppColors.blueHover],
                        )
                      : null,
                  color: nextValid && !state.isLoading
                      ? null
                      : AppColors.gray300,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ElevatedButton(
                  onPressed: (!nextValid || state.isLoading)
                      ? null
                      : () async {
                          if (isLastStep) {
                            final success = await notifier.signup();
                            if (success && mounted) {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              }
                              context.go(AppStrings.routeDashboard);
                            }
                          } else {
                            await notifier.nextStep();
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.transparent,
                    shadowColor: AppColors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: state.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: AppColors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          isLastStep ? 'Complete Registration' : 'Continue',
                          style: TextStyle(
                            color: nextValid
                                ? AppColors.white
                                : AppColors.gray500,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
        if (isLastStep) ...[
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: state.isLoading
                ? null
                : () async {
                    final success = await notifier.signup();
                    if (success && mounted) {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                      context.go(AppStrings.routeDashboard);
                    }
                  },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.blue, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text(
              'Skip For Now',
              style: TextStyle(
                color: AppColors.blue,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ],
    );
  }

  // Field construction helper
  Widget _buildInputFieldWithLabel({
    required String label,
    required TextEditingController controller,
    required String hint,
    IconData? prefixIcon,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    ValueChanged<String>? onChanged,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label),
        const SizedBox(height: 8),
        _InputField(
          controller: controller,
          hint: hint,
          prefixIcon: prefixIcon,
          readOnly: readOnly,
          keyboardType: keyboardType,
          onChanged: onChanged,
          suffix: suffix,
        ),
      ],
    );
  }

  // Password construction helper
  Widget _buildPasswordFieldWithLabel({
    required String label,
    required TextEditingController controller,
    required String hint,
    required bool isObscured,
    required VoidCallback onToggle,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label),
        const SizedBox(height: 8),
        _InputField(
          controller: controller,
          hint: hint,
          isPassword: true,
          pwVisible: !isObscured,
          onTogglePassword: onToggle,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

//  STEPPER TIMELINE PROGRESS INDICATOR
class _StepperProgress extends StatelessWidget {
  final int currentStep;
  final bool isDesktop;

  const _StepperProgress({required this.currentStep, this.isDesktop = false});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppScreen.width < 480;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: isMobile ? 16 : 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: isMobile
              ? const Radius.circular(16)
              : const Radius.circular(0),
          bottomRight: isMobile
              ? const Radius.circular(16)
              : const Radius.circular(0),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(4, (index) {
          final isCompleted = currentStep > index;
          final isActive = currentStep == index;
          final label = _getStepLabel(index);

          final content = Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isMobile) ...[
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isActive
                            ? AppColors.white
                            : (isCompleted
                                  ? AppColors.white70
                                  : AppColors.white38),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  // Circle Step Icon
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? AppColors.green
                          : (isActive ? AppColors.gold : AppColors.white24),
                      border: isActive
                          ? Border.all(color: AppColors.white, width: 1.5)
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: isCompleted
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.white,
                          )
                        : Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: isActive
                                  ? AppColors.black87
                                  : AppColors.white70,
                            ),
                          ),
                  ),
                ],
              ),
              if (index < 3)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 13),
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      color: isCompleted ? AppColors.green : AppColors.white24,
                    ),
                  ),
                ),
            ],
          );

          return index == 3 ? content : Expanded(child: content);
        }),
      ),
    );
  }

  String _getStepLabel(int index) {
    switch (index) {
      case 0:
        return 'Account';
      case 1:
        return 'Verification';
      case 2:
        return 'Profile';
      case 3:
        return 'Payment';
      default:
        return '';
    }
  }
}

//  STEP 2 SUB-COMPONENTS & COUNTDOWN
class _Step2MobileVerification extends StatefulWidget {
  final SignupState state;
  final SignupController notifier;
  final TextEditingController mobileCtrl;

  const _Step2MobileVerification({
    super.key,
    required this.state,
    required this.notifier,
    required this.mobileCtrl,
  });

  @override
  State<_Step2MobileVerification> createState() =>
      _Step2MobileVerificationState();
}

class _Step2MobileVerificationState extends State<_Step2MobileVerification> {
  final _otpInputCtrl = TextEditingController();
  bool _otpSent = false;
  Timer? _timer;
  int _countdown = 30;

  bool get _isMobileNumberValid {
    final digitsOnly = widget.mobileCtrl.text.replaceAll(RegExp(r'\D'), '');
    return digitsOnly.length == 10;
  }

  @override
  void initState() {
    super.initState();
    if (widget.state.isPhoneVerified) {
      _otpSent = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpInputCtrl.dispose();
    super.dispose();
  }

  void _startTimer() {
    _countdown = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        setState(() {
          _timer?.cancel();
        });
      } else {
        setState(() {
          _countdown--;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.state.isPhoneVerified) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.green50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.green200),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.green,
              ),
              child: const Icon(Icons.check, color: AppColors.white, size: 36),
            ),
            const SizedBox(height: 16),
            const Text(
              'Verification Success!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.green,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your mobile number has been successfully verified securely. Click "Continue" to proceed to professional setup.',
              style: TextStyle(
                color: AppColors.gray700,
                fontSize: 13,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (_otpSent) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'We have sent a 6-digit verification code to ${widget.mobileCtrl.text}. Use mock PIN 123456.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.gray700,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Stylized PIN field overlay
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  final text = _otpInputCtrl.text;
                  final char = text.length > index ? text[index] : '';
                  final isCurrent = text.length == index;
                  return Container(
                    width: 44,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isCurrent
                            ? AppColors.gold
                            : (char.isNotEmpty
                                  ? AppColors.blue
                                  : AppColors.gray400),
                        width: isCurrent ? 2.2 : 1.5,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: AppColors.gold.withValues(alpha: 0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : (char.isNotEmpty
                                ? [
                                    BoxShadow(
                                      color: AppColors.blue.withValues(
                                        alpha: 0.1,
                                      ),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : null),
                    ),
                    alignment: Alignment.center,
                    child: isCurrent
                        ? const _BlinkingCursor()
                        : Text(
                            char,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                  );
                }),
              ),
              Opacity(
                opacity: 0.01,
                child: TextField(
                  controller: _otpInputCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  autofocus: true,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (val) {
                    setState(() {});
                    if (val.length == 6) {
                      _triggerVerify(val);
                    }
                  },
                  decoration: const InputDecoration(counterText: ''),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          ElevatedButton(
            onPressed: _otpInputCtrl.text.length < 6 || widget.state.isLoading
                ? null
                : () => _triggerVerify(_otpInputCtrl.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: widget.state.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(color: AppColors.white),
                  )
                : const Text(
                    'Verify OTP',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
          ),
          const SizedBox(height: 16),

          // Resend Timer Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Didn\'t receive OTP? ',
                style: TextStyle(color: AppColors.gray600, fontSize: 13),
              ),
              _countdown > 0
                  ? Text(
                      'Resend in ${_countdown}s',
                      style: const TextStyle(
                        color: AppColors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    )
                  : TextButton(
                      onPressed: () {
                        widget.notifier.sendMobileOtp();
                        _startTimer();
                      },
                      child: const Text(
                        'Resend OTP',
                        style: TextStyle(
                          color: AppColors.gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
            ],
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FieldLabel(label: 'Country / Region'),
        const SizedBox(height: 8),
        IntlPhoneField(
          controller: widget.mobileCtrl,
          initialCountryCode: 'IN',
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'DM Sans',
            color: AppColors.textPrimary,
          ),
          dropdownTextStyle: const TextStyle(
            fontSize: 16,
            fontFamily: 'DM Sans',
            color: AppColors.textPrimary,
          ),
          disableLengthCheck: true,
          pickerDialogStyle: PickerDialogStyle(
            width: 320,
            backgroundColor: AppColors.white,
            searchFieldInputDecoration: InputDecoration(
              hintText: 'Search Country',
              filled: true,
              fillColor: AppColors.gray50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.gray300),
              ),
              prefixIcon: const Icon(Icons.search, color: AppColors.gray500),
            ),
          ),
          decoration: InputDecoration(
            hintText: 'Enter mobile number',
            hintStyle: TextStyle(
              fontSize: 16,
              fontFamily: 'DM Sans',
              color: AppColors.gray500,
            ),
            filled: true,
            fillColor: AppColors.gray50,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.gray300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.gray300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.gold),
            ),
          ),
          onChanged: (phone) {
            widget.notifier.updatePhone(phone.number);
          },
        ),
        const SizedBox(height: 24),

        ElevatedButton(
          onPressed: !_isMobileNumberValid || widget.state.isLoading
              ? null
              : () async {
                  await widget.notifier.sendMobileOtp();
                  setState(() {
                    _otpSent = true;
                  });
                  _startTimer();
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: widget.state.isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(color: AppColors.white),
                )
              : const Text(
                  'Send Verification SMS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
        ),
      ],
    );
  }

  void _triggerVerify(String code) async {
    final ok = await widget.notifier.verifyMobileOtp(code);
    if (!ok) {
      _otpInputCtrl.clear();
      setState(() {});
    }
  }
}

//  SEARCHABLE MULTI-SELECT CHIPS
class _SearchableMultiSelectChips extends StatefulWidget {
  final String label;
  final String hintText;
  final String selectedItemsString;
  final List<String> allItems;
  final ValueChanged<String> onChanged;

  const _SearchableMultiSelectChips({
    required this.label,
    required this.hintText,
    required this.selectedItemsString,
    required this.allItems,
    required this.onChanged,
  });

  @override
  State<_SearchableMultiSelectChips> createState() =>
      _SearchableMultiSelectChipsState();
}

class _SearchableMultiSelectChipsState
    extends State<_SearchableMultiSelectChips> {
  final _searchCtrl = TextEditingController();
  final _focusNode = FocusNode();
  bool _isDropdownOpen = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted) {
        setState(() {
          if (_focusNode.hasFocus) {
            _isDropdownOpen = true;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<String> get _selectedList {
    if (widget.selectedItemsString.isEmpty) return [];
    return widget.selectedItemsString
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  void _toggleItem(String item) {
    final current = List<String>.from(_selectedList);
    if (current.contains(item)) {
      current.remove(item);
    } else {
      current.add(item);
    }
    widget.onChanged(current.join(', '));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppScreen.width < 480;
    final query = _searchCtrl.text.toLowerCase();
    final suggestions = widget.allItems
        .where(
          (item) =>
              item.toLowerCase().contains(query) &&
              !_selectedList.contains(item),
        )
        .toList();

    return TapRegion(
      onTapOutside: (event) {
        if (mounted) {
          _focusNode.unfocus();
          setState(() {
            _isDropdownOpen = false;
          });
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FieldLabel(label: widget.label),
          const SizedBox(height: 8),

          // Selected Chips Flow
          if (_selectedList.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _selectedList.map((item) {
                return Chip(
                  label: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blue,
                    ),
                  ),
                  backgroundColor: AppColors.blueBright50,
                  deleteIconColor: AppColors.redAccent,
                  onDeleted: () => _toggleItem(item),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: AppColors.blueBright100),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],

          // Input Field
          Stack(
            children: [
              if (isMobile)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    setState(() {
                      _isDropdownOpen = !_isDropdownOpen;
                    });
                  },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle: TextStyle(
                        fontSize: 14,
                        fontFamily: 'DM Sans',
                        color: AppColors.gray500,
                      ),
                      filled: true,
                      fillColor: AppColors.gray50,
                      suffixIcon: Icon(
                        _isDropdownOpen
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: AppColors.gray500,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppColors.gray400,
                          width: 1.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: AppColors.gray400,
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: const SizedBox.shrink(),
                  ),
                )
              else
                TextField(
                  controller: _searchCtrl,
                  focusNode: _focusNode,
                  onTap: () {
                    setState(() {
                      _isDropdownOpen = true;
                    });
                  },
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontFamily: 'DM Sans',
                      color: AppColors.gray500,
                    ),
                    filled: true,
                    fillColor: AppColors.gray50,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isDropdownOpen
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: AppColors.gray500,
                      ),
                      onPressed: () {
                        setState(() {
                          _isDropdownOpen = !_isDropdownOpen;
                          if (_isDropdownOpen) {
                            _focusNode.requestFocus();
                          } else {
                            _focusNode.unfocus();
                          }
                        });
                      },
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.gray400,
                        width: 1.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.gray400,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.gold,
                        width: 2.0,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // Search Suggest Dropdown overlay container
          if (_isDropdownOpen && suggestions.isNotEmpty) ...[
            Container(
              margin: const EdgeInsets.only(top: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.blue.withValues(alpha: 0.18),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blue.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    color: AppColors.gray100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'SUGGESTIONS',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: AppColors.blue,
                          ),
                        ),
                        Text(
                          '${suggestions.length} items available',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gray500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 180),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: List.generate(suggestions.length, (index) {
                          final item = suggestions[index];
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _SuggestionItemRow(
                                key: ValueKey(item),
                                item: item,
                                onTap: () {
                                  _toggleItem(item);
                                  _searchCtrl.clear();
                                  setState(() {
                                    _isDropdownOpen = false;
                                  });
                                  _focusNode.unfocus();
                                },
                              ),
                              if (index < suggestions.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.gray100,
                                ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SuggestionItemRow extends StatefulWidget {
  final String item;
  final VoidCallback onTap;

  const _SuggestionItemRow({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  State<_SuggestionItemRow> createState() => _SuggestionItemRowState();
}

class _SuggestionItemRowState extends State<_SuggestionItemRow> {
  bool _isHovered = false;

  IconData _getIconForItem(String item) {
    final val = item.toLowerCase();
    if (val.contains('math')) return Icons.calculate_outlined;
    if (val.contains('physic')) return Icons.biotech_outlined;
    if (val.contains('chemis')) return Icons.science_outlined;
    if (val.contains('biolo')) return Icons.spa_outlined;
    if (val.contains('english')) return Icons.translate_outlined;
    if (val.contains('computer') || val.contains('code')) {
      return Icons.terminal_outlined;
    }
    if (val.contains('history')) return Icons.history_edu_outlined;
    if (val.contains('geograp')) return Icons.public_outlined;
    if (val.contains('jee') ||
        val.contains('neet') ||
        val.contains('olympiad')) {
      return Icons.workspace_premium_outlined;
    }
    if (val.contains('grade') ||
        val.contains('class') ||
        val.contains('undergrad') ||
        val.contains('postgrad')) {
      return Icons.school_outlined;
    }
    return Icons.label_important_outline_rounded;
  }

  Color _getColorForItem(String item) {
    final val = item.toLowerCase();
    if (val.contains('math')) return AppColors.orange;
    if (val.contains('physic')) return AppColors.indigo;
    if (val.contains('chemis')) return AppColors.teal;
    if (val.contains('biolo')) return AppColors.green;
    if (val.contains('english')) return AppColors.purple;
    if (val.contains('computer') || val.contains('code')) {
      return AppColors.blueBright;
    }
    if (val.contains('history')) return AppColors.brown;
    if (val.contains('geograp')) return AppColors.blueGrey;
    if (val.contains('jee') ||
        val.contains('neet') ||
        val.contains('olympiad')) {
      return AppColors.amber;
    }
    return AppColors.blue;
  }

  @override
  Widget build(BuildContext context) {
    final itemIcon = _getIconForItem(widget.item);
    final itemColor = _getColorForItem(widget.item);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: _isHovered
              ? AppColors.blue.withValues(alpha: 0.06)
              : AppColors.white,
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: itemColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(itemIcon, color: itemColor, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.item,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: _isHovered ? FontWeight.w700 : FontWeight.w500,
                    color: AppColors.navyInk,
                    fontFamily: 'DM Sans',
                  ),
                ),
              ),
              AnimatedOpacity(
                opacity: _isHovered ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 150),
                child: const Icon(
                  Icons.add_circle_outline_rounded,
                  color: AppColors.blue,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _controller.value > 0.5 ? 1.0 : 0.0,
          child: child,
        );
      },
      child: Container(
        width: 2,
        height: 22,
        decoration: BoxDecoration(
          color: AppColors.amber,
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}

//  SOCIAL SIGN-IN POPUP OVERLAY WIDGET
class _SocialSignInDialog extends StatefulWidget {
  final String providerName;
  final Widget logo;
  final List<Map<String, String>> accounts;
  final Color accentColor;

  const _SocialSignInDialog({
    required this.providerName,
    required this.logo,
    required this.accounts,
    required this.accentColor,
  });

  @override
  State<_SocialSignInDialog> createState() => _SocialSignInDialogState();
}

class _SocialSignInDialogState extends State<_SocialSignInDialog> {
  String? _loadingEmail;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: AppColors.white,
      elevation: 24,
      child: Container(
        width: 380,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(Icons.close, color: AppColors.gray500, size: 20),
                ),
              ),
            ),
            widget.logo,
            const SizedBox(height: 16),
            Text(
              'Sign in with ${widget.providerName}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.googleText,
                fontFamily: 'DM Sans',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'to continue to NexScholars',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.gray600,
                fontFamily: 'DM Sans',
              ),
            ),
            const SizedBox(height: 20),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.accounts.length + 1,
                separatorBuilder: (_, __) =>
                    Divider(color: AppColors.gray200, height: 1),
                itemBuilder: (context, index) {
                  if (index == widget.accounts.length) {
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.gray100,
                        child: Icon(
                          Icons.person_add_alt_1_outlined,
                          color: AppColors.gray700,
                        ),
                      ),
                      title: const Text(
                        'Use another account',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blueLink,
                          fontFamily: 'DM Sans',
                        ),
                      ),
                      onTap: () {
                        Navigator.pop(context, 'new_user@gmail.com');
                      },
                    );
                  }

                  final acc = widget.accounts[index];
                  final email = acc['email']!;
                  final name = acc['name']!;
                  final isThisLoading = _loadingEmail == email;

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    leading: isThisLoading
                        ? const SizedBox(
                            width: 40,
                            height: 40,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                              ),
                            ),
                          )
                        : CircleAvatar(
                            backgroundColor: widget.accentColor.withValues(
                              alpha: 0.1,
                            ),
                            child: Text(
                              name[0],
                              style: TextStyle(
                                color: widget.accentColor,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'DM Sans',
                              ),
                            ),
                          ),
                    title: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.googleBody,
                        fontFamily: 'DM Sans',
                      ),
                    ),
                    subtitle: Text(
                      email,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.gray500,
                        fontFamily: 'DM Sans',
                      ),
                    ),
                    trailing: isThisLoading
                        ? null
                        : Icon(
                            Icons.keyboard_arrow_right,
                            color: AppColors.gray400,
                          ),
                    onTap: _loadingEmail != null
                        ? null
                        : () async {
                            setState(() {
                              _loadingEmail = email;
                            });
                            await Future.delayed(
                              const Duration(milliseconds: 900),
                            );
                            if (mounted) {
                              Navigator.pop(context, email);
                            }
                          },
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'To continue, ${widget.providerName} will share your name, email address, language preference, and profile picture with NexScholars. Before using this app, you can review our Privacy Policy and Terms of Service.',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.gray400,
                height: 1.4,
                fontFamily: 'DM Sans',
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

//  SUB-WIDGET COMPONENT DEFINITIONS
class _SocialLabel extends StatelessWidget {
  final String label;

  const _SocialLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.gray600,
        fontFamily: 'DM Sans',
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const _SocialButton({required this.child, required this.onTap});

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          width: 80,
          height: 56,
          transform: Matrix4.translationValues(0, _isHovered ? -2.0 : 0.0, 0),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.surfaceSubtle : AppColors.white,
            border: Border.all(
              color: _isHovered ? AppColors.amber : AppColors.gray300,
              width: _isHovered ? 1.5 : 1.0,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppColors.amber.withValues(alpha: 0.15)
                    : AppColors.black.withValues(alpha: 0.04),
                blurRadius: _isHovered ? 16 : 6,
                offset: _isHovered ? const Offset(0, 6) : const Offset(0, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.gray300, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or register with details',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.gray400,
              fontWeight: FontWeight.w500,
              fontFamily: 'DM Sans',
            ),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.gray300, thickness: 1)),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.black87,
        letterSpacing: 0.4,
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final bool isPassword;
  final bool pwVisible;
  final bool readOnly;
  final TextInputType keyboardType;
  final Widget? suffix;
  final VoidCallback? onTogglePassword;
  final ValueChanged<String>? onChanged;

  const _InputField({
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.isPassword = false,
    this.pwVisible = false,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.suffix,
    this.onTogglePassword,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword && !pwVisible,
      readOnly: readOnly,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: TextStyle(
        fontSize: 14,
        fontFamily: 'DM Sans',
        color: readOnly ? AppColors.gray600 : AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14,
          fontFamily: 'DM Sans',
          color: AppColors.gray400,
        ),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: AppColors.gray400)
            : null,
        fillColor: readOnly ? AppColors.gray200 : AppColors.gray50,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.gray400, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.gray400, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.amber, width: 2.0),
        ),
        suffixIcon:
            suffix ??
            (isPassword
                ? IconButton(
                    icon: Icon(
                      pwVisible ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.gray500,
                    ),
                    onPressed: onTogglePassword,
                  )
                : null),
      ),
    );
  }
}

class _LoginLink extends StatefulWidget {
  final VoidCallback onTap;
  const _LoginLink({required this.onTap});

  @override
  State<_LoginLink> createState() => _LoginLinkState();
}

class _LoginLinkState extends State<_LoginLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const Text(
          "Already have an account? ",
          style: TextStyle(fontSize: 13, color: AppColors.gray700),
        ),
        MouseRegion(
          onEnter: (_) {
            setState(() => _isHovered = true);
          },
          onExit: (_) {
            setState(() => _isHovered = false);
          },
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: widget.onTap,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              style: TextStyle(
                fontSize: 13,
                color: _isHovered ? AppColors.amberDark : AppColors.amber,
                fontWeight: FontWeight.w700,
                decoration: _isHovered
                    ? TextDecoration.underline
                    : TextDecoration.none,
              ),
              child: const Text('Login'),
            ),
          ),
        ),
      ],
    );
  }
}
