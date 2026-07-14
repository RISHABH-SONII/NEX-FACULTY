import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../controllers/question_workflow_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';
import '../../question_preview/widgets/preview_details.dart';
import '../../question_preview/widgets/source_image_list.dart';

class _C {
  static const bg = AppColors.bg;
  static const white = AppColors.white;
  static const bodyText = AppColors.bodyText;
  static const subtle = AppColors.gray500;
  static const border = AppColors.border;
  static const gold = AppColors.gold;
  static const green = AppColors.green;
  static const red = AppColors.red;
  static const double rMd = 12;
}

class ReviewQuestionView extends ConsumerWidget {
  const ReviewQuestionView({super.key, required this.question});
  final dynamic question;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = AppScreen.width < 700;

    return Scaffold(
      backgroundColor: _C.bg,
      appBar: AppBar(
        backgroundColor: _C.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: Center(
            child: InkWell(
              onTap: () => context.pop(),
              borderRadius: BorderRadius.circular(_C.rMd.r),
              child: Container(
                width: 42.r,
                height: 42.r,
                decoration: BoxDecoration(
                  color: _C.bg,
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  border: Border.all(color: _C.border),
                ),
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: _C.bodyText,
                  size: 22.sp,
                ),
              ),
            ),
          ),
        ),
        leadingWidth: 64.w,
        title: Text(
          AppStrings.reviewWorkspaceTitle,
          style: TextStyle(
            color: _C.bodyText,
            fontWeight: FontWeight.w800,
            fontSize: isMobile ? 24 : 18.sp,
          ),
        ),
        actions: [
          if (!isMobile) _buildActionButtons(context, ref),
          const SizedBox(width: 24),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.h),
          child: Container(height: 1.h, color: _C.border),
        ),
      ),
      body: Column(
        children: [
          if (isMobile)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: const BoxDecoration(
                color: _C.white,
                border: Border(bottom: BorderSide(color: _C.border)),
              ),
              child: _buildActionButtons(context, ref),
            ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(isMobile ? 20.r : 40.r),
                    child: PreviewDetails(question: question),
                  ),
                ),
                if (!isMobile)
                  Expanded(flex: 4, child: SourceImageList(question: question)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: () => _showRejectionDialog(context, ref),
          icon: const Icon(Icons.close_rounded),
          label: const Text(AppStrings.btnReject),
          style: OutlinedButton.styleFrom(
            foregroundColor: _C.red,
            side: const BorderSide(color: _C.red),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_C.rMd.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          ),
        ),
        SizedBox(width: 12.w),
        ElevatedButton.icon(
          onPressed: () {
            ref
                .read(questionWorkflowControllerProvider.notifier)
                .approveQuestion(question.id);
            context.pop();
          },
          icon: const Icon(Icons.check),
          label: const Text(AppStrings.btnApprove),
          style: ElevatedButton.styleFrom(
            backgroundColor: _C.green,
            foregroundColor: _C.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_C.rMd.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          ),
        ),
      ],
    );
  }

  void _showRejectionDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _C.white,
        surfaceTintColor: AppColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: const Text(
          AppStrings.rejectSubmissionTitle,
          style: TextStyle(color: _C.bodyText, fontWeight: FontWeight.w800),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              AppStrings.rejectReasonInstruction,
              style: TextStyle(color: _C.subtle),
            ),
            SizedBox(height: 16.h),
            TextField(
              controller: controller,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: AppStrings.rejectReasonHint,
                filled: true,
                fillColor: _C.bg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  borderSide: const BorderSide(color: _C.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  borderSide: const BorderSide(color: _C.gold, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: _C.subtle),
            child: const Text(AppStrings.btnCancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref
                    .read(questionWorkflowControllerProvider.notifier)
                    .rejectQuestion(question.id, controller.text);
                Navigator.pop(context);
                context.pop();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _C.red,
              foregroundColor: _C.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_C.rMd.r),
              ),
            ),
            child: const Text(AppStrings.btnConfirmRejection),
          ),
        ],
      ),
    );
  }
}
