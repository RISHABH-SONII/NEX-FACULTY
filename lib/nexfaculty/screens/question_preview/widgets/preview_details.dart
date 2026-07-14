import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

import '../../../screens/tagging/controller/tagging_controller.dart';
import '../../../screens/upload_source/controller/upload_source_controller.dart';
import '../../../theme/app_colors.dart';

class PreviewDetails extends ConsumerWidget {
  const PreviewDetails({super.key, required this.question});
  final dynamic question;


  Widget _buildMergedCrop(WidgetRef ref, List<TagRegion> regions) {
    // Sort regions by pageNumber to keep them in reading order
    final sortedRegions = List<TagRegion>.from(regions)
      ..sort((a, b) => a.source.pageNumber.compareTo(b.source.pageNumber));

    return LayoutBuilder(builder: (context, constraints) {
      final double renderWidth = constraints.maxWidth;

      return ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.gray200, width: 1.5),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: sortedRegions.map((tag) {
              final isPdf = tag.source.filePath.toLowerCase().endsWith('.pdf');
              final rasterCache = ref.watch(rasterCacheProvider);
              final webCache = ref.watch(webFileCacheProvider);
              final rasterKey = '${tag.source.filePath}_${tag.source.pageNumber - 1}';

              Widget? imageWidget;
              if (kIsWeb) {
                if (isPdf && rasterCache.containsKey(rasterKey)) {
                  imageWidget = Image.memory(rasterCache[rasterKey]!, fit: BoxFit.fill);
                } else if (webCache.containsKey(tag.source.filePath)) {
                  imageWidget = Image.memory(webCache[tag.source.filePath]!, fit: BoxFit.fill);
                }
              } else {
                if (isPdf && rasterCache.containsKey(rasterKey)) {
                  imageWidget = Image.memory(rasterCache[rasterKey]!, fit: BoxFit.fill);
                } else if (!isPdf) {
                  imageWidget = Image.file(File(tag.source.filePath), fit: BoxFit.fill);
                }
              }

              if (imageWidget == null) {
                return Container(
                  height: 120.h,
                  color: AppColors.gray100,
                  child: const Center(
                    child: Icon(Icons.image_not_supported_outlined, color: AppColors.gray500),
                  ),
                );
              }

              final x = tag.region.x;
              final y = tag.region.y;
              final w = tag.region.width.clamp(0.001, 1.0);
              final h = tag.region.height.clamp(0.001, 1.0);

              final double aspect = w / h;
              double renderHeight = renderWidth / aspect;

              // Adjust if too thin
              const double minHeight = 50.0;
              if (renderHeight < minHeight) {
                renderHeight = minHeight;
              }

              return SizedBox(
                width: renderWidth,
                height: renderHeight,
                child: Stack(
                  children: [
                    Positioned(
                      left: -x * (renderWidth / w),
                      top: -y * (renderHeight / h),
                      width: renderWidth / w,
                      height: renderHeight / h,
                      child: imageWidget,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      );
    });
  }


  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.navy,
      ),
    );
  }


  Widget _optionLabel(String letter) {
    return Container(
      width: 32.r,
      height: 32.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.navy.withValues(alpha: 0.08),
        shape: BoxShape.circle,
      ),
      child: Text(
        letter,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.navy,
        ),
      ),
    );
  }

  Widget _buildRightAnswerSection(String answerText) {
    final displayAnswer = answerText.isEmpty ? 'Not set' : answerText;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 32.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.green.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.green.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.green.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline_rounded,
              color: AppColors.greenDark,
              size: 24,
            ),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'RIGHT ANSWER',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.greenDark,
                  letterSpacing: 1.0,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                displayAnswer,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<TagRegion> tags =
        (question.tags as List?)?.cast<TagRegion>() ?? [];

    final String answerVal = (question.answerText ?? '').toString().trim();

    // Group tags by type
    final questionTags =
        tags.where((t) => t.type == MetadataType.questionArea.name).toList();
    final optionTags = tags
        .where((t) => t.type.startsWith(MetadataType.optionArea.name))
        .toList();
    final answerTags = tags
        .where((t) =>
            t.type == MetadataType.correctAnswerArea.name ||
            t.type == MetadataType.numericalAnswerArea.name)
        .toList();
    final solutionTags =
        tags.where((t) => t.type == MetadataType.solutionArea.name).toList();

    // Group question tags by tag ID (selection ID)
    final Map<String, List<TagRegion>> groupedQuestion = {};
    for (final tag in questionTags) {
      groupedQuestion.putIfAbsent(tag.id, () => []).add(tag);
    }

    // Group option tags by their option letter (e.g. A, B, C, D)
    final Map<String, List<TagRegion>> groupedOptions = {};
    for (final tag in optionTags) {
      final letter = tag.type.split('_').last;
      groupedOptions.putIfAbsent(letter, () => []).add(tag);
    }
    final sortedLetters = groupedOptions.keys.toList()..sort();

    // Group answer tags by tag ID
    final Map<String, List<TagRegion>> groupedAnswer = {};
    for (final tag in answerTags) {
      groupedAnswer.putIfAbsent(tag.id, () => []).add(tag);
    }

    // Group solution tags by tag ID
    final Map<String, List<TagRegion>> groupedSolution = {};
    for (final tag in solutionTags) {
      groupedSolution.putIfAbsent(tag.id, () => []).add(tag);
    }

    final bool isNumerical =
        question.questionType == QuestionType.numerical;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRightAnswerSection(answerVal),
        Row(
          children: [
            _InfoChip(label: question.subject ?? '', color: AppColors.blueBright),
            SizedBox(width: 12.w),
            _InfoChip(label: question.exam ?? '', color: AppColors.gold),
            SizedBox(width: 12.w),
            _InfoChip(label: question.standard ?? '', color: AppColors.navy),
          ],
        ),

        SizedBox(height: 40.h),

        _sectionTitle('Question Area'),
        SizedBox(height: 12.h),
        if (questionTags.isEmpty)
          _EmptyRegionPlaceholder(label: 'No question area tagged')
        else
          ...groupedQuestion.values.map((regions) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _buildMergedCrop(ref, regions),
              )),

        if (!isNumerical && optionTags.isNotEmpty) ...[
          SizedBox(height: 36.h),
          _sectionTitle('Options'),
          SizedBox(height: 12.h),
          ...sortedLetters.map((letter) {
            final regions = groupedOptions[letter]!;
            return Container(
              margin: EdgeInsets.only(bottom: 16.h),
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.gray200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _optionLabel(letter),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildMergedCrop(ref, regions),
                  ),
                ],
              ),
            );
          }),
        ],

        if (answerTags.isNotEmpty) ...[
          SizedBox(height: 36.h),
          _sectionTitle(isNumerical ? 'Numerical Answer Area' : 'Correct Answer Area'),
          SizedBox(height: 12.h),
          ...groupedAnswer.values.map((regions) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _buildMergedCrop(ref, regions),
              )),
        ],

        if (solutionTags.isNotEmpty) ...[
          SizedBox(height: 36.h),
          _sectionTitle('Detailed Solution'),
          SizedBox(height: 12.h),
          ...groupedSolution.values.map((regions) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: _buildMergedCrop(ref, regions),
              )),
        ],

        if (tags.isEmpty)
          const _EmptyRegionPlaceholder(
            label: 'No tagged regions found for this question.',
          ),

        SizedBox(height: 40.h),
      ],
    );
  }
}


class _EmptyRegionPlaceholder extends StatelessWidget {
  const _EmptyRegionPlaceholder({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.gray200),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: AppColors.gray400, size: 20),
          const SizedBox(width: 10),
          Text(label,
              style: TextStyle(color: AppColors.gray500, fontSize: 13)),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

