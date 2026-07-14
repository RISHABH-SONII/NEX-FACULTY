import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nexfaculty/nexfaculty/screens/auth/view/widget/feature_items.dart';
import 'package:nexfaculty/nexfaculty/screens/auth/view/widget/signup_form_widget.dart';
import 'package:nexfaculty/nexfaculty/screens/auth/view/widget/stats_items.dart';
import 'package:nexfaculty/nexfaculty/services/faculty_api_service.dart';
import 'package:nexfaculty/nexfaculty/services/auth_service.dart';
import 'package:nexfaculty/nexfaculty/theme/app_colors.dart';
import 'package:nexfaculty/nexfaculty/theme/app_screen.dart';
import 'package:nexfaculty/nexfaculty/theme/app_strings.dart';
import 'package:nexfaculty/nexfaculty/widgets/app_logo_common.dart';
import 'package:nexfaculty/nexfaculty/widgets/background_Image_Wrapper.dart';

import '../controller/login/login_controller.dart';
import '../controller/sign_up/signup_controller.dart';
import 'widget/login_form_widget.dart';

//  Which form is currently active
enum _AuthFormType { login, signup }

//  ROOT — AuthView (replaces LoginScreen + SignupScreen)
class AuthView extends ConsumerStatefulWidget {
  /// When non-null the signup form is shown immediately at this step.
  final int? initialSignupStep;

  const AuthView({super.key, this.initialSignupStep});

  @override
  ConsumerState<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends ConsumerState<AuthView> {
  late _AuthFormType _currentForm;

  @override
  void initState() {
    super.initState();
    _currentForm = widget.initialSignupStep != null
        ? _AuthFormType.signup
        : _AuthFormType.login;
    if (widget.initialSignupStep != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _loadSignupResumeState(),
      );
    }
  }

  void _switchToSignup() => setState(() => _currentForm = _AuthFormType.signup);

  void _switchToLogin() => setState(() => _currentForm = _AuthFormType.login);

  Future<void> _loadSignupResumeState() async {
    try {
      final profile = await FacultyApiService().getMyProfile();
      if (!mounted) return;
      ref.read(signupControllerProvider.notifier).loadFacultyProfile(profile);
    } on FacultyApiException catch (error) {
      if (!mounted || !error.isNotFound) return;
      final email = ref.read(authServiceProvider).currentUser?.email;
      if (email != null) {
        ref
            .read(signupControllerProvider.notifier)
            .startBackendOnboarding(email);
      }
    }
  }

  // Called after a successful login or social-auth
  Future<bool> _handlePostAuth(String email) async {
    try {
      final profile = await FacultyApiService().getMyProfile();
      if (!mounted) return false;
      if (profile.onboardingCompleted) {
        context.go(AppStrings.routeDashboard);
        return false;
      }
      ref.read(signupControllerProvider.notifier).loadFacultyProfile(profile);
      setState(() => _currentForm = _AuthFormType.signup);
      return true;
    } on FacultyApiException catch (error) {
      if (!mounted) return false;
      if (!error.isNotFound) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.message),
            backgroundColor: AppColors.redAccent,
          ),
        );
        return false;
      }
      ref.read(signupControllerProvider.notifier).startBackendOnboarding(email);
      setState(() => _currentForm = _AuthFormType.signup);
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for login errors
    ref.listen(loginControllerProvider.select((s) => s.errorMessage), (
      prev,
      next,
    ) {
      if (next != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next), backgroundColor: AppColors.redAccent),
        );
      }
    });

    // Listen for signup errors / success messages
    ref.listen(signupControllerProvider.select((s) => s.errorMessage), (
      prev,
      next,
    ) {
      if (next != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next), backgroundColor: AppColors.redAccent),
        );
      }
    });
    ref.listen(signupControllerProvider.select((s) => s.successMessage), (
      prev,
      next,
    ) {
      if (next != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next), backgroundColor: AppColors.green),
        );
      }
    });

    return PopScope(
      // When the OS/hardware back button is pressed:
      // â€¢ If showing signup â†’ go back to login instead of exiting
      // â€¢ If showing login â†’ allow normal pop (exit auth)
      canPop: _currentForm == _AuthFormType.login,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _currentForm == _AuthFormType.signup) {
          _switchToLogin();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.authBackground,
        resizeToAvoidBottomInset: true,
        body: _AuthResponsiveLayout(
          currentForm: _currentForm,
          initialSignupStep: widget.initialSignupStep,
          onSwitchToSignup: _switchToSignup,
          onSwitchToLogin: _switchToLogin,
          onPostAuth: _handlePostAuth,
        ),
      ),
    );
  }
}

