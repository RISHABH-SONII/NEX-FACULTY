import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../controllers/submission_draft_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';
import '../controller/upload_source_controller.dart';
import '../model/upload_source_state.dart';

class UploadSourceScreen extends ConsumerStatefulWidget {
  const UploadSourceScreen({super.key});

  @override
  ConsumerState<UploadSourceScreen> createState() => _UploadSourceScreenState();
}

class _UploadSourceScreenState extends ConsumerState<UploadSourceScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
    _shimmerAnimation = CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.linear,
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(uploadSourceControllerProvider);
    final notifier = ref.read(uploadSourceControllerProvider.notifier);
    final screenWidth = AppScreen.width;
    final isMobile = screenWidth < 600;

    ref.listen(
      uploadSourceControllerProvider.select((s) => s.errorMessage),
      (prev, next) {
        if (next != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(next), backgroundColor: AppColors.redAccent),
          );
        }
      },
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundAlt,
      appBar: AppBar(
        title: const Text(
          AppStrings.uploadQuestionSource,
          style: TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        centerTitle: false,
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.navy),
      ),
      body: Stack(
        children: [
          Positioned(
            top: -72,
            right: -44,
            child: _GlowBlob(
              color: AppColors.gold.withValues(alpha: 0.14),
              size: isMobile ? 180 : 260,
            ),
          ),
          Positioned(
            top: 120,
            left: -70,
            child: _GlowBlob(
              color: AppColors.navy.withValues(alpha: 0.1),
              size: isMobile ? 160 : 220,
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 16 : 24,
              isMobile ? 18 : 24,
              isMobile ? 16 : 32,
              isMobile ? 24 : 32,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Container(
                  padding: EdgeInsets.all(isMobile ? 18 : 28),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(isMobile ? 24 : 32),
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.9),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.06),
                        blurRadius: 28,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHero(isMobile),
                      SizedBox(height: isMobile ? 20 : 26),
                      _buildGuidanceCard(isMobile),
                      SizedBox(height: isMobile ? 18 : 24),
                      _buildUploadZone(state, notifier, isMobile),
                      SizedBox(height: isMobile ? 18 : 24),
                      _buildFilesSection(state, notifier, isMobile),
                      SizedBox(height: isMobile ? 20 : 28),
                      AnimatedBuilder(
                        animation: _shimmerAnimation,
                        builder: (context, child) {
                          final isEnabled = state.uploadedFiles.isNotEmpty;
                          return Container(
                            height: isMobile ? 56 : 60,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                isMobile ? 16 : 18,
                              ),
                              gradient: isEnabled
                                  ? const LinearGradient(
                                      colors: [
                                        AppColors.blue,
                                        AppColors.blueHover,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    )
                                  : null,
                              color: isEnabled ? null : AppColors.gray200,
                              boxShadow: isEnabled
                                  ? [
                                      BoxShadow(
                                        color: AppColors.blue.withValues(
                                          alpha: 0.25,
                                        ),
                                        blurRadius: 18,
                                        offset: const Offset(0, 8),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                isMobile ? 16 : 18,
                              ),
                              child: Material(
                                color: AppColors.transparent,
                                child: InkWell(
                                  onTap: isEnabled
                                      ? () {
                                          ref
                                              .read(submissionDraftControllerProvider.notifier)
                                              .setUploadedFiles(state.uploadedFiles);
                                          context.push(AppStrings.routeSubmitPreview);
                                        }
                                      : null,
                                  splashColor: AppColors.white.withValues(
                                    alpha: 0.15,
                                  ),
                                  hoverColor: AppColors.white.withValues(
                                    alpha: 0.08,
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      if (isEnabled)
                                        Positioned.fill(
                                          child: ShaderMask(
                                            shaderCallback: (bounds) {
                                              final p = _shimmerAnimation.value;
                                              return LinearGradient(
                                                colors: [
                                                  AppColors.transparent,
                                                  AppColors.white.withValues(
                                                    alpha: 0.28,
                                                  ),
                                                  AppColors.transparent,
                                                ],
                                                stops: const [0.0, 0.5, 1.0],
                                                begin: Alignment(
                                                  -2.0 + 4.0 * p,
                                                  -1,
                                                ),
                                                end: Alignment(
                                                  -1.0 + 4.0 * p,
                                                  1,
                                                ),
                                              ).createShader(bounds);
                                            },
                                            blendMode: BlendMode.srcIn,
                                            child: Container(
                                              color: AppColors.white,
                                            ),
                                          ),
                                        ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            AppStrings.btnContinue,
                                            style: TextStyle(
                                              fontSize: isMobile ? 16 : 18,
                                              fontWeight: FontWeight.w800,
                                              color: isEnabled
                                                  ? AppColors.white
                                                  : AppColors.gray400,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            color: isEnabled
                                                ? AppColors.white
                                                : AppColors.gray400,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 18 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.uploadGoldSurface, AppColors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(isMobile ? 20 : 24),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              AppStrings.uploadStepIndicator,
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
          ),
          SizedBox(height: isMobile ? 14 : 16),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: AppStrings.uploadTitlePrefix,
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: isMobile ? 24 : 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    height: 1.1,
                  ),
                ),
                TextSpan(
                  text: AppStrings.uploadTitleSuffix,
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: isMobile ? 24 : 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isMobile ? 10 : 12),
          Text(
            AppStrings.uploadSubtitle,
            style: TextStyle(
              color: AppColors.gray500,
              fontSize: isMobile ? 13.5 : 15,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuidanceCard(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 14 : 16),
      decoration: BoxDecoration(
        color: AppColors.goldTint,
        borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.16)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.gold,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.uploadGuidelines,
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: isMobile ? 13.5 : 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  AppStrings.uploadGuidelinesDesc,
                  style: TextStyle(
                    color: AppColors.gray500,
                    fontSize: isMobile ? 12.5 : 13.5,
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadZone(
    UploadSourceState state,
    UploadSourceController notifier,
    bool isMobile,
  ) {
    return InkWell(
      onTap: state.isUploading ? null : notifier.pickFiles,
      borderRadius: BorderRadius.circular(isMobile ? 22 : 24),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 18 : 24,
          vertical: isMobile ? 26 : 30,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gold.withValues(alpha: 0.1),
              AppColors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(isMobile ? 22 : 24),
          border: Border.all(color: AppColors.gold, width: 1.8),
          boxShadow: [
            BoxShadow(
              color: AppColors.gold.withValues(alpha: 0.1),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.25),
                ),
              ),
              child: Icon(
                state.isUploading
                    ? Icons.hourglass_top_rounded
                    : Icons.cloud_upload_outlined,
                size: 34,
                color: AppColors.gold,
              ),
            ),
            SizedBox(height: isMobile ? 14 : 16),
            Text(
              state.isUploading ? AppStrings.uploadingFiles : AppStrings.tapToUpload,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 17 : 19,
                fontWeight: FontWeight.w800,
                color: AppColors.gold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.uploadFormatHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.gray400,
                fontSize: isMobile ? 12.5 : 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: isMobile ? 12 : 14),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: const [
                _UploadPill(label: 'Sequential order'),
                _UploadPill(label: 'No mixed formats'),
                _UploadPill(label: 'Fast review'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilesSection(
    UploadSourceState state,
    UploadSourceController notifier,
    bool isMobile,
  ) {
    if (state.uploadedFiles.isEmpty) {
      return Container(
        padding: EdgeInsets.all(isMobile ? 16 : 20),
        decoration: BoxDecoration(
          color: AppColors.gray200.withValues(alpha: 0.28),
          borderRadius: BorderRadius.circular(isMobile ? 18 : 20),
          border: Border.all(color: AppColors.gray200),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.folder_open_rounded,
                color: AppColors.gray400,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.noFilesUploadedYet,
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: isMobile ? 13.5 : 14.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppStrings.addFilesToStart,
                    style: TextStyle(
                      color: AppColors.gray500,
                      fontSize: isMobile ? 12.5 : 13.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppStrings.uploadedFilesTitle,
              style: TextStyle(
                fontSize: isMobile ? 15.5 : 16.5,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.navy.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${state.uploadedFiles.length}',
                style: const TextStyle(
                  color: AppColors.navy,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          itemCount: state.uploadedFiles.length,
          onReorder: notifier.reorderFiles,
          proxyDecorator: (child, index, animation) {
            return Material(
              color: AppColors.transparent,
              child: ScaleTransition(
                scale: Tween<double>(begin: 1, end: 1.02).animate(animation),
                child: child,
              ),
            );
          },
          itemBuilder: (context, index) {
            final file = state.uploadedFiles[index];
            final isPdf = file.toLowerCase().endsWith('.pdf');
            final name = file.split('/').last;

            return Container(
              key: ValueKey(file),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.gray200),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.04),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 14 : 16,
                  vertical: 10,
                ),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isPdf
                        ? AppColors.redAccent.withValues(alpha: 0.1)
                        : AppColors.blueBright.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isPdf ? Icons.picture_as_pdf_rounded : Icons.image_outlined,
                    color: isPdf ? AppColors.redAccent : AppColors.blueBright,
                    size: 24,
                  ),
                ),
                title: Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: isMobile ? 13.5 : 14.5,
                    color: AppColors.navyDark,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    isPdf ? 'PDF document' : 'Image file',
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 12.5,
                      color: AppColors.gray500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ReorderableDragStartListener(
                      index: index,
                      child: Icon(
                        Icons.drag_indicator_rounded,
                        color: AppColors.gray400,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.redAccent,
                      ),
                      onPressed: () => notifier.removeFile(index),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0.0)],
            stops: const [0.0, 1.0],
          ),
        ),
      ),
    );
  }
}

class _UploadPill extends StatelessWidget {
  final String label;

  const _UploadPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.18)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.navy,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

