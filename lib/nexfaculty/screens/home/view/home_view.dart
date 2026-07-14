import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nexfaculty/nexfaculty/widgets/app_logo_common.dart';
import 'package:nexfaculty_contract/enums.dart';

import '../../../controllers/question_workflow_controller.dart';
import '../../../models/question_summary.dart';
import '../../../providers/service_providers.dart';
import '../../../services/auth_service.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';

class _BP {
  static const double mobile = 600;
  static const double tablet = 1024;
}

bool _isMobile(BuildContext ctx) => AppScreen.width < _BP.mobile;

bool _isTablet(BuildContext ctx) =>
    AppScreen.width >= _BP.mobile && AppScreen.width < _BP.tablet;

class _C {
  static const bg = AppColors.bg;
  static const white = AppColors.white;
  static const navy = AppColors.blueBright;
  static const bodyText = AppColors.bodyText;
  static const subtle = AppColors.gray500;
  static const border = AppColors.border;
  static const shadow = AppColors.shadow;

  static const bannerBorder = AppColors.bannerBorder;

  // Hint card – soft indigo tint
  static const hintBg = AppColors.hintBg;
  static const hintBorder = AppColors.hintBorder;
  static const hintText = AppColors.hintText;
  static const hintIcon = AppColors.hintIcon;

  // Accent
  static const gold = AppColors.gold;
  static const goldDark = AppColors.goldDark;
  static const blue = AppColors.blueBright;
  static const blueDark = AppColors.blueBrightDark;
  static const green = AppColors.green;
  static const greenDark = AppColors.greenDark;
  static const red = AppColors.red;
  static const redDark = AppColors.redDark;
  static const purple = AppColors.purple;

  // Radius
  static const double rMd = 12;
  static const double rLg = 16;
  static const double rXl = 20;
}

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authServiceProvider);
    final questionsAsync = ref.watch(questionWorkflowControllerProvider);
    final isMobile = _isMobile(context);
    final isTablet = _isTablet(context);

    final double hPad = isMobile
        ? 12
        : isTablet
        ? 24
        : 40;
    final double vPad = isMobile ? 14 : 32;

    return Scaffold(
      backgroundColor: _C.bg,
      appBar: _HomeAppBar(ref: ref, authState: authState, isMobile: isMobile),
      body: questionsAsync.when(
        data: (questions) => SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WelcomeBanner(role: authState.currentRole),
              SizedBox(height: isMobile ? 20 : 28),
              if (isMobile) ...[
                const _SectionHeader(title: AppStrings.overview),
                const SizedBox(height: 12),
              ],
              _StatsSection(questions: questions, role: authState.currentRole),
              SizedBox(height: isMobile ? 28 : 36),
              const _SectionHeader(
                title: AppStrings.recentActivities,
                withUnderline: true,
              ),
              const SizedBox(height: 16),
              _ActivitiesSection(
                questions: questions,
                role: authState.currentRole,
              ),
            ],
          ),
        ),
        loading: () =>
            const Center(child: CircularProgressIndicator(color: _C.gold)),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              '${AppStrings.errorDashboard}$err',
              style: const TextStyle(color: AppColors.red),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _HomeAppBar({
    required this.ref,
    required this.authState,
    required this.isMobile,
  });

  final WidgetRef ref;
  final dynamic authState;
  final bool isMobile;

  @override
  Size get preferredSize =>
      Size.fromHeight((isMobile ? 66 : kToolbarHeight) + 1);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBar(
          backgroundColor: _C.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: AppColors.transparent,
          toolbarHeight: isMobile ? 66.h : kToolbarHeight,
          titleSpacing: isMobile ? 10.w : 20.w,
          title: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppLogo(),
                SizedBox(width: isMobile ? 16.w : 8.w),
                Column(
                  children: [
                    SizedBox(height: 4.h),
                    Container(
                      width: isMobile ? 4.w : 2.w,
                      height: isMobile ? 22.h : 32.h,
                      color: AppColors.rejectedOverlay,
                    ),
                  ],
                ),
                SizedBox(width: isMobile ? 16.w : 8.w),
                Column(
                  children: [
                    SizedBox(height: 4.h),
                    Text(
                      '${authState.currentRole.displayName}${AppStrings.portalSuffix}',
                      style: TextStyle(
                        textBaseline: TextBaseline.ideographic,
                        fontWeight: FontWeight.w600,
                        color: _C.bodyText,
                        fontSize: isMobile ? 40.sp : 15.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: isMobile
              ? [
                  // const _MobileAddQuestionAction(),
                  // SizedBox(width: 8.w),
                  _MobileAppBarMenu(ref: ref),
                  SizedBox(width: 8.w),
                ]
              : [
                  _AppBarBtn(
                    tooltip: AppStrings.switchRoleTooltip,
                    icon: Icons.swap_horiz_rounded,
                    color: _C.gold,
                    onPressed: () =>
                        ref.read(authServiceProvider.notifier).switchRole(),
                  ),
                  SizedBox(width: 4.w),
                  _AppBarBtn(
                    tooltip: AppStrings.resetWorkflowTooltip,
                    icon: Icons.refresh_rounded,
                    color: _C.gold,
                    onPressed: () {
                      ref
                          .read(questionWorkflowControllerProvider.notifier)
                          .resetWorkflow();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.workflowResetSuccess),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 4.w),
                  _AppBarBtn(
                    tooltip: AppStrings.logout,
                    icon: Icons.logout_rounded,
                    color: AppColors.redAccent,
                    onPressed: () async {
                      await ref.read(authServiceProvider.notifier).logout();
                      if (context.mounted) context.go(AppStrings.routeLogin);
                    },
                  ),
                  SizedBox(width: 12.w),
                ],
        ),
        Container(height: 1.h, color: _C.border),
      ],
    );
  }
}

