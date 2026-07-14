import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nexfaculty_contract/enums.dart';

import '../../../controllers/question_workflow_controller.dart';
import '../../../models/question_summary.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';

class _C {
  static const bg = AppColors.bg;
  static const white = AppColors.white;
  static const bodyText = AppColors.bodyText;
  static const subtle = AppColors.gray500;
  static const border = AppColors.border;
  static const shadow = AppColors.shadow;
  static const gold = AppColors.gold;
  static const blue = AppColors.blueBright;
  static const green = AppColors.green;
  static const purple = AppColors.purple;
  static const double rMd = 12;
  static const double rLg = 16;
  static const double rXl = 20;
}

class ReviewListView extends ConsumerWidget {
  const ReviewListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questionsAsync = ref.watch(questionWorkflowControllerProvider);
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
          AppStrings.reviewWorkflow,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: _C.bodyText,
            fontSize: isMobile ? 24 : 18.sp,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.h),
          child: Container(height: 1.h, color: _C.border),
        ),
      ),
      body: questionsAsync.when(
        data: (questions) {
          final pendingReview = questions
              .where((q) => q.status == QuestionStatus.pending)
              .toList();

          if (pendingReview.isEmpty) {
            return _EmptyReviewState(isMobile: isMobile);
          }

          return ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16.w : 40.w,
              vertical: isMobile ? 16.h : 20.h,
            ),
            itemCount: pendingReview.length,
            itemBuilder: (context, index) =>
                _ReviewCard(question: pendingReview[index], isMobile: isMobile),
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator(color: _C.gold)),
        error: (err, _) => Center(
          child: Padding(
            padding: EdgeInsets.all(24.r),
            child: Text(
              '${AppStrings.loadingReviewQuestionsError}$err',
              style: const TextStyle(color: AppColors.red),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatefulWidget {
  const _ReviewCard({required this.question, required this.isMobile});

  final QuestionSummary question;
  final bool isMobile;

  @override
  State<_ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends State<_ReviewCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
    final isMobile = widget.isMobile;
    final dateStr = _formatDate(q.submissionDate);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovered ? 1.008 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: EdgeInsets.only(bottom: 12.h),
          decoration: BoxDecoration(
            color: _C.white,
            borderRadius: BorderRadius.circular(isMobile ? 22.r : _C.rXl.r),
            border: Border.all(
              color: _hovered ? _C.gold.withValues(alpha: 0.35) : _C.border,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovered ? _C.gold.withValues(alpha: 0.08) : _C.shadow,
                blurRadius: _hovered ? 16.r : 6.r,
                offset: Offset(0, 3.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isMobile ? 22.r : _C.rXl.r),
            child: CustomPaint(
              painter: _CardCurvePainter(statusColor: _C.gold),
              child: InkWell(
                onTap: () => context.push(AppStrings.routeReviewDetail, extra: q),
                borderRadius: BorderRadius.circular(isMobile ? 22.r : _C.rXl.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 18.w : 20.w,
                    vertical: isMobile ? 18.h : 18.h,
                  ),
                  child: isMobile
                      ? _MobileReviewCardBody(
                          question: q,
                          hovered: _hovered,
                          dateStr: dateStr,
                        )
                      : _DesktopReviewCardBody(
                          question: q,
                          hovered: _hovered,
                          dateStr: dateStr,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class _DesktopReviewCardBody extends StatelessWidget {
  const _DesktopReviewCardBody({
    required this.question,
    required this.hovered,
    required this.dateStr,
  });

  final QuestionSummary question;
  final bool hovered;
  final String dateStr;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44.r,
          height: 44.r,
          decoration: BoxDecoration(
            color: _C.gold.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.rate_review_rounded, color: _C.gold, size: 22.sp),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6.w,
                runSpacing: 4.h,
                children: [
                  _Badge(question.subject, _C.blue),
                  _Badge(question.standard, _C.gold),
                  if (question.exam.isNotEmpty)
                    _Badge(question.exam, _C.purple),
                ],
              ),
              SizedBox(height: 6.h),
              Text(
                question.fullQuestionText,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: _C.bodyText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const _ReviewPill(),
            SizedBox(height: 6.h),
            Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 11.sp,
                  color: _C.subtle,
                ),
                SizedBox(width: 4.w),
                Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: _C.subtle,
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(width: 8.w),
        Icon(
          Icons.chevron_right_rounded,
          color: hovered ? _C.gold : _C.subtle,
          size: 20.sp,
        ),
      ],
    );
  }
}

class _MobileReviewCardBody extends StatelessWidget {
  const _MobileReviewCardBody({
    required this.question,
    required this.hovered,
    required this.dateStr,
  });

  final QuestionSummary question;
  final bool hovered;
  final String dateStr;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 30.r,
              height: 30.r,
              decoration: BoxDecoration(
                color: _C.gold.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.rate_review_rounded,
                color: _C.gold,
                size: 16.sp,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Wrap(
                spacing: 10.w,
                runSpacing: 4.h,
                children: [
                  _Badge(question.subject, _C.blue),
                  _Badge(question.standard, _C.gold),
                  if (question.exam.isNotEmpty)
                    _Badge(question.exam, _C.purple),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            const _ReviewPill(),
          ],
        ),
        SizedBox(height: 12.h),
        Text(
          question.fullQuestionText,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: _C.bodyText,
            height: 1.28,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 14.h),
        Row(
          children: [
            Icon(Icons.calendar_today_rounded, size: 13.sp, color: _C.subtle),
            SizedBox(width: 5.w),
            Text(
              dateStr,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: _C.subtle,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.chevron_right_rounded,
              color: hovered ? _C.gold : _C.subtle,
              size: 20.sp,
            ),
          ],
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(_C.rMd.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w700,
          color: color,
          height: 1.1,
        ),
      ),
    );
  }
}

class _ReviewPill extends StatelessWidget {
  const _ReviewPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: _C.gold.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: _C.gold.withValues(alpha: 0.22), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: const BoxDecoration(
              color: _C.gold,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 5.w),
          Text(
            AppStrings.statusReview,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: _C.gold,
            ),
          ),
        ],
      ),
    );
  }
}

