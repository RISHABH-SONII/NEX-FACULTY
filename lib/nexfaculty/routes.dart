import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nexfaculty_contract/enums.dart';

import 'screens/auth/view/auth_view.dart';
import 'screens/auth/view/oauth_callback_view.dart';
import 'screens/home/view/home_view.dart';
import 'screens/category_selection/view/category_selection_view.dart';
import 'screens/plan_selection/view/plan_selection_view.dart';
import 'screens/upload_source/view/upload_source_view.dart';
import 'screens/uploaded_preview/view/uploaded_preview_view.dart';
import 'screens/tagging/view/tagging_view.dart';
import 'screens/final_preview/view/final_preview_view.dart';
import 'screens/review_list/view/review_list_view.dart';
import 'screens/review_question/view/review_question_view.dart';
import 'screens/question_list/view/question_list_view.dart';
import 'screens/question_preview/view/question_preview_view.dart';
import 'models/question_summary.dart';
import 'services/auth_service.dart';
import 'services/faculty_api_service.dart';
import 'theme/app_colors.dart';
import 'theme/app_strings.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authService = ref.watch(authServiceProvider);

  return GoRouter(
    initialLocation: AppStrings.routeRoot,
    redirect: (context, state) {
      final role = authService.currentRole;
      final location = state.matchedLocation;

      // Rule: Professor only for submission
      if (location.startsWith('/submit') && role != UserRole.professor) {
        return AppStrings.routeDashboard;
      }

      // Rule: Reviewer/Validator only for review
      if (location.startsWith('/review') && role == UserRole.professor) {
        return AppStrings.routeDashboard;
      }

      // Rule: Login/Signup redirect if already authenticated (simulation)
      // For now, we skip this to allow easy testing of auth screens.

      return null;
    },
    routes: [
      GoRoute(
        path: AppStrings.routeRoot,
        builder: (context, state) => const SessionWrapper(),
      ),
      GoRoute(
        path: AppStrings.routeLogin,
        builder: (context, state) => const AuthView(),
      ),
      GoRoute(
        path: AppStrings.routeAuthCallback,
        builder: (context, state) => OAuthCallbackView(uri: state.uri),
      ),
      GoRoute(
        path: AppStrings.routeSignup,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final step = extra?['step'] as int?;
          return AuthView(initialSignupStep: step);
        },
      ),
      GoRoute(
        path: AppStrings.routeHome,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: AppStrings.routeDashboard,
        builder: (context, state) => const HomeView(),
      ),

      // Submission Flow
      GoRoute(
        path: AppStrings.routeSubmitCategory,
        builder: (context, state) => const CategorySelectionView(),
      ),
      GoRoute(
        path: AppStrings.routeSubmitPlan,
        builder: (context, state) => const PlanSelectionScreen(),
      ),
      GoRoute(
        path: AppStrings.routeSubmitUpload,
        builder: (context, state) => const UploadSourceScreen(),
      ),
      GoRoute(
        path: AppStrings.routeSubmitPreview,
        builder: (context, state) => const UploadedPreviewScreen(),
      ),
      GoRoute(
        path: AppStrings.routeSubmitTagging,
        builder: (context, state) => const TaggingView(),
      ),
      GoRoute(
        path: AppStrings.routeSubmitFinalPreview,
        builder: (context, state) => const FinalPreviewScreen(),
      ),

      // Review Workflow
      GoRoute(
        path: AppStrings.routeReview,
        builder: (context, state) => const ReviewListView(),
      ),
      GoRoute(
        path: AppStrings.routeReviewDetail,
        builder: (context, state) {
          final extra = state.extra;
          final question = extra is QuestionSummary
              ? extra
              : QuestionSummary.fromJson(
                  Map<String, dynamic>.from(extra as Map),
                );
          return ReviewQuestionView(question: question);
        },
      ),

      // Tracking Workflow
      GoRoute(
        path: AppStrings.routeQuestions,
        builder: (context, state) {
          final statusName = state.uri.queryParameters['status'];
          final status = QuestionStatus.values.firstWhere(
            (e) => e.name == statusName,
            orElse: () => QuestionStatus.pending,
          );
          return QuestionListView(status: status);
        },
      ),
      GoRoute(
        path: AppStrings.routeQuestionsPreview,
        builder: (context, state) {
          final extra = state.extra;
          final question = extra is QuestionSummary
              ? extra
              : QuestionSummary.fromJson(
                  Map<String, dynamic>.from(extra as Map),
                );
          return QuestionPreviewView(question: question);
        },
      ),
    ],
  );
});

class SessionWrapper extends StatefulWidget {
  const SessionWrapper({super.key});

  @override
  State<SessionWrapper> createState() => _SessionWrapperState();
}

class _SessionWrapperState extends State<SessionWrapper> {
  late final ProviderContainer _container;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
    _checkSession();
  }

  Future<void> _checkSession() async {
    final restored = await _container
        .read(authServiceProvider.notifier)
        .restoreSession();
    if (!mounted) return;

    if (!restored) {
      context.go(AppStrings.routeLogin);
      return;
    }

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
        await _container.read(authServiceProvider.notifier).logout();
        if (mounted) context.go(AppStrings.routeLogin);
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
