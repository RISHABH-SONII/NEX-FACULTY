import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../controller/tagging_controller.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';
import '../widgets/thumbnail_sidebar.dart';
import '../widgets/tagging_canvas.dart';
import '../widgets/metadata_sidebar.dart';

class TaggingView extends ConsumerWidget {
  const TaggingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(submissionDraftControllerProvider);
    // ignore: unused_local_variable
    final state = ref.watch(taggingControllerProvider);

    // Desktop-only restriction check
    final isDesktop = AppScreen.width > 900;
    if (!isDesktop) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.desktop_windows_rounded, size: 64, color: AppColors.blueBright),
              const SizedBox(height: 24),
              const Text(
                AppStrings.desktopAccessRequired,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.navy),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  AppStrings.desktopAccessRequiredDesc,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.gray500),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => context.go(AppStrings.routeHome),
                child: const Text(AppStrings.btnReturnToDashboard),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.gray200,
      appBar: AppBar(
        title: const Text(AppStrings.taggingWorkspaceTitle, style: TextStyle(color: AppColors.navy, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.white,
        elevation: 1,
        actions: [
          _StatusBadge(isReady: draft.hasRequiredTags),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: draft.hasRequiredTags 
                ? () => context.push(AppStrings.routeSubmitFinalPreview) 
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blueBright,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            ),
            child: const Text(AppStrings.btnReviewAndSubmit),
          ),
          const SizedBox(width: 24),
        ],
      ),
      body: Row(
        children: [
          // Left Sidebar: Thumbnails
          const ThumbnailSidebar(),
          
          // Center: Tagging Canvas
          const Expanded(
            child: TaggingCanvas(),
          ),
          
          // Right Sidebar: Metadata & Tag List
          const MetadataSidebar(),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isReady});
  final bool isReady;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isReady ? AppColors.green.withValues(alpha: 0.1) : AppColors.orange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: isReady ? AppColors.green : AppColors.orange),
      ),
      child: Row(
        children: [
          Icon(
            isReady ? Icons.check_circle : Icons.info_outline,
            size: 16.r,
            color: isReady ? AppColors.green : AppColors.orange,
          ),
          SizedBox(width: 8.w),
          Text(
            isReady ? AppStrings.statusReadyToSubmit : AppStrings.statusTaggingIncomplete,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
              color: isReady ? AppColors.green : AppColors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

