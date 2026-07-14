import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nexfaculty_contract/enums.dart';

import '../../../controllers/question_workflow_controller.dart';
import '../../../models/question_summary.dart';
import '../controller/question_list_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';

class _C {
  static const bg = AppColors.bg;
  static const white = AppColors.white;
  static const navy = AppColors.blueBright;
  static const bodyText = AppColors.bodyText;
  static const subtle = AppColors.gray500;
  static const border = AppColors.border;
  static const shadow = AppColors.shadow;
  static const gold = AppColors.gold;
  static const blue = AppColors.blueBright;
  static const green = AppColors.green;
  static const red = AppColors.red;
  static const purple = AppColors.purple;
  static const double rMd = 12;
  static const double rLg = 16;
  static const double rXl = 20;
}

class QuestionListView extends ConsumerWidget {
  const QuestionListView({super.key, required this.status});

  final QuestionStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listState = ref.watch(questionListControllerProvider);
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
                    Icons.arrow_back_rounded, color: _C.bodyText, size: 22.sp),
              ),
            ),
          ),
        ),
        leadingWidth: 64.w,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${status.displayName} ${AppStrings.questionsTitle}',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: _C.bodyText,
                fontSize: isMobile ? 24 : 18.sp,
                letterSpacing: -0.4,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.h),
          child: Container(height: 1.h, color: _C.border),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, _) {
          return Column(
            children: [
              _FilterBar(status: status, isMobile: isMobile),
              Expanded(
                child: questionsAsync.when(
                  data: (questions) {
                    final filtered = questions.where((q) {
                      bool matchStatus = q.status == status;
                      bool matchSearch = listState.searchQuery.isEmpty ||
                          q.subject.toLowerCase().contains(
                              listState.searchQuery.toLowerCase()) ||
                          q.fullQuestionText.toLowerCase().contains(
                              listState.searchQuery.toLowerCase());
                      bool matchSubject = listState.filterSubject == null ||
                          q.subject == listState.filterSubject;
                      bool matchType = listState.filterType == null ||
                          q.questionType == listState.filterType;
                      return matchStatus && matchSearch && matchSubject &&
                          matchType;
                    }).toList();

                    if (filtered.isEmpty) {
                      return _EmptyResult(status: status, isMobile: isMobile);
                    }

                    return ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16.w : 40.w,
                        vertical: isMobile ? 16.h : 20.h,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) =>
                          _QuestionCard(
                            question: filtered[index],
                            isMobile: isMobile,
                          ),
                    );
                  },
                  loading: () =>
                  const Center(
                      child: CircularProgressIndicator(color: _C.gold)),
                  error: (err, _) =>
                      Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.r),
                           child: Text('${AppStrings.loadingQuestionsError}$err', style: const TextStyle(
                              color: AppColors.red)),
                        ),
                      ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.status, required this.isMobile});

  final QuestionStatus status;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(questionListControllerProvider);
    final notifier = ref.read(questionListControllerProvider.notifier);

    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: isMobile ? 16.w : 40.w, vertical: isMobile ? 16.h : 20.h),
      padding: EdgeInsets.all(isMobile ? 16.w : 20.w),
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(_C.rLg.r),
        border: Border.all(color: _C.border, width: 1.5),
        boxShadow: [
          BoxShadow(color: _C.shadow, blurRadius: 8.r, offset: Offset(0, 2.h)),
        ],
      ),
      child: isMobile
          ? Column(
        children: [
          TextField(
            onChanged: notifier.updateSearch,
            style: TextStyle(color: _C.bodyText, fontSize: isMobile ? 18 : 13.sp),
            decoration: InputDecoration(
                 hintText: AppStrings.searchPlaceholder,
              hintStyle: TextStyle(color: _C.subtle, fontSize: isMobile ? 18 : 13.sp),
              prefixIcon: Icon(
                  Icons.search_rounded, color: _C.subtle, size: isMobile ? 22 : 18.r),
              filled: true,
              fillColor: _C.bg,
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 18.w, vertical: isMobile ? 18.h : 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_C.rMd.r),
                borderSide: BorderSide(color: _C.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_C.rMd.r),
                borderSide: BorderSide(color: _C.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(_C.rMd.r),
                borderSide: const BorderSide(color: _C.navy, width: 1.5),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: _Dropdown<String>(
                  hint: AppStrings.labelSubject,
                  value: state.filterSubject,
                  items: const [
                    AppStrings.subjectMath,
                    AppStrings.subjectPhysics,
                    AppStrings.subjectChemistry,
                    AppStrings.subjectBiology
                  ],
                  onChanged: (val) => notifier.updateFilters(subject: val),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _Dropdown<QuestionType>(
                  hint: AppStrings.labelType,
                  value: state.filterType,
                  items: QuestionType.values,
                  itemLabel: (t) => t.displayName,
                  onChanged: (val) => notifier.updateFilters(type: val),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: notifier.clearFilters,
              icon: Icon(
                  Icons.filter_alt_off_rounded, size: isMobile ? 20 : 16, color: _C.gold),
              label: Text(AppStrings.btnClear, style: TextStyle(
                  color: _C.gold, fontWeight: FontWeight.bold, fontSize: isMobile ? 18 : 13.sp)),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: isMobile ? 14.h : 12.h),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(_C.rMd.r)),
                backgroundColor: _C.gold.withValues(alpha: 0.08),
              ),
            ),
          ),
        ],
      )
          : Row(
        children: [
          // Search
          Expanded(
            flex: 3,
            child: TextField(
              onChanged: notifier.updateSearch,
              style: TextStyle(color: _C.bodyText, fontSize: 13.sp),
              decoration: InputDecoration(
                hintText: AppStrings.searchPlaceholder,
                hintStyle: TextStyle(color: _C.subtle, fontSize: 13.sp),
                prefixIcon: Icon(
                    Icons.search_rounded, color: _C.subtle, size: 18.r),
                filled: true,
                fillColor: _C.bg,
                contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w, vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  borderSide: BorderSide(color: _C.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  borderSide: BorderSide(color: _C.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r),
                  borderSide: const BorderSide(color: _C.navy, width: 1.5),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          // Subject dropdown
          Expanded(
            flex: 2,
            child: _Dropdown<String>(
              hint: AppStrings.labelSubject,
              value: state.filterSubject,
              items: const [AppStrings.subjectMath, AppStrings.subjectPhysics, AppStrings.subjectChemistry, AppStrings.subjectBiology],
              onChanged: (val) => notifier.updateFilters(subject: val),
            ),
          ),
          SizedBox(width: 12.w),
          // Type dropdown
          Expanded(
            flex: 2,
            child: _Dropdown<QuestionType>(
              hint: AppStrings.labelType,
              value: state.filterType,
              items: QuestionType.values,
              itemLabel: (t) => t.displayName,
              onChanged: (val) => notifier.updateFilters(type: val),
            ),
          ),
          SizedBox(width: 12.w),
          // Clear
          TextButton.icon(
            onPressed: notifier.clearFilters,
            icon: const Icon(
                Icons.filter_alt_off_rounded, size: 16, color: _C.gold),
            label: const Text(AppStrings.btnClear,
                style: TextStyle(color: _C.gold, fontWeight: FontWeight.bold, fontSize: 16)),
            style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(_C.rMd.r)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  const _Dropdown({
    required this.hint,
    required this.value,
    required this.items,
    this.itemLabel,
    required this.onChanged,
  });

  final String hint;
  final T? value;
  final List<T> items;
  final String Function(T)? itemLabel;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppScreen.width < 700;

    return DropdownButtonFormField<T>(
      initialValue: value,
      dropdownColor: _C.white,
      style: TextStyle(color: _C.bodyText, fontSize: isMobile ? 18 : 13.sp),
      hint: Text(hint, style: TextStyle(color: _C.subtle, fontSize: isMobile ? 18 : 13.sp),
          overflow: TextOverflow.ellipsis),
      decoration: InputDecoration(
        filled: true,
        fillColor: _C.bg,
        contentPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 14.w : 12.w,
          vertical: isMobile ? 16.h : 12.h,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_C.rMd.r),
          borderSide: BorderSide(color: _C.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_C.rMd.r),
          borderSide: BorderSide(color: _C.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_C.rMd.r),
          borderSide: const BorderSide(color: _C.navy, width: 1.5),
        ),
      ),
      isExpanded: true,
      icon: Icon(Icons.arrow_drop_down_rounded, color: _C.subtle),
      items: items.map((i) =>
          DropdownMenuItem(
            value: i,
            child: Text(
              itemLabel != null ? itemLabel!(i) : i.toString(),
              style: TextStyle(
                fontSize: isMobile ? 18 : 13.sp,
                color: _C.bodyText,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          )).toList(),
      onChanged: onChanged,
    );
  }
}

class _QuestionCard extends StatefulWidget {
  const _QuestionCard({required this.question, required this.isMobile});

  final QuestionSummary question;
  final bool isMobile;

  @override
  State<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<_QuestionCard> {
  bool _hovered = false;

  Color _statusColor(QuestionStatus s) =>
      switch (s) {
        QuestionStatus.approved => _C.green,
        QuestionStatus.pending => _C.blue,
        QuestionStatus.rejected => _C.red,
        QuestionStatus.reviewPending => _C.purple,
      };

  IconData _statusIcon(QuestionStatus s) =>
      switch (s) {
        QuestionStatus.approved => Icons.check_circle_rounded,
        QuestionStatus.pending => Icons.pending_actions_rounded,
        QuestionStatus.rejected => Icons.cancel_rounded,
        QuestionStatus.reviewPending => Icons.rate_review_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
    final isMobile = widget.isMobile;
    final sc = _statusColor(q.status);
    final si = _statusIcon(q.status);
    final months = [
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
      'Dec'
    ];
    final dateStr = '${months[q.submissionDate.month - 1]} ${q.submissionDate
        .day}, ${q.submissionDate.year}';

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
              color: _hovered ? sc.withValues(alpha: 0.35) : _C.border,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovered ? sc.withValues(alpha: 0.08) : _C.shadow,
                blurRadius: _hovered ? 16.r : 6.r,
                offset: Offset(0, 3.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isMobile ? 22.r : _C.rXl.r),
            child: CustomPaint(
              painter: _CardCurvePainter(statusColor: sc),
              child: InkWell(
                onTap: () => context.push(AppStrings.routeQuestionsPreview, extra: q),
                borderRadius: BorderRadius.circular(isMobile ? 22.r : _C.rXl.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 18.w : 20.w,
                      vertical: isMobile ? 18.h : 18.h),
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 30.r,
                                  height: 30.r,
                                  decoration: BoxDecoration(
                                    color: sc.withValues(alpha: 0.10),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(si, color: sc, size: 16.sp),
                                ),
                                SizedBox(width: 14.w),
                                Expanded(
                                  child: Wrap(
                                    spacing: 10.w,
                                    runSpacing: 4.h,
                                    crossAxisAlignment: WrapCrossAlignment.center,
                                    children: [
                                      _Badge(q.subject, _C.blue),
                                      _Badge(q.standard, _C.gold),
                                      if (q.exam.isNotEmpty) _Badge(q.exam, _C.purple),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                _StatusPill(status: q.status, color: sc),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              q.fullQuestionText,
                              style: TextStyle(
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
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 13.sp,
                                  color: _C.subtle,
                                ),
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
                                  color: _hovered ? sc : _C.subtle,
                                  size: 20.sp,
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Status icon circle
                            Container(
                              width: 44.r,
                              height: 44.r,
                              decoration: BoxDecoration(
                                color: sc.withValues(alpha: 0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(si, color: sc, size: 22.sp),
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
                                      _Badge(q.subject, _C.blue),
                                      _Badge(q.standard, _C.gold),
                                      if (q.exam.isNotEmpty) _Badge(q.exam, _C.purple),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    q.fullQuestionText,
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
                                _StatusPill(status: q.status, color: sc),
                                SizedBox(height: 6.h),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_rounded, size: 11.sp,
                                        color: _C.subtle),
                                    SizedBox(width: 4.w),
                                    Text(
                                      dateStr,
                                      style: TextStyle(fontSize: 11.sp,
                                          fontWeight: FontWeight.w600,
                                          color: _C.subtle),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(width: 8.w),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: _hovered ? sc : _C.subtle,
                              size: 20.sp,
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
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
        style: TextStyle(fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: color,
            height: 1.1),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status, required this.color});

  final QuestionStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.22), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 5.w),
          Text(
            status.displayName,
            style: TextStyle(
                fontSize: 12.sp, fontWeight: FontWeight.w800, color: color),
          ),
        ],
      ),
    );
  }
}

class _CardCurvePainter extends CustomPainter {
  final Color statusColor;

  const _CardCurvePainter({required this.statusColor});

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
    path.cubicTo(
      w - 220,
      0,
      w - 180,
      h,
      w - 300,
      h,
    );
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

class _EmptyResult extends StatelessWidget {
  const _EmptyResult({required this.status, required this.isMobile});

  final QuestionStatus status;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16.w : 40.w,
            vertical: isMobile ? 24.h : 40.h),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: isMobile ? 36.h : 52.h,
              horizontal: isMobile ? 20.w : 24.w),
          decoration: BoxDecoration(
            color: _C.white,
            borderRadius: BorderRadius.circular(_C.rLg.r),
            border: Border.all(color: _C.border, width: 1.5),
            boxShadow: [
              BoxShadow(
                  color: _C.shadow, blurRadius: 10.r, offset: Offset(0, 3.h)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: _C.gold.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: _C.gold.withValues(alpha: 0.20), width: 2),
                ),
                child: Icon(
                    Icons.search_off_rounded, size: 44.sp, color: _C.gold),
              ),
              SizedBox(height: 20.h),
              Text(
                '${AppStrings.noQuestionsFoundPrefix}${status.displayName.toLowerCase()}${AppStrings.noQuestionsFoundSuffix}',
                style: TextStyle(fontSize: isMobile ? 17.sp : 18.sp,
                    fontWeight: FontWeight.w800,
                    color: _C.bodyText),
              ),
              SizedBox(height: 8.h),
              Text(
                AppStrings.adjustFiltersHint,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: isMobile ? 12.sp : 13.sp,
                    color: _C.subtle,
                    fontWeight: FontWeight.w500,
                    height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
