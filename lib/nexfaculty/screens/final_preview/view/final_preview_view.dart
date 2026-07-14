import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../../controllers/question_workflow_controller.dart';
import '../../tagging/controller/tagging_controller.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../../../services/processing_service.dart';
import '../../../services/file_saver/file_saver.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../models/submission_draft.dart';

class FinalPreviewScreen extends ConsumerWidget {
  const FinalPreviewScreen({super.key});

  String _getStableUuid(String tagId) {
    return const Uuid().v5('6ba7b811-9dad-11d1-80b4-00c04fd430c8', 'nexfaculty://tag/$tagId');
  }

  String _getTagDisplayName(String type) {
    if (type.startsWith(MetadataType.optionArea.name)) {
      final suffix = type.contains('_') ? ' ${type.split('_')[1]}' : '';
      return 'Option Area$suffix';
    }
    if (type == MetadataType.questionArea.name) return 'Question Area';
    if (type == MetadataType.correctAnswerArea.name) return 'Correct Answer Area';
    if (type == MetadataType.numericalAnswerArea.name) return 'Numerical Answer Area';
    if (type == MetadataType.solutionArea.name) return 'Solution Area';
    if (type == MetadataType.ignoreArea.name) return 'Ignore Area';
    return type.replaceAll('Area', '').toUpperCase();
  }

