import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/foundation.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../controller/tagging_controller.dart';
import '../../../theme/app_colors.dart';

class ThumbnailSidebar extends ConsumerWidget {
  const ThumbnailSidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(submissionDraftControllerProvider);
    final state = ref.watch(taggingControllerProvider);
    final notifier = ref.read(taggingControllerProvider.notifier);
    final webCache = ref.watch(webFileCacheProvider);
    final rasterCache = ref.watch(rasterCacheProvider);

    final isPdf = draft.uploadedFiles.isNotEmpty &&
        draft.uploadedFiles.first.toLowerCase().endsWith('.pdf');

    final pageCountAsync = ref.watch(pdfPageCountProvider);

    return Container(
      width: 180.w,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(right: BorderSide(color: AppColors.gray200)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Text(
              'PAGES',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.gray400,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Expanded(
            child: pageCountAsync.when(
              data: (totalPages) {
                return ListView.builder(
                  itemCount: totalPages,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  itemBuilder: (context, index) {
                    final isSelected = state.currentPageIndex == index;
                    final String? filePath = draft.uploadedFiles.isNotEmpty
                        ? draft.uploadedFiles.first
                        : null;

                    Widget thumbnailWidget;

                    if (isPdf && filePath != null) {
                      final rasterKey = '${filePath}_$index';
                      if (rasterCache.containsKey(rasterKey)) {
                        thumbnailWidget = Image.memory(
                          rasterCache[rasterKey]!,
                          fit: BoxFit.cover,
                        );
                      } else {
                        thumbnailWidget = Container(
                          color: AppColors.gray100,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.picture_as_pdf_rounded,
                                size: 36.r,
                                color: AppColors.redAccent,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'PDF Page ${index + 1}',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: AppColors.gray500,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    } else {
                      // Image files list
                      final imagePath = (draft.uploadedFiles.length > index)
                          ? draft.uploadedFiles[index]
                          : null;
                      if (imagePath == null) {
                        thumbnailWidget = Container(
                          color: AppColors.gray100,
                          child: Icon(
                            Icons.broken_image,
                            size: 24.r,
                            color: AppColors.gray400,
                          ),
                        );
                      } else if (kIsWeb) {
                        thumbnailWidget = webCache.containsKey(imagePath)
                            ? Image.memory(webCache[imagePath]!, fit: BoxFit.cover)
                            : Container(
                                color: AppColors.gray100,
                                child: const Center(
                                    child: CircularProgressIndicator()),
                              );
                      } else {
                        thumbnailWidget = Image.file(
                          File(imagePath),
                          fit: BoxFit.cover,
                        );
                      }
                    }

                    return GestureDetector(
                      onTap: () => notifier.setPageIndex(index),
                      child: Container(
                        margin: EdgeInsets.only(bottom: 16.h),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isSelected ? AppColors.blueBright : AppColors.gray200,
                            width: isSelected ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.blueBright.withValues(alpha: 0.1),
                                    blurRadius: 4,
                                  )
                                ]
                              : null,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            AspectRatio(
                              aspectRatio: 0.75,
                              child: thumbnailWidget,
                            ),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(vertical: 4.h),
                              color: isSelected ? AppColors.blueBright : AppColors.gray100,
                              child: Text(
                                'Page ${index + 1}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.gray600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.blueBright),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Text(
                    'Error: $e',
                    style: const TextStyle(color: AppColors.redAccent),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

