import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../controllers/submission_draft_controller.dart';
import '../../../models/submission_draft.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../../../widgets/web_pdf_viewer.dart';

class UploadedPreviewScreen extends ConsumerStatefulWidget {
  const UploadedPreviewScreen({super.key});

  @override
  ConsumerState<UploadedPreviewScreen> createState() => _UploadedPreviewScreenState();
}

class _UploadedPreviewScreenState extends ConsumerState<UploadedPreviewScreen>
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
    final draft = ref.watch(submissionDraftControllerProvider);
    final webCache = ref.watch(webFileCacheProvider);
    final isMobile = AppScreen.width < 600;

    return Scaffold(
      backgroundColor: AppColors.backgroundAlt,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,
        centerTitle: false,
        iconTheme: const IconThemeData(color: AppColors.navy),
        title: Text(
          AppStrings.previewTitle,
          style: TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            fontSize: isMobile ? 18 : 20,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(
              right: isMobile ? 12 : 18,
              top: 8,
              bottom: 8,
            ),
            child: AnimatedBuilder(
              animation: _shimmerAnimation,
              builder: (context, child) {
                final isEnabled = draft.uploadedFiles.isNotEmpty;
                return Container(
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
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
                                alpha: 0.2,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Material(
                      color: AppColors.transparent,
                      child: InkWell(
                        onTap: isEnabled
                            ? () => context.push(AppStrings.routeSubmitTagging)
                            : null,
                        splashColor: AppColors.white.withValues(
                          alpha: 0.15,
                        ),
                        hoverColor: AppColors.white.withValues(
                          alpha: 0.08,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 14 : 18,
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
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.style_rounded,
                                    size: 16,
                                    color: isEnabled
                                        ? AppColors.white
                                        : AppColors.gray400,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    isMobile
                                        ? AppStrings.btnTagging
                                        : AppStrings.btnProceedToTagging,
                                    style: TextStyle(
                                      fontSize: isMobile ? 12.5 : 14,
                                      fontWeight: FontWeight.w800,
                                      color: isEnabled
                                          ? AppColors.white
                                          : AppColors.gray400,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            top: -80,
            right: -60,
            child: _PreviewGlow(
              color: AppColors.gold.withValues(alpha: 0.12),
              size: isMobile ? 180 : 260,
            ),
          ),
          Positioned(
            left: -70,
            top: 120,
            child: _PreviewGlow(
              color: AppColors.blueBright.withValues(alpha: 0.08),
              size: isMobile ? 160 : 220,
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 16 : 24,
              isMobile ? 16 : 24,
              isMobile ? 16 : 24,
              isMobile ? 24 : 32,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 980),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHero(context, draft, isMobile),
                    SizedBox(height: isMobile ? 16 : 22),
                    if (draft.uploadedFiles.isEmpty)
                      _buildEmptyState(isMobile)
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: draft.uploadedFiles.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: isMobile ? 18 : 24),
                        itemBuilder: (context, index) {
                          final filePath = draft.uploadedFiles[index];
                          final isPdf = filePath.toLowerCase().endsWith('.pdf');
                          final fileName = filePath.split('/').last;

                          return _PreviewDocumentCard(
                            index: index,
                            fileName: fileName,
                            isPdf: isPdf,
                            filePath: filePath,
                            webCache: webCache,
                            isMobile: isMobile,
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(
    BuildContext context,
    SubmissionDraft draft,
    bool isMobile,
  ) {
    final fileCount = draft.uploadedFiles.length;

    return Container(
      padding: EdgeInsets.all(isMobile ? 18 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.white, AppColors.backgroundAlt],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.blueBright.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.remove_red_eye_outlined,
                  color: AppColors.blueBright,
                ),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.previewUploadedContent,
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: isMobile ? 22 : 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.6,
                        height: 1.05,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppStrings.previewUploadedContentDesc,
                      style: TextStyle(
                        color: AppColors.gray500,
                        fontSize: isMobile ? 13.5 : 15,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 14 : 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StatChip(
                icon: Icons.insert_drive_file_outlined,
                label: '$fileCount files',
                color: AppColors.blueBright,
              ),
              _StatChip(
                icon: Icons.zoom_in_rounded,
                label: AppStrings.pinchToZoom,
                color: AppColors.gold,
              ),
              _StatChip(
                icon: Icons.sort_by_alpha_rounded,
                label: AppStrings.orderedPreview,
                color: AppColors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.gray100,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.inbox_rounded,
              color: AppColors.gray400,
              size: 34,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            AppStrings.noFilesUploadedYet,
            style: TextStyle(
              color: AppColors.navy,
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.goBackToAddFiles,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.gray500,
              fontSize: isMobile ? 13.5 : 14.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewDocumentCard extends StatelessWidget {
  final int index;
  final String fileName;
  final bool isPdf;
  final String filePath;
  final Map<String, Uint8List> webCache;
  final bool isMobile;

  const _PreviewDocumentCard({
    required this.index,
    required this.fileName,
    required this.isPdf,
    required this.filePath,
    required this.webCache,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final previewHeight = isMobile ? 420.0 : 700.0;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isMobile ? 22 : 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 14 : 18,
                vertical: isMobile ? 12 : 14,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.gray50, AppColors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border(
                  bottom: BorderSide(color: AppColors.gray200),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isPdf
                          ? AppColors.redAccent.withValues(alpha: 0.1)
                          : AppColors.blueBright.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isPdf ? Icons.picture_as_pdf_rounded : Icons.image_rounded,
                      color: isPdf ? AppColors.redAccent : AppColors.blueBright,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'File ${index + 1}',
                          style: TextStyle(
                            color: AppColors.gray500,
                            fontSize: isMobile ? 11.5 : 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          fileName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.navy,
                            fontSize: isMobile ? 13.5 : 14.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _FileBadge(
                    label: isPdf ? 'PDF' : 'IMAGE',
                    color: isPdf ? AppColors.redAccent : AppColors.blueBright,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: previewHeight,
              width: double.infinity,
              child: Container(
                color: AppColors.gray100,
                child: ClipRRect(
                  child: isPdf
                      ? (kIsWeb
                          ? (webCache.containsKey(filePath)
                              ? WebPdfViewer(bytes: webCache[filePath]!)
                              : const Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.gold,
                                  ),
                                ))
                          : SfPdfViewer.file(File(filePath)))
                      : InteractiveViewer(
                          maxScale: 5.0,
                          minScale: 1.0,
                          child: kIsWeb
                              ? (webCache.containsKey(filePath)
                                  ? Image.memory(
                                      webCache[filePath]!,
                                      fit: BoxFit.contain,
                                      width: double.infinity,
                                    )
                                  : const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.gold,
                                      ),
                                    ))
                              : Image.file(
                                  File(filePath),
                                  fit: BoxFit.contain,
                                  width: double.infinity,
                                ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewGlow extends StatelessWidget {
  final Color color;
  final double size;

  const _PreviewGlow({
    required this.color,
    required this.size,
  });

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

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _FileBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _FileBadge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