  Widget _buildRightAnswerSection(SubmissionDraft draft) {
    final String answerText;
    if (draft.questionType == QuestionType.numerical) {
      answerText = draft.numericalCorrectAnswer.trim().isEmpty
          ? 'Not set'
          : draft.numericalCorrectAnswer;
    } else {
      final sorted = List<String>.from(draft.mcqCorrectAnswers)..sort();
      answerText = sorted.isEmpty ? 'Not set' : sorted.join(', ');
    }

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
                answerText,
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

  Widget _buildMergedCropWidget(WidgetRef ref, List<TagRegion> regions, double maxWidth) {
    // Sort regions by pageNumber to keep them in reading order
    final sortedRegions = List<TagRegion>.from(regions)
      ..sort((a, b) => a.source.pageNumber.compareTo(b.source.pageNumber));

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.gray300, width: 1.5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.5.r),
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
                height: 100.h,
                color: AppColors.gray200,
                child: const Center(
                  child: Icon(Icons.broken_image, color: AppColors.gray500, size: 36),
                ),
              );
            }
            
            final x = tag.region.x;
            final y = tag.region.y;
            final w = tag.region.width.clamp(0.001, 1.0);
            final h = tag.region.height.clamp(0.001, 1.0);
            
            final double aspect = w / h;
            double renderHeight = maxWidth / aspect;

            // Limit minimum height to avoid extremely thin crops being invisible
            const double minHeight = 50.0;
            if (renderHeight < minHeight) {
              renderHeight = minHeight;
            }

            return SizedBox(
              width: maxWidth,
              height: renderHeight,
              child: Stack(
                children: [
                  Positioned(
                    left: -x * (maxWidth / w),
                    top: -y * (renderHeight / h),
                    width: maxWidth / w,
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
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(submissionDraftControllerProvider);

    // Group tags by their unique ID (since a selection can cross multiple pages)
    final Map<String, List<TagRegion>> groupedTags = {};
    for (final tag in draft.tags) {
      groupedTags.putIfAbsent(tag.id, () => []).add(tag);
    }

    final taggingState = ref.watch(taggingControllerProvider);
    final imageSizes = taggingState.imageSizes;

    // 1. Generate formatted JSON Payload matching screenshot
    final artifactsList = groupedTags.entries.map((entry) {
      final tagId = entry.key;
      final regions = entry.value;
      final baseUuidStr = _getStableUuid(tagId);

      final bool isOption = regions.first.type.startsWith(MetadataType.optionArea.name) && regions.first.type.contains('_');
      final String? optionLetter = isOption ? regions.first.type.split('_').last : null;

      if (regions.length == 1) {
        final tag = regions.first;
        final pageIdx = tag.source.pageNumber - 1;
        final originalSize = imageSizes[pageIdx];
        final hasOriginalSize = originalSize != null && originalSize.width > 0 && originalSize.height > 0;

        return {
          'artifactId': baseUuidStr,
          'artifactType': tag.type,
          if (optionLetter != null) 'optionLetter': optionLetter,
          'sourceRegionId': baseUuidStr,
          'fileReference': 'processed/page_${tag.source.pageNumber}.png',
          'pageNumber': tag.source.pageNumber,
          'isMerged': false,
          'coordinates': {
            'x_normalized': double.parse(tag.region.x.toStringAsFixed(4)),
            'y_normalized': double.parse(tag.region.y.toStringAsFixed(4)),
            'width_normalized': double.parse(tag.region.width.toStringAsFixed(4)),
            'height_normalized': double.parse(tag.region.height.toStringAsFixed(4)),
            if (hasOriginalSize) ...{
              'x_pixel': (tag.region.x * originalSize.width).round(),
              'y_pixel': (tag.region.y * originalSize.height).round(),
              'width_pixel': (tag.region.width * originalSize.width).round(),
              'height_pixel': (tag.region.height * originalSize.height).round(),
            }
          }
        };
      } else {
        // Sort regions by pageNumber to keep them in reading order
        final sortedRegions = List<TagRegion>.from(regions)
          ..sort((a, b) => a.source.pageNumber.compareTo(b.source.pageNumber));

        return {
          'artifactId': baseUuidStr,
          'artifactType': sortedRegions.first.type,
          if (optionLetter != null) 'optionLetter': optionLetter,
          'sourceRegionId': baseUuidStr,
          'fileReference': 'processed/$baseUuidStr.png',
          'isMerged': true,
          'pages': sortedRegions.map((r) => r.source.pageNumber).toList(),
          'coordinates': {
            'x_normalized': 0.0,
            'y_normalized': 0.0,
            'width_normalized': 1.0,
            'height_normalized': 1.0,
          },
          'segments': sortedRegions.map((tag) {
            final pageIdx = tag.source.pageNumber - 1;
            final originalSize = imageSizes[pageIdx];
            final hasOriginalSize = originalSize != null && originalSize.width > 0 && originalSize.height > 0;

            return {
              'pageNumber': tag.source.pageNumber,
              'coordinates': {
                'x_normalized': double.parse(tag.region.x.toStringAsFixed(4)),
                'y_normalized': double.parse(tag.region.y.toStringAsFixed(4)),
                'width_normalized': double.parse(tag.region.width.toStringAsFixed(4)),
                'height_normalized': double.parse(tag.region.height.toStringAsFixed(4)),
                if (hasOriginalSize) ...{
                  'x_pixel': (tag.region.x * originalSize.width).round(),
                  'y_pixel': (tag.region.y * originalSize.height).round(),
                  'width_pixel': (tag.region.width * originalSize.width).round(),
                  'height_pixel': (tag.region.height * originalSize.height).round(),
                }
              }
            };
          }).toList(),
        };
      }
    }).toList();

    final String answerVal;
    if (draft.questionType == QuestionType.numerical) {
      answerVal = draft.numericalCorrectAnswer;
    } else {
      final sorted = List<String>.from(draft.mcqCorrectAnswers)..sort();
      answerVal = sorted.join(', ');
    }

    final jsonPayload = {
      'questionType': draft.questionType?.name ?? 'unknown',
      'correctAnswer': answerVal,
      'metadata': {
        'subject': draft.subject ?? '',
        'standard': draft.standard ?? '',
        'exam': draft.exam ?? '',
        'difficultyLevel': draft.difficultyLevel,
        'chapter': draft.chapter,
        'concept': draft.concept,
        'topic': draft.topic,
      },
      'processedArtifacts': artifactsList,
    };
    final jsonString = const JsonEncoder.withIndent('  ').convert(jsonPayload);

    return Scaffold(
      backgroundColor: AppColors.greenSurface,
      appBar: AppBar(
        backgroundColor: AppColors.greenHeader,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          AppStrings.finalTaggedPreview,
          style: TextStyle(
            color: AppColors.greenInk,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 32.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.processedOutputTitle,
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w900,
                        color: AppColors.greenText,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      AppStrings.processedOutputSubtitle,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Processed Crops
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildRightAnswerSection(draft),
                              ...groupedTags.entries.map((entry) {
                                final regions = entry.value;
                                final firstTag = regions.first;
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 28.h),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getTagDisplayName(firstTag.type),
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.greenInk,
                                        ),
                                      ),
                                      SizedBox(height: 12.h),
                                      Text(
                                        regions.length == 1
                                            ? '${AppStrings.processedImageCropPrefix}${firstTag.source.pageNumber}'
                                            : 'Merged crop from source pages ${regions.map((r) => r.source.pageNumber).join(', ')}',
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color: AppColors.black54,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      LayoutBuilder(
                                        builder: (context, constraints) {
                                          return Align(
                                            alignment: Alignment.centerLeft,
                                            child: _buildMergedCropWidget(ref, regions, constraints.maxWidth),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                        
                        SizedBox(width: 40.w),
                        
                        // Right Column: JSON Preview
                        Expanded(
                          flex: 5,
                          child: Stack(
                            children: [
                              Container(
                                height: 600.h,
                                width: double.infinity,
                                padding: EdgeInsets.all(24.r),
                                decoration: BoxDecoration(
                                  color: AppColors.greenPanel,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: AppColors.gray200, width: 1.5),
                                ),
                                child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  child: SelectableText(
                                    jsonString,
                                    style: TextStyle(
                                      fontFamily: 'Courier',
                                      fontSize: 13.sp,
                                      height: 1.4,
                                      color: AppColors.black87,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12.r,
                                right: 12.r,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.white.withValues(alpha: 0.8),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.copy_rounded, size: 16, color: AppColors.black54),
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: jsonString));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(AppStrings.payloadCopied),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    tooltip: AppStrings.copyPayloadTooltip,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Action Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 24.h),
              color: AppColors.greenSurface,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () => context.pop(),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      side: BorderSide(color: AppColors.gray300, width: 1.5),
                    ),
                    child: Text(
                      AppStrings.btnBackToTagging,
                      style: TextStyle(
                        color: AppColors.black87,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: draft.hasRequiredTags ? () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => const Center(
                          child: Card(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(height: 16),
                                  Text(
                                    AppStrings.processingTaggedAreas,
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    AppStrings.processingDesc,
                                    style: TextStyle(fontSize: 12, color: AppColors.gray500),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );

                      try {
                        final savedPath = await saveFilesToDownloads(
                          draft: draft,
                          jsonPayload: jsonPayload,
                          rasterCache: ref.read(rasterCacheProvider),
                          webCache: ref.read(webFileCacheProvider),
                        );

                        final summary = await ProcessingService.processSubmission(draft);
                        await ref.read(questionWorkflowControllerProvider.notifier).addQuestion(summary);

                        if (context.mounted) {
                          Navigator.pop(context); // Close loading dialog
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${AppStrings.successProcessed}. Saved to: $savedPath'),
                              backgroundColor: AppColors.green,
                              duration: const Duration(seconds: 5),
                            ),
                          );
                          ref.read(submissionDraftControllerProvider.notifier).clearDraft();
                          context.go(AppStrings.routeHome);
                        }
                      } catch (e) {
                        if (context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.red),
                          );
                        }
                      }
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greenHeader,
                      foregroundColor: AppColors.greenButton,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      disabledBackgroundColor: AppColors.gray200,
                      disabledForegroundColor: AppColors.gray400,
                    ),
                    child: Text(
                      AppStrings.finalSubmit,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