//  Responsive layout — shared shell for both forms
class _AuthResponsiveLayout extends StatefulWidget {
  final _AuthFormType currentForm;
  final int? initialSignupStep;
  final VoidCallback onSwitchToSignup;
  final VoidCallback onSwitchToLogin;
  final Future<bool> Function(String email) onPostAuth;

  const _AuthResponsiveLayout({
    required this.currentForm,
    required this.initialSignupStep,
    required this.onSwitchToSignup,
    required this.onSwitchToLogin,
    required this.onPostAuth,
  });

  @override
  State<_AuthResponsiveLayout> createState() => _AuthResponsiveLayoutState();
}

class _AuthResponsiveLayoutState extends State<_AuthResponsiveLayout> {
  void _openMobileDrawer(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: AppStrings.authBarrierLabel,
      barrierColor: AppColors.black54,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (ctx, animation, secondaryAnimation, child) {
        final slide = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            );

        return Align(
          alignment: Alignment.centerRight,
          child: SlideTransition(
            position: slide,
            child: Material(
              color: AppColors.transparent,
              child: StatefulBuilder(
                builder: (context, setModalState) {
                  return _MobileDrawerBody(
                    currentForm: widget.currentForm,
                    initialSignupStep: widget.initialSignupStep,
                    onSwitchToSignup: widget.onSwitchToSignup,
                    onSwitchToLogin: widget.onSwitchToLogin,
                    onPostAuth: (email) async {
                      final shouldOpenSignup = await widget.onPostAuth(email);

                      if (!context.mounted) return shouldOpenSignup;

                      if (shouldOpenSignup) {
                        widget.onSwitchToSignup();

                        Navigator.of(ctx).pop();

                        await Future.delayed(const Duration(milliseconds: 250));

                        if (mounted) {
                          _openMobileDrawer(this.context);
                        }
                      }

                      return shouldOpenSignup;
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1024;

        if (isDesktop) {
          return Row(
            children: [
              // LEFT animated hero content
              Expanded(
                flex: 65,
                child: ResponsiveBackgroundWrapper(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.05),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      ),
                      child: widget.currentForm == _AuthFormType.login
                          ? const _LoginHeroContent(key: ValueKey('loginHero'))
                          : const _SignupHeroContent(
                              key: ValueKey('signupHero'),
                            ),
                    ),
                  ),
                ),
              ),

              // RIGHT â€” animated form card
              Expanded(
                flex: 35,
                child: Container(
                  color: AppColors.white,
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 32,
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 350),
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.05, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: widget.currentForm == _AuthFormType.login
                            ? NexScholarsLoginFormWidget(
                                key: const ValueKey('loginForm'),
                                onLogin: (email, password) =>
                                    widget.onPostAuth(email),
                                onGoogleLogin: (email) =>
                                    widget.onPostAuth(email),
                                onRegister: widget.onSwitchToSignup,
                              )
                            : NexScholarsSignupFormWidget(
                                key: const ValueKey('signupForm'),
                                isDesktop: true,
                                initialStep: widget.initialSignupStep,
                                onLogin: widget.onSwitchToLogin,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        } else {
          // Mobile / tablet â€” hero page with hamburger menu
          return ResponsiveBackgroundWrapper(
            showLogo: false,
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// TOP LOGO + MENU
                  Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const AppLogo(),
                        IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () => _openMobileDrawer(context),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: child,
                        ),
                      ),
                      child: widget.currentForm == _AuthFormType.login
                          ? const _LoginHeroContent(
                              key: ValueKey('loginHeroMob'),
                            )
                          : const _SignupHeroContent(
                              key: ValueKey('signupHeroMob'),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

//  Mobile drawer body — stateful to track form type locally
class _MobileDrawerBody extends StatefulWidget {
  final _AuthFormType currentForm;
  final int? initialSignupStep;
  final VoidCallback onSwitchToSignup;
  final VoidCallback onSwitchToLogin;
  final Future<bool> Function(String email) onPostAuth;

  const _MobileDrawerBody({
    required this.currentForm,
    required this.initialSignupStep,
    required this.onSwitchToSignup,
    required this.onSwitchToLogin,
    required this.onPostAuth,
  });

  @override
  State<_MobileDrawerBody> createState() => _MobileDrawerBodyState();
}

class _MobileDrawerBodyState extends State<_MobileDrawerBody> {
  // late _AuthFormType _form;

  // @override
  // void initState() {
  //   super.initState();
  //   _form = widget.currentForm;
  // }

  void _goToSignup() {
    // setState(() => _form = _AuthFormType.signup);
    widget.onSwitchToSignup();
  }

  void _goToLogin() {
    // setState(() => _form = _AuthFormType.login);
    widget.onSwitchToLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppScreen.width,
      height: double.infinity,
      color: AppColors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                IconButton(
                  onPressed: () {
                    if (widget.currentForm == _AuthFormType.signup) {
                      _goToLogin();
                    } else {
                      context.pop();
                    }
                  },
                  icon: const Icon(Icons.arrow_back),
                ),

                // Animated form switch
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.06, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: widget.currentForm == _AuthFormType.login
                      ? NexScholarsLoginFormWidget(
                          key: const ValueKey('loginFormMob'),
                          onLogin: (email, password) =>
                              widget.onPostAuth(email),
                          onGoogleLogin: (email) => widget.onPostAuth(email),
                          onRegister: _goToSignup,
                        )
                      : NexScholarsSignupFormWidget(
                          key: const ValueKey('signupFormMob'),
                          isDesktop: false,
                          initialStep: widget.initialSignupStep,
                          onLogin: _goToLogin,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//  HERO CONTENT — Login variant
class _LoginHeroContent extends StatelessWidget {
  const _LoginHeroContent({super.key});

  static const double _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;
    final isTablet = screenWidth >= 768 && screenWidth < _desktopBreakpoint;
    final titleSize = isDesktop ? 42.0 : (isTablet ? 42.0 : 32.0);
    final descSize = isDesktop ? 16.0 : 12.0;

    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: isDesktop ? AppScreen.height - 140.h : 0,
        ),
        child: Column(
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: isDesktop ? 48.h : 32.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      height: 1.15,
                    ),
                    children: const [
                      TextSpan(text: AppStrings.empoweringTheNext),
                      TextSpan(
                        text: AppStrings.generation,
                        style: TextStyle(color: AppColors.gold),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isDesktop ? 20 : 14.h),
                Container(
                  width: isDesktop ? 60.w : 240.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                SizedBox(height: isDesktop ? 28 : 18.h),
                SizedBox(
                  width: isDesktop ? screenWidth * 0.18 : screenWidth * 0.58,
                  child: Text(
                    AppStrings.loginHeroSubtitle,
                    style: TextStyle(
                      fontSize: descSize,
                      color: AppColors.textSecondary,
                      height: 1.8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isDesktop ? 40.h : 240.h),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.menu_book_rounded,
                        title: AppStrings.featureQualityEducation,
                        description: AppStrings.featureQualityEducationDesc,
                        iconBgColor: AppColors.goldSoft,
                        iconColor: AppColors.gold,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.groups_rounded,
                        title: AppStrings.featureExpertMentors,
                        description: AppStrings.featureExpertMentorsDesc,
                        iconBgColor: AppColors.softBlue,
                        iconColor: AppColors.blueAccent,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.verified_user_outlined,
                        title: AppStrings.featureTrustedPlatform,
                        description: AppStrings.featureTrustedPlatformDesc,
                        iconBgColor: AppColors.greenSoft,
                        iconColor: AppColors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isDesktop ? 20.h : 12.h),
                const _StatsBar(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//  HERO CONTENT — Signup variant
class _SignupHeroContent extends StatelessWidget {
  const _SignupHeroContent({super.key});

  static const double _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;
    final isTablet = screenWidth >= 768 && screenWidth < _desktopBreakpoint;
    final titleSize = isDesktop ? 42.0 : (isTablet ? 42.0 : 36.0);
    final descSize = isDesktop ? 16.0 : 14.0;

    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: isDesktop ? AppScreen.height - 120.h : 0,
        ),
        child: Column(
          mainAxisAlignment: isDesktop
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: isDesktop ? 48.h : 32.h),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      height: 1.15,
                    ),
                    children: const [
                      TextSpan(text: AppStrings.joinThe),
                      TextSpan(
                        text: AppStrings.nexScholars,
                        style: TextStyle(color: AppColors.gold),
                      ),
                      TextSpan(text: AppStrings.faculty),
                    ],
                  ),
                ),
                SizedBox(height: isDesktop ? 20 : 14.h),
                Container(
                  width: isDesktop ? 60.w : 240.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                SizedBox(height: isDesktop ? 28 : 18.h),
                SizedBox(
                  width: isDesktop ? screenWidth * 0.18 : screenWidth * 0.58,
                  child: Text(
                    AppStrings.signupHeroSubtitle,
                    style: TextStyle(
                      fontSize: descSize,
                      color: AppColors.textSecondary,
                      height: 1.8,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isDesktop ? 40.h : 360.h),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.groups_rounded,
                        title: AppStrings.featureGlobalReach,
                        description: AppStrings.featureGlobalReachDesc,
                        iconBgColor: AppColors.goldSoft,
                        iconColor: AppColors.gold,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.account_balance_wallet_rounded,
                        title: AppStrings.featureFlexibleEarnings,
                        description: AppStrings.featureFlexibleEarningsDesc,
                        iconBgColor: AppColors.softBlue,
                        iconColor: AppColors.blueAccent,
                      ),
                    ),
                    SizedBox(width: 28.w),
                    Expanded(
                      child: FeatureItem(
                        icon: Icons.military_tech_rounded,
                        title: AppStrings.featurePremiumPlatform,
                        description: AppStrings.featurePremiumPlatformDesc,
                        iconBgColor: AppColors.greenSoft,
                        iconColor: AppColors.green,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isDesktop ? 20.h : 28.h),
                const _StatsBar(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//  Shared stats bar (same data for both forms)
class _StatsBar extends StatelessWidget {
  const _StatsBar();

  static const double _desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final screenWidth = AppScreen.width;
    final isDesktop = screenWidth >= _desktopBreakpoint;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 16.h : 18.h,
        horizontal: isDesktop ? 16.w : 40.w,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(isDesktop ? 16.r : 32.r),
        border: Border.all(color: AppColors.panelBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: StatsItem(
              icon: Icons.groups_rounded,
              value: AppStrings.statsLearnersCount,
              label: isDesktop
                  ? AppStrings.statsActiveLearners
                  : AppStrings.statsLearners,
              iconBgColor: AppColors.purpleSoft,
              iconColor: AppColors.accentPurple,
              showDivider: true,
            ),
          ),
          Expanded(
            child: StatsItem(
              icon: Icons.person_outline_rounded,
              value: AppStrings.statsMentorsCount,
              label: isDesktop
                  ? AppStrings.statsExpertMentors
                  : AppStrings.statsMentors,
              iconBgColor: AppColors.goldSoft,
              iconColor: AppColors.gold,
              showDivider: true,
            ),
          ),
          Expanded(
            child: StatsItem(
              icon: Icons.trending_up_rounded,
              value: AppStrings.statsSatisfactionRate,
              label: isDesktop
                  ? AppStrings.statsSatisfactionLabel
                  : AppStrings.statsRateLabel,
              iconBgColor: AppColors.softGreenAlt,
              iconColor: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
