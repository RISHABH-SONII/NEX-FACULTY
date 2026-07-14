import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../services/auth_service.dart';
import '../../../services/faculty_api_service.dart';
import '../../../services/token_storage_service.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';

class OAuthCallbackView extends ConsumerStatefulWidget {
  const OAuthCallbackView({super.key, required this.uri});

  final Uri uri;

  @override
  ConsumerState<OAuthCallbackView> createState() => _OAuthCallbackViewState();
}

class _OAuthCallbackViewState extends ConsumerState<OAuthCallbackView> {
  @override
  void initState() {
    super.initState();
    _completeOAuth();
  }

  Future<void> _completeOAuth() async {
    final values = Uri.splitQueryString(widget.uri.fragment);
    final accessToken = values['access_token'];
    final refreshToken = values['refresh_token'];
    final tokenType = values['token_type'] ?? 'Bearer';
    final expiresIn = int.tryParse(values['expires_in'] ?? '');

    if (accessToken == null || refreshToken == null || expiresIn == null) {
      if (mounted) context.go(AppStrings.routeLogin);
      return;
    }

    await ref
        .read(authServiceProvider.notifier)
        .setTokens(
          AuthTokens(
            accessToken: accessToken,
            refreshToken: refreshToken,
            tokenType: tokenType,
            expiresAt: DateTime.now().add(Duration(seconds: expiresIn)),
          ),
        );

    if (!mounted) return;
    try {
      final profile = await FacultyApiService().getMyProfile();
      if (!mounted) return;
      if (profile.onboardingCompleted) {
        context.go(AppStrings.routeDashboard);
      } else {
        context.go(
          AppStrings.routeSignup,
          extra: {'step': profile.onboardingStep},
        );
      }
    } on FacultyApiException catch (error) {
      if (!mounted) return;
      if (error.isNotFound) {
        context.go(AppStrings.routeSignup, extra: {'step': 0});
      } else {
        context.go(AppStrings.routeLogin);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.navy,
      body: Center(child: CircularProgressIndicator(color: AppColors.amber)),
    );
  }
}