class _AppBarBtn extends StatefulWidget {
  const _AppBarBtn({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  @override
  State<_AppBarBtn> createState() => _AppBarBtnState();
}

class _MobileAppBarMenu extends StatelessWidget {
  const _MobileAppBarMenu({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 36.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: _C.border),
      ),
      child: PopupMenuButton<String>(
        tooltip: AppStrings.menu,
        padding: EdgeInsets.symmetric(horizontal: 48.w),
        offset: const Offset(0, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        color: AppColors.white,
        onSelected: (value) async {
          switch (value) {
            case 'role':
              ref.read(authServiceProvider.notifier).switchRole();
              break;
            case 'reset':
              ref
                  .read(questionWorkflowControllerProvider.notifier)
                  .resetWorkflow();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(AppStrings.workflowResetSuccess)),
              );
              break;
            case 'logout':
              await ref.read(authServiceProvider.notifier).logout();
              if (context.mounted) context.go(AppStrings.routeLogin);
              break;
          }
        },
        itemBuilder: (_) => const [
          PopupMenuItem<String>(
            value: 'role',
            child: Text(AppStrings.switchRole),
          ),
          PopupMenuItem<String>(
            value: 'reset',
            child: Text(AppStrings.resetWorkflowData),
          ),
          PopupMenuItem<String>(
            value: 'logout',
            child: Text(AppStrings.logout),
          ),
        ],
        child: SizedBox(
          width: 128.w,
          height: 38.h,
          child: Icon(Icons.menu_rounded, color: _C.bodyText, size: 60.sp),
        ),
      ),
    );
  }
}

