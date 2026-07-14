import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/models.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../theme/app_colors.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../../../services/pdf_rasterizer.dart';

final _sourceRasterCacheProvider = StateProvider<Map<String, Uint8List>>((ref) => {});

class _SourcePageItem {
  final String filePath;
  final int pageNumber;

  _SourcePageItem({required this.filePath, required this.pageNumber});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _SourcePageItem &&
          runtimeType == other.runtimeType &&
          filePath == other.filePath &&
          pageNumber == other.pageNumber;

  @override
  int get hashCode => filePath.hashCode ^ pageNumber.hashCode;
}

class SourceImageList extends ConsumerStatefulWidget {
  const SourceImageList({super.key, required this.question});
  final dynamic question;

  @override
  ConsumerState<SourceImageList> createState() => _SourceImageListState();
}

class _SourceImageListState extends ConsumerState<SourceImageList> {
  final Set<String> _rasterizingPaths = {};

  @override
  Widget build(BuildContext context) {
    final List<TagRegion> tags =
        (widget.question.tags as List?)?.cast<TagRegion>() ?? [];

    final List<_SourcePageItem> pageItems = [];
    final Set<String> seen = {};
    for (final tag in tags) {
      final isPdf = tag.source.filePath.toLowerCase().endsWith('.pdf');
      final pageNum = isPdf ? tag.source.pageNumber : 1;
      final key = '${tag.source.filePath}_$pageNum';
      if (!seen.contains(key)) {
        seen.add(key);
        pageItems.add(_SourcePageItem(filePath: tag.source.filePath, pageNumber: pageNum));
      }
    }

    pageItems.sort((a, b) {
      final fileCompare = a.filePath.compareTo(b.filePath);
      if (fileCompare != 0) return fileCompare;
      return a.pageNumber.compareTo(b.pageNumber);
    });

    final webCache = ref.watch(webFileCacheProvider);
    final rasterCache = ref.watch(_sourceRasterCacheProvider);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(left: BorderSide(color: AppColors.gray200)),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.r),
            color: AppColors.gray100,
            child: const Text('SOURCE DOCUMENTS', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.gray600)),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(24.r),
              itemCount: pageItems.length,
              itemBuilder: (context, index) {
                final item = pageItems[index];
                final path = item.filePath;
                final isPdf = path.toLowerCase().endsWith('.pdf');

                // Trigger PDF rasterization if needed on Web
                final rasterKey = '${path}_${item.pageNumber - 1}';
                if (kIsWeb && isPdf && webCache.containsKey(path) &&
                    !rasterCache.containsKey(rasterKey) && !_rasterizingPaths.contains(rasterKey)) {
                  _rasterizingPaths.add(rasterKey);
                  rasterizePdfPage(webCache[path]!, item.pageNumber - 1).then((bytes) {
                    if (bytes != null && mounted) {
                      ref.read(_sourceRasterCacheProvider.notifier).update((s) => {...s, rasterKey: bytes});
                    }
                    _rasterizingPaths.remove(rasterKey);
                  });
                }

                final String pageLabel = isPdf ? 'Page ${item.pageNumber}' : 'Page ${index + 1}';

                return Padding(
                  padding: EdgeInsets.only(bottom: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(pageLabel, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: AppColors.gray400)),
                      SizedBox(height: 8.h),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: _buildImage(path, isPdf, item.pageNumber, webCache, rasterCache),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(
    String path,
    bool isPdf,
    int pageNumber,
    Map<String, dynamic> webCache,
    Map<String, Uint8List> rasterCache,
  ) {
    if (path.startsWith('assets/')) {
      if (isPdf) {
        return AspectRatio(
          aspectRatio: 0.707,
          child: IgnorePointer(
            child: SfPdfViewer.asset(
              path,
              initialPageNumber: pageNumber,
              pageLayoutMode: PdfPageLayoutMode.single,
              canShowScrollHead: false,
              canShowScrollStatus: false,
              enableDoubleTapZooming: false,
            ),
          ),
        );
      }
      return Image.asset(path, fit: BoxFit.fitWidth);
    }

    if (kIsWeb) {
      if (isPdf) {
        final rasterKey = '${path}_${pageNumber - 1}';
        if (rasterCache.containsKey(rasterKey)) {
          return Image.memory(rasterCache[rasterKey]!, fit: BoxFit.fitWidth);
        }
        return Container(
          height: 200.h,
          color: AppColors.gray100,
          child: const Center(child: CircularProgressIndicator()),
        );
      } else {
        if (webCache.containsKey(path)) {
          return Image.memory(webCache[path]!, fit: BoxFit.fitWidth);
        }
        return Container(
          height: 200.h,
          color: AppColors.gray100,
          child: const Center(child: Icon(Icons.broken_image_outlined, color: AppColors.gray400)),
        );
      }
    }

    if (isPdf) {
      return AspectRatio(
        aspectRatio: 0.707,
        child: IgnorePointer(
          child: SfPdfViewer.file(
            File(path),
            initialPageNumber: pageNumber,
            pageLayoutMode: PdfPageLayoutMode.single,
            canShowScrollHead: false,
            canShowScrollStatus: false,
            enableDoubleTapZooming: false,
          ),
        ),
      );
    }

    return Image.file(
      File(path),
      fit: BoxFit.fitWidth,
    );
  }
}