class _CardCurvePainter extends CustomPainter {
  const _CardCurvePainter({required this.statusColor});

  final Color statusColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          statusColor.withValues(alpha: 0.06),
          statusColor.withValues(alpha: 0.16),
        ],
      ).createShader(Rect.fromLTWH(size.width - 260, 0, 260, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final w = size.width;
    final h = size.height;

    path.moveTo(w - 100, 0);
    path.cubicTo(w - 220, 0, w - 180, h, w - 300, h);
    path.lineTo(w, h);
    path.lineTo(w, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CardCurvePainter oldDelegate) {
    return oldDelegate.statusColor != statusColor;
  }
}

class _EmptyReviewState extends StatelessWidget {
  const _EmptyReviewState({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16.w : 40.w,
          vertical: isMobile ? 24.h : 40.h,
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: isMobile ? 36.h : 52.h,
            horizontal: isMobile ? 20.w : 24.w,
          ),
          decoration: BoxDecoration(
            color: _C.white,
            borderRadius: BorderRadius.circular(_C.rLg.r),
            border: Border.all(color: _C.border, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: _C.shadow,
                blurRadius: 10.r,
                offset: Offset(0, 3.h),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: _C.green.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _C.green.withValues(alpha: 0.20),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.assignment_turned_in_rounded,
                  size: 44.sp,
                  color: _C.green,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                AppStrings.emptyReviewTitle,
                style: TextStyle(
                  fontSize: isMobile ? 17.sp : 18.sp,
                  fontWeight: FontWeight.w800,
                  color: _C.bodyText,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                AppStrings.emptyReviewSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 12.sp : 13.sp,
                  color: _C.subtle,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