class _AppBarBtnState extends State<_AppBarBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          color: _hovered
              ? widget.color.withValues(alpha: 0.08)
              : AppColors.transparent,
          borderRadius: BorderRadius.circular(_C.rMd.r),
          border: Border.all(
            color: _hovered ? widget.color.withValues(alpha: 0.25) : _C.border,
          ),
        ),
        child: IconButton(
          tooltip: widget.tooltip,
          onPressed: widget.onPressed,
          icon: Icon(widget.icon, color: widget.color, size: 20),
          padding: EdgeInsets.all(8.r),
          constraints: BoxConstraints(minWidth: 38.w, minHeight: 38.h),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.withUnderline = false});

  final String title;
  final bool withUnderline;

  @override
  Widget build(BuildContext context) {
    final isMobile = _isMobile(context);

    return Padding(
      padding: EdgeInsets.only(left: 4.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isMobile ? 48.sp : 20.sp,
              fontWeight: FontWeight.w800,
              color: _C.bodyText,
              letterSpacing: -0.3,
            ),
          ),
          if (withUnderline) ...[
            SizedBox(height: isMobile ? 4.h : 6.h),
            Container(
              width: isMobile ? 78.w : 36.w,
              height: isMobile ? 2.5.h : 3.h,
              decoration: BoxDecoration(
                color: _C.gold,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.role});

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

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
      'Dec',
    ];

    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    final formattedDate =
        "${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}, ${now.year}";

    final isMobile = _isMobile(context);
    final isTablet = _isTablet(context);

    if (isMobile) {
      return _MobileBannerV2(formattedDate: formattedDate, role: role);
    }

    final screenWidth = AppScreen.width;
    final rightColWidth = isTablet ? screenWidth * 0.28 : 380;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: isTablet ? 160.h : 200.h),
      child: Container(
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_C.rXl.r),
          border: Border.all(color: _C.bannerBorder),
          boxShadow: [],
          color: AppColors.white,
        ),
        child: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(_C.rXl.r),
                ),
                child: Stack(
                  children: [
                    /// Background image ONLY here
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/desktopWelcomeBackground.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.centerRight,
                        scale: 2.5,
                      ),
                    ),

                    /// LEFT CONTENT
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 28.w : 36.w,
                        vertical: isTablet ? 24.h : 78.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppStrings.welcomeBackGreeting,
                            style: TextStyle(
                              fontSize: isTablet ? 28.sp : 36.sp,
                              fontWeight: FontWeight.w900,
                              color: _C.bodyText,
                              letterSpacing: -1.0,
                              height: 1.1,
                            ),
                          ),
                          SizedBox(height: 20.h),

                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 16.sp,
                                color: _C.subtle,
                              ),
                              SizedBox(width: 6.w),

                              Text(
                                formattedDate,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: _C.subtle,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: Text(
                                  '•',
                                  style: TextStyle(
                                    color: _C.subtle.withValues(alpha: 0.5),
                                    fontSize: 14.w,
                                  ),
                                ),
                              ),

                              Flexible(
                                child: Text(
                                  AppStrings.welcomeMessage,
                                  style: TextStyle(
                                    fontSize: 14.w,
                                    color: _C.subtle,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(width: isTablet ? 16.w : 24.w),

            SizedBox(
              width: rightColWidth.toDouble(),
              child: Padding(
                padding: EdgeInsets.only(
                  left: isTablet ? 20.w : 28.w,
                  right: isTablet ? 20.w : 28.w,
                  top: isTablet ? 20.h : 28.h,
                  bottom: isTablet ? 20.h : 28.h,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (role == UserRole.professor)
                      _AddQuestionBtn(fullWidth: true),

                    SizedBox(height: 12.h),

                    _HintCard(width: double.infinity),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileBannerV2 extends StatelessWidget {
  const _MobileBannerV2({required this.formattedDate, required this.role});

  final String formattedDate;
  final UserRole role;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(48.w),
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(_C.rXl.r),
        border: Border.all(color: _C.bannerBorder),
        boxShadow: [
          BoxShadow(color: _C.shadow, blurRadius: 14.r, offset: Offset(0, 6.h)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 170.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: _C.white,
              borderRadius: BorderRadius.circular(_C.rXl.r),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -16.w,
                  bottom: -4.h,
                  width: 420.w,
                  height: 220.h,
                  child: Image.asset(
                    'assets/images/mobileWelomeBackground.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomRight,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 8.h, right: 12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.welcomeBackGreeting,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: _C.bodyText,
                          letterSpacing: -0.2,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 14,
                            color: _C.subtle,
                          ),
                          SizedBox(width: 6.w),
                          Flexible(
                            child: Text(
                              formattedDate,
                              style: TextStyle(
                                fontSize: 13,
                                color: _C.subtle,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      SizedBox(
                        width: 720.w,
                        child: Text(
                          AppStrings.welcomeMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: _C.subtle,
                            fontWeight: FontWeight.w500,
                            height: 1.15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),

          if (role == UserRole.professor) ...[
            _MobileAddQuestionBtn(fullWidth: true),
            SizedBox(height: 10.h),
          ],
          _MobileHintCard(width: double.infinity),
        ],
      ),
    );
  }
}

class _MobileAddQuestionBtn extends StatefulWidget {
  const _MobileAddQuestionBtn({this.fullWidth = false});

  final bool fullWidth;

  @override
  State<_MobileAddQuestionBtn> createState() => _MobileAddQuestionBtnState();
}

class _MobileAddQuestionBtnState extends State<_MobileAddQuestionBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: widget.fullWidth ? double.infinity : null,
        decoration: BoxDecoration(
          color: _hovered ? _C.goldDark : _C.navy.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(_C.rLg.r),
          boxShadow: [
            BoxShadow(
              color: _C.gold.withValues(alpha: _hovered ? 0.40 : 0.25),
              blurRadius: _hovered ? 20.r : 10.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: () => context.push(AppStrings.routeSubmitCategory),
            borderRadius: BorderRadius.circular(_C.rLg),
            splashColor: AppColors.white.withValues(alpha: 0.15),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
              child: Row(
                mainAxisSize: widget.fullWidth
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_rounded, color: _C.white, size: 48.sp),
                  SizedBox(width: 6.w),
                  Text(
                    AppStrings.addNewQuestion,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                      color: _C.gold,
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddQuestionBtn extends StatefulWidget {
  const _AddQuestionBtn({this.fullWidth = false});

  final bool fullWidth;

  @override
  State<_AddQuestionBtn> createState() => _AddQuestionBtnState();
}

class _AddQuestionBtnState extends State<_AddQuestionBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: widget.fullWidth ? double.infinity : null,
        decoration: BoxDecoration(
          color: _hovered ? _C.goldDark : _C.gold,
          borderRadius: BorderRadius.circular(_C.rMd.r),
          boxShadow: [
            BoxShadow(
              color: _C.gold.withValues(alpha: _hovered ? 0.40 : 0.25),
              blurRadius: _hovered ? 20.r : 10.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: () => context.push(AppStrings.routeSubmitCategory),
            borderRadius: BorderRadius.circular(_C.rMd),
            splashColor: AppColors.white.withValues(alpha: 0.15),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 15.h),
              child: Row(
                mainAxisSize: widget.fullWidth
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_rounded, color: AppColors.white, size: 20.sp),
                  SizedBox(width: 8.w),
                  Flexible(
                    child: Text(
                      AppStrings.addNewQuestion,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15.sp,
                        color: AppColors.white,
                        letterSpacing: 0.1,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileHintCard extends StatelessWidget {
  const _MobileHintCard({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: _C.hintBg,
        borderRadius: BorderRadius.circular(_C.rLg.r),
        border: Border.all(color: _C.hintBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.sp),
            child: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: _C.hintIcon.withValues(alpha: 0.15),
                    blurRadius: 4.r,
                  ),
                ],
              ),
              child: Icon(
                Icons.lightbulb_outline_rounded,
                size: 28.sp,
                color: _C.hintIcon,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              AppStrings.hintText,
              style: TextStyle(
                fontSize: 42.sp,
                color: _C.hintText,
                fontWeight: FontWeight.w500,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HintCard extends StatelessWidget {
  const _HintCard({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      decoration: BoxDecoration(
        color: _C.hintBg,
        borderRadius: BorderRadius.circular(_C.rMd.r),
        border: Border.all(color: _C.hintBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: _C.hintIcon.withValues(alpha: 0.15),
                  blurRadius: 4.r,
                ),
              ],
            ),
            child: Icon(
              Icons.lightbulb_outline_rounded,
              size: 15.sp,
              color: _C.hintIcon,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              AppStrings.hintText,
              style: TextStyle(
                fontSize: 12.sp,
                color: _C.hintText,
                fontWeight: FontWeight.w500,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends ConsumerWidget {
  const _StatsSection({required this.questions, required this.role});

  final List<QuestionSummary> questions;
  final UserRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final stats = statsAsync.valueOrNull;

    final pending = questions
        .where((q) => q.status == QuestionStatus.pending)
        .length;
    final approved = questions
        .where((q) => q.status == QuestionStatus.approved)
        .length;
    final rejected = questions
        .where((q) => q.status == QuestionStatus.rejected)
        .length;
    final total = questions.length;

    final isMobile = _isMobile(context);

    final List<_CardData> cards;

    if (role == UserRole.professor) {
      cards = [
        _CardData(
          title: AppStrings.totalEarnings,
          count: stats?.totalEarnings ?? '₹ 0',
          iconBadge: Icons.account_balance_wallet_rounded,
          badgeGradient: [_C.gold, _C.goldDark],
          ghostIcon: Icons.currency_rupee_rounded,
          ghostColor: _C.gold,
          progressColor: _C.gold,
          progress: stats?.earningsProgress ?? 0.0,
        ),
        _CardData(
          title: AppStrings.statusPending,
          count: pending.toString(),
          iconBadge: Icons.pending_actions_rounded,
          badgeGradient: [_C.blue, _C.blueDark],
          ghostIcon: Icons.schedule_rounded,
          ghostColor: _C.blue,
          progressColor: _C.blue,
          progress: total > 0 ? pending / total : 0.0,
          status: QuestionStatus.pending,
        ),
        _CardData(
          title: AppStrings.statusAccepted,
          count: approved.toString(),
          iconBadge: Icons.check_circle_rounded,
          badgeGradient: [_C.green, _C.greenDark],
          ghostIcon: Icons.check_rounded,
          ghostColor: _C.green,
          progressColor: _C.green,
          progress: total > 0 ? approved / total : 0.0,
          status: QuestionStatus.approved,
        ),
        _CardData(
          title: AppStrings.statusRejected,
          count: rejected.toString(),
          iconBadge: Icons.cancel_rounded,
          badgeGradient: [_C.red, _C.redDark],
          ghostIcon: Icons.close_rounded,
          ghostColor: _C.red,
          progressColor: _C.red,
          progress: total > 0 ? rejected / total : 0.0,
          status: QuestionStatus.rejected,
        ),
      ];
    } else {
      cards = [
        _CardData(
          title: AppStrings.statusPendingReview,
          count: pending.toString(),
          iconBadge: Icons.rate_review_rounded,
          badgeGradient: [_C.gold, _C.goldDark],
          ghostIcon: Icons.rate_review_outlined,
          ghostColor: _C.gold,
          progressColor: _C.gold,
          progress: total > 0 ? pending / total : 0.0,
          onTap: () => context.push(AppStrings.routeReview),
        ),
        _CardData(
          title: AppStrings.myApprovals,
          count: approved.toString(),
          iconBadge: Icons.check_circle_rounded,
          badgeGradient: [_C.green, _C.greenDark],
          ghostIcon: Icons.check_rounded,
          ghostColor: _C.green,
          progressColor: _C.green,
          progress: total > 0 ? approved / total : 0.0,
          status: QuestionStatus.approved,
          onTap: () =>
              context.push('${AppStrings.routeQuestions}?status=approved'),
        ),
        _CardData(
          title: AppStrings.myRejections,
          count: rejected.toString(),
          iconBadge: Icons.cancel_rounded,
          badgeGradient: [_C.red, _C.redDark],
          ghostIcon: Icons.close_rounded,
          ghostColor: _C.red,
          progressColor: _C.red,
          progress: total > 0 ? rejected / total : 0.0,
          status: QuestionStatus.rejected,
          onTap: () =>
              context.push('${AppStrings.routeQuestions}?status=rejected'),
        ),
      ];
    }

    if (isMobile) {
      // Use fixed mainAxisExtent so card height is explicitly controlled —
      // childAspectRatio is unreliable when ghost icons or Column spacing
      // push intrinsic height beyond the cell boundary.
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
          mainAxisExtent: 136.h,
        ),
        itemCount: cards.length,
        itemBuilder: (_, i) => _StatCard(data: cards[i]),
      );
    }

    return Row(
      children: cards
          .expand(
            (c) => [Expanded(child: _StatCard(data: c)), SizedBox(width: 16.w)],
          )
          .take(cards.length * 2 - 1)
          .toList(),
    );
  }
}

class _CardData {
  const _CardData({
    required this.title,
    required this.count,
    required this.iconBadge,
    required this.badgeGradient,
    required this.ghostIcon,
    required this.ghostColor,
    required this.progressColor,
    this.progress,
    this.status,
    this.onTap,
  });

  final String title;
  final String count;
  final IconData iconBadge;
  final List<Color> badgeGradient;
  final IconData ghostIcon;
  final Color ghostColor;
  final Color progressColor;
  final double? progress;
  final QuestionStatus? status;
  final VoidCallback? onTap;
}

class _StatCard extends StatefulWidget {
  const _StatCard({required this.data});

  final _CardData data;

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final isMobile = _isMobile(context);

    final showBackGround =
        d.iconBadge == Icons.check_circle_rounded ||
        d.iconBadge == Icons.cancel_rounded;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _C.white,
            borderRadius: BorderRadius.circular(_C.rXl.r),
            border: Border.all(
              color: _hovered
                  ? d.progressColor.withValues(alpha: 0.35)
                  : _C.border,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovered
                    ? d.progressColor.withValues(alpha: 0.10)
                    : _C.shadow,
                blurRadius: _hovered ? 20.r : 8.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_C.rXl.r),
            child: Stack(
              children: [
                // ── Ghost watermark — Positioned.fill so it never drives Stack size
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: isMobile ? 16.h : 12.h,
                        right: isMobile ? 48.w : 12.w,
                      ),
                      child: Container(
                        padding: EdgeInsets.all(showBackGround ? 8.w : 0.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: showBackGround
                              ? d.ghostColor.withValues(alpha: 0.12)
                              : null,
                        ),
                        child: Icon(
                          d.ghostIcon,
                          size: isMobile
                              ? showBackGround
                                    ? 24
                                    : 36
                              : showBackGround
                              ? 36
                              : 52,
                          color: d.ghostColor.withValues(
                            alpha: showBackGround ? 0.14 : 0.08,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // ── Tappable content — NOT Positioned so it sizes the Stack ──
                InkWell(
                  onTap:
                      d.onTap ??
                      (d.status != null
                          ? () => context.push(
                              '${AppStrings.routeQuestions}?status=${d.status!.name}',
                            )
                          : null),
                  borderRadius: BorderRadius.circular(_C.rXl.r),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      isMobile ? 36.w : 20.w,
                      isMobile ? 12.h : 20.h,
                      isMobile ? 36.w : 20.w,
                      isMobile ? 12.h : 20.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: isMobile ? 28 : 42.w,
                          height: isMobile ? 28 : 42.h,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: d.badgeGradient,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(
                              isMobile ? 9.r : 11.r,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: d.badgeGradient.first.withValues(
                                  alpha: 0.30,
                                ),
                                blurRadius: 8.r,
                                offset: Offset(0, 3.h),
                              ),
                            ],
                          ),
                          child: Icon(
                            d.iconBadge,
                            color: AppColors.white,
                            size: isMobile ? 12 : 20.sp,
                          ),
                        ),
                        SizedBox(height: isMobile ? 10.h : 16.h),

                        Text(
                          d.title,
                          style: TextStyle(
                            fontSize: isMobile ? 9.5 : 13.sp,
                            color: _C.subtle,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: isMobile ? 4.h : 4.h),

                        Text(
                          d.count,
                          style: TextStyle(
                            fontSize: isMobile ? 18 : 30.sp,
                            fontWeight: FontWeight.w900,
                            color: _C.bodyText,
                            letterSpacing: -0.2,
                            height: 1.0,
                          ),
                        ),

                        if (d.progress != null) ...[
                          SizedBox(height: isMobile ? 8.h : 14.h),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4.r),
                                  child: LinearProgressIndicator(
                                    value: d.progress,
                                    backgroundColor: d.progressColor.withValues(
                                      alpha: 0.12,
                                    ),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      d.progressColor,
                                    ),
                                    minHeight: isMobile ? 3.h : 5.h,
                                  ),
                                ),
                              ),
                              SizedBox(width: isMobile ? 4.w : 6.w),
                              Text(
                                '${(d.progress! * 100).toInt()}%',
                                style: TextStyle(
                                  fontSize: isMobile ? 9.5 : 10.sp,
                                  fontWeight: FontWeight.w800,
                                  color: d.progressColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ), // close Positioned.fill(InkWell)
          ),
        ),
      ),
    );
  }
}

class _ActivitiesSection extends StatelessWidget {
  const _ActivitiesSection({required this.questions, required this.role});

  final List<QuestionSummary> questions;
  final UserRole role;

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) return const _EmptyState();

    final sorted = List<QuestionSummary>.from(questions)
      ..sort((a, b) => b.submissionDate.compareTo(a.submissionDate));
    final recent = sorted.take(3).toList();

    return Column(
      children: recent.map((q) => _ActivityCard(question: q)).toList(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 52.h, horizontal: 24.w),
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(_C.rXl.r),
        border: Border.all(color: _C.border, width: 1.5),
        boxShadow: [
          BoxShadow(color: _C.shadow, blurRadius: 10.r, offset: Offset(0, 3.h)),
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
                color: _C.gold.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.assignment_turned_in_outlined,
              size: 44.sp,
              color: _C.gold,
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            AppStrings.emptyActivitiesTitle,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: _C.bodyText,
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              AppStrings.emptyActivitiesSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color: _C.subtle,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          OutlinedButton.icon(
            onPressed: () => context.push(AppStrings.routeSubmitCategory),
            icon: const Icon(Icons.add_rounded),
            label: const Text(AppStrings.btnAddQuestion),
            style: OutlinedButton.styleFrom(
              foregroundColor: _C.gold,
              side: const BorderSide(color: _C.gold, width: 1.5),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_C.rMd.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatefulWidget {
  const _ActivityCard({required this.question});

  final QuestionSummary question;

  @override
  State<_ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<_ActivityCard> {
  bool _hovered = false;

  Color _statusColor(QuestionStatus s) => switch (s) {
    QuestionStatus.approved => _C.green,
    QuestionStatus.pending => _C.blue,
    QuestionStatus.rejected => _C.red,
    QuestionStatus.reviewPending => _C.purple,
  };

  IconData _statusIcon(QuestionStatus s) => switch (s) {
    QuestionStatus.approved => Icons.check_circle_rounded,
    QuestionStatus.pending => Icons.pending_actions_rounded,
    QuestionStatus.rejected => Icons.cancel_rounded,
    QuestionStatus.reviewPending => Icons.rate_review_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final q = widget.question;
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
      'Dec',
    ];
    final dateStr =
        "${months[q.submissionDate.month - 1]} ${q.submissionDate.day}, ${q.submissionDate.year}";
    final isMobile = _isMobile(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovered ? 1.008 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: EdgeInsets.only(bottom: 14.h),
          decoration: BoxDecoration(
            color: _C.white,
            borderRadius: BorderRadius.circular(_C.rXl.r),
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
            borderRadius: BorderRadius.circular(_C.rXl.r),
            child: CustomPaint(
              painter: _CardCurvePainter(statusColor: sc),
              child: InkWell(
                onTap: () =>
                    context.push(AppStrings.routeQuestionsPreview, extra: q),
                borderRadius: BorderRadius.circular(_C.rXl.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 36.w : 20.w,
                    vertical: isMobile ? 12.h : 18.h,
                  ),
                  child: isMobile
                      ? _MobileActivityLayout(
                          q: q,
                          sc: sc,
                          si: si,
                          dateStr: dateStr,
                          hovered: _hovered,
                        )
                      : _DesktopActivityLayout(
                          q: q,
                          sc: sc,
                          si: si,
                          dateStr: dateStr,
                          hovered: _hovered,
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

class _DesktopActivityLayout extends StatelessWidget {
  const _DesktopActivityLayout({
    required this.q,
    required this.sc,
    required this.si,
    required this.dateStr,
    required this.hovered,
  });

  final QuestionSummary q;
  final Color sc;
  final IconData si;
  final String dateStr;
  final bool hovered;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Status icon circle
        Container(
          width: 44.w,
          height: 44.h,
          decoration: BoxDecoration(
            color: sc.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(si, color: sc, size: 22.sp),
        ),
        SizedBox(width: 16.w),

        // Main body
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
                  fontWeight: FontWeight.w600,
                  color: _C.bodyText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: 16.w),

        // Trailing
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _StatusPill(status: q.status, color: sc),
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
        AnimatedRotation(
          turns: hovered ? 0 : 0,
          duration: const Duration(milliseconds: 150),
          child: Icon(
            Icons.chevron_right_rounded,
            color: hovered ? sc : _C.subtle,
            size: 20.sp,
          ),
        ),
      ],
    );
  }
}

class _MobileActivityLayout extends StatelessWidget {
  const _MobileActivityLayout({
    required this.q,
    required this.sc,
    required this.si,
    required this.dateStr,
    required this.hovered,
  });

  final QuestionSummary q;
  final Color sc;
  final IconData si;
  final String dateStr;
  final bool hovered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: sc.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(si, color: sc, size: 56.sp),
            ),
            SizedBox(width: 48.w),
            Expanded(
              flex: 4,
              child: Wrap(
                spacing: 24.w,
                children: [
                  _Badge(q.subject, _C.blue),
                  _Badge(q.standard, _C.gold),
                ],
              ),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _StatusPill(status: q.status, color: sc),
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 20.sp,
                          color: _C.subtle,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          dateStr,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: _C.subtle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Text(
              q.fullQuestionText,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: _C.bodyText,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Spacer(),
            Icon(
              Icons.chevron_right_rounded,
              color: hovered ? sc : _C.subtle,
              size: 58.sp,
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
    final isMobile = _isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 8.w : 9.w,
        vertical: isMobile ? 3.h : 3.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: isMobile ? 9.5 : 11.sp,
          fontWeight: FontWeight.w700,
          color: color,
        ),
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
    final isMobile = _isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 9.w : 10.w,
        vertical: isMobile ? 4.h : 4.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isMobile ? 5.w : 6.w,
            height: isMobile ? 5.h : 6.h,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: isMobile ? 5.w : 6.w),
          Text(
            status.displayName,
            style: TextStyle(
              fontSize: isMobile ? 9.5 : 11.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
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

    // Start near the top-right
    path.moveTo(w - 100, 0);
    // True S-Curve (Sigmoid) with horizontal tangents at top and bottom
    path.cubicTo(
      w - 220,
      0, // control point 1 (pulls horizontally left at top)
      w - 180,
      h, // control point 2 (pulls horizontally right at bottom)
      w - 300,
      h, // end point
    );
    // Complete the path on the right side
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
