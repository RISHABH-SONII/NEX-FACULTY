import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controller/plan_selection_controller.dart';
import '../../../theme/app_colors.dart';

class PlanSelectionScreen extends ConsumerWidget {
  const PlanSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(planSelectionControllerProvider);
    final notifier = ref.read(planSelectionControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SizedBox.expand(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.navy,
                AppColors.navyDark,
                AppColors.navy,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                bottom: -40,
                left: -40,
                child: _buildBottomCurvesWithDots(),
              ),
              Positioned(
                top: -60,
                right: -60,
                child: _buildTopCurves(),
              ),

              Row(
                children: [
                  /// LEFT PANEL
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
                      decoration: BoxDecoration(
                        color: AppColors.navyDark.withValues(alpha: 0.5),
                        border: Border(
                          right: BorderSide(
                            color: AppColors.white.withValues(alpha: 0.05),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _LogoSection(),
                          const SizedBox(height: 80),
                          const Text(
                            "SUBJECT",
                            style: TextStyle(
                              color: AppColors.white54,
                              letterSpacing: 1.2,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildDropdown(
                            value: state.selectedSubject,
                            hint: "Select subject",
                            items: state.subjects,
                            icon: Icons.menu_book_rounded,
                            onChanged: notifier.updateSubject,
                          ),

                          const SizedBox(height: 40),

                          const Text(
                            "CLASS",
                            style: TextStyle(
                              color: AppColors.white54,
                              letterSpacing: 1.2,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildDropdown(
                            value: state.selectedClass,
                            hint: "Select class",
                            items: state.classes,
                            icon: Icons.school_outlined,
                            onChanged: notifier.updateClass,
                          ),

                          const Spacer(),

                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.gold,
                                foregroundColor: AppColors.navy,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: notifier.submit,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Get Started",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Icon(Icons.arrow_forward_rounded, size: 20),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// RIGHT PANEL
                  Expanded(
                    flex: 7,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 60),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "SUBSCRIPTION",
                            style: TextStyle(
                              color: AppColors.gold,
                              letterSpacing: 2,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const _HeaderTitle(),
                          const SizedBox(height: 50),

                          /// PLANS LIST
                          Expanded(
                            child: ListView(
                              children: [
                                _buildPlanCard(
                                  index: 0,
                                  title: "Starter",
                                  price: "₹499",
                                  students: "100 students",
                                  questions: "1,000 questions",
                                  tests: "36 tests/mo",
                                  isSelected: state.selectedPlanIndex == 0,
                                  onTap: () => notifier.selectPlan(0),
                                ),
                                const SizedBox(height: 16),
                                _buildPlanCard(
                                  index: 1,
                                  title: "Growth",
                                  price: "₹999",
                                  students: "300 students",
                                  questions: "5,000 questions",
                                  tests: "72 tests/mo",
                                  isPopular: true,
                                  isSelected: state.selectedPlanIndex == 1,
                                  onTap: () => notifier.selectPlan(1),
                                ),
                                const SizedBox(height: 16),
                                _buildPlanCard(
                                  index: 2,
                                  title: "Enterprise",
                                  price: "₹1,499",
                                  students: "1,000 students",
                                  questions: "15,000 questions",
                                  tests: "Unlimited tests",
                                  isSelected: state.selectedPlanIndex == 2,
                                  onTap: () => notifier.selectPlan(2),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          /// BOTTOM FEATURES
                          const _BottomFeatures(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: AppColors.navyDark,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.white54),
          isExpanded: true,
          hint: Row(
            children: [
              Icon(icon, color: AppColors.gold, size: 20),
              const SizedBox(width: 12),
              Text(hint, style: const TextStyle(color: AppColors.white38, fontSize: 14)),
            ],
          ),
          style: const TextStyle(color: AppColors.white, fontSize: 14),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required int index,
    required String title,
    required String price,
    required String students,
    required String questions,
    required String tests,
    required bool isSelected,
    required VoidCallback onTap,
    bool isPopular = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isSelected ? AppColors.navySelected : AppColors.white.withValues(alpha: 0.02),
          border: Border.all(
            color: isSelected ? AppColors.gold : AppColors.white.withValues(alpha: 0.05),
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.15),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ]
              : [],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (isPopular)
              Positioned(
                top: -24,
                right: -24,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: const BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: AppColors.navy, size: 14),
                      SizedBox(width: 6),
                      Text(
                        "MOST POPULAR",
                        style: TextStyle(
                          color: AppColors.navy,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Row(
              children: [
                Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppColors.gold : AppColors.white24,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            height: 12,
                            width: 12,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.gold,
                            ),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _planInfo(Icons.people_outline_rounded, students),
                          const SizedBox(width: 24),
                          _planInfo(Icons.description_outlined, questions),
                          const SizedBox(width: 24),
                          _planInfo(Icons.assignment_outlined, tests),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "per month",
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.4),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _planInfo(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.white38, size: 18),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: AppColors.white.withValues(alpha: 0.7),
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildTopCurves() {
    return SizedBox(
      width: 400,
      height: 400,
      child: CustomPaint(painter: TopCurvePainter()),
    );
  }

  Widget _buildBottomCurvesWithDots() {
    return SizedBox(
      width: 400,
      height: 400,
      child: CustomPaint(painter: BottomDecorPainter()),
    );
  }
}

class _LogoSection extends StatelessWidget {
  const _LogoSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.school_rounded,
            color: AppColors.navy,
            size: 24,
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                ),
                children: [
                  TextSpan(
                    text: "Nex",
                    style: TextStyle(color: AppColors.white),
                  ),
                  TextSpan(
                    text: "Scholars",
                    style: TextStyle(color: AppColors.gold),
                  ),
                ],
              ),
            ),
            const Text(
              "LEARN \u2022 GROW \u2022 SUCCEED",
              style: TextStyle(
                color: AppColors.white38,
                letterSpacing: 1.5,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
            children: [
              TextSpan(text: "Choose "),
              TextSpan(
                text: "your plan",
                style: TextStyle(color: AppColors.gold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 50,
          height: 3,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _BottomFeatures extends StatelessWidget {
  const _BottomFeatures();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _featureTile(Icons.verified_user_outlined, "Secure Payments", "100% secure & safe"),
        _featureTile(Icons.headset_mic_outlined, "24/7 Support", "We're here to help"),
        _featureTile(Icons.refresh_rounded, "Cancel Anytime", "No questions asked"),
      ],
    );
  }

  Widget _featureTile(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: 0.03),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.05)),
          ),
          child: Icon(icon, color: AppColors.gold, size: 24),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: AppColors.white, fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              subtitle,
              style: TextStyle(color: AppColors.white.withValues(alpha: 0.4), fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }
}

class TopCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width, 0);
    
    final baseGlowPaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    final baseLinePaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int i = 0; i < 4; i++) {
      final radius = 150.0 + (i * 40.0);
      final rect = Rect.fromCircle(center: center, radius: radius);
      final isMain = i == 1;

      if (isMain) {
        final mainGlow = Paint()
          ..color = AppColors.gold.withValues(alpha: 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6.0
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
        
        final mainLine = Paint()
          ..color = AppColors.gold.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5;

        canvas.drawArc(rect, 1.0, 2.2, false, mainGlow);
        canvas.drawArc(rect, 1.0, 2.2, false, mainLine);
      } else {
        canvas.drawArc(rect, 1.0, 2.2, false, baseGlowPaint);
        canvas.drawArc(rect, 1.0, 2.2, false, baseLinePaint);
      }
    }
    
    _drawGlowPoint(canvas, Offset(size.width - 155, 110));
  }

  void _drawGlowPoint(Canvas canvas, Offset offset) {
    final glowPaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    final corePaint = Paint()..color = AppColors.gold.withValues(alpha: 1.0);
    
    canvas.drawCircle(offset, 14, glowPaint);
    canvas.drawCircle(offset, 3.5, corePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class BottomDecorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = const Offset(0, 400);
    
    final baseGlowPaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    final baseLinePaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int i = 0; i < 4; i++) {
      final radius = 180.0 + (i * 45.0);
      final rect = Rect.fromCircle(center: center, radius: radius);
      final isMain = i == 2;

      if (isMain) {
        final mainGlow = Paint()
          ..color = AppColors.gold.withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8.0
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
        
        final mainLine = Paint()
          ..color = AppColors.gold.withValues(alpha: 0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;

        canvas.drawArc(rect, -1.4, 1.4, false, mainGlow);
        canvas.drawArc(rect, -1.4, 1.4, false, mainLine);

        final streakPaint = Paint()
          ..color = AppColors.gold.withValues(alpha: 0.95)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
        canvas.drawArc(rect, -0.7, 0.6, false, streakPaint);
      } else {
        canvas.drawArc(rect, -1.4, 1.4, false, baseGlowPaint);
        canvas.drawArc(rect, -1.4, 1.4, false, baseLinePaint);
      }
    }

    _drawGlowPoint(canvas, const Offset(170, 265));
    _drawGlowPoint(canvas, const Offset(235, 360));

    final dotPaint = Paint()..color = AppColors.gold.withValues(alpha: 0.9);
    final dotGlow = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
        final pos = Offset(75 + (i * 38), 245 + (j * 38));
        canvas.drawCircle(pos, 8, dotGlow);
        canvas.drawCircle(pos, 3.2, dotPaint);
      }
    }
  }

  void _drawGlowPoint(Canvas canvas, Offset offset) {
    final glowPaint = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
    final corePaint = Paint()..color = AppColors.gold.withValues(alpha: 1.0);
    
    canvas.drawCircle(offset, 18, glowPaint);
    canvas.drawCircle(offset, 4.0, corePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

