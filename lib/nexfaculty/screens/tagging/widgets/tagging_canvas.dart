import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

import 'package:flutter/foundation.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../controller/tagging_controller.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../upload_source/controller/upload_source_controller.dart';
import '../../../theme/app_colors.dart';
import '../../../services/pdf_rasterizer.dart';

class TaggingCanvas extends ConsumerStatefulWidget {
  const TaggingCanvas({super.key});

  @override
  ConsumerState<TaggingCanvas> createState() => _TaggingCanvasState();
}

class _TaggingCanvasState extends ConsumerState<TaggingCanvas> {
  final Map<int, GlobalKey> _imageKeys = {};
  final ScrollController _scrollController = ScrollController();
  final Set<int> _rasterizingPages = {};
  bool _isProgrammaticScroll = false;
  bool _isScrollingFromList = false;

  // Local drawing state for cross-page selection
  Offset? _globalDragStart;
  Offset? _globalDragCurrent;
  bool _isDrawing = false;
  double _dragStartScrollOffset = 0.0;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (!_scrollController.hasClients) return;
    if (_isProgrammaticScroll) {
      print('scrollListener: programmatic scroll, skipping');
      return;
    }

    final draft = ref.read(submissionDraftControllerProvider);
    if (draft.uploadedFiles.isEmpty) return;

    final totalPages = ref.read(pdfPageCountProvider).value ?? 0;
    if (totalPages == 0) return;

    final containerWidth = MediaQuery.of(context).size.width - 480;
    final offset = _scrollController.offset;
    final newIndex = _getPageIndexFromOffset(offset, totalPages, containerWidth);
    
    print('scrollListener: offset=$offset, computed newIndex=$newIndex, current tag index=${ref.read(taggingControllerProvider).currentPageIndex}');

    if (newIndex != ref.read(taggingControllerProvider).currentPageIndex) {
      print('scrollListener: setting pageIndex to $newIndex');
      _isScrollingFromList = true;
      ref.read(taggingControllerProvider.notifier).setPageIndex(newIndex);
      _isScrollingFromList = false;
    }
  }

  @override
  void dispose() {
    _stopAutoScroll();
    _scrollController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!_isDrawing || _globalDragCurrent == null || !_scrollController.hasClients) {
        _stopAutoScroll();
        return;
      }

      final RenderBox? box = context.findRenderObject() as RenderBox?;
      if (box == null) return;

      final Offset localPos = box.globalToLocal(_globalDragCurrent!);
      final double height = box.size.height;

      const double threshold = 60.0;
      const double maxSpeed = 15.0;

      double scrollDelta = 0.0;

      if (localPos.dy < threshold) {
        // Dragging near/above the top edge
        final double ratio = ((threshold - localPos.dy) / threshold).clamp(0.0, 2.0);
        scrollDelta = -maxSpeed * ratio;
      } else if (localPos.dy > height - threshold) {
        // Dragging near/below the bottom edge
        final double ratio = ((localPos.dy - (height - threshold)) / threshold).clamp(0.0, 2.0);
        scrollDelta = maxSpeed * ratio;
      }

      if (scrollDelta != 0.0) {
        final double newOffset = (_scrollController.offset + scrollDelta).clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        );
        if (newOffset != _scrollController.offset) {
          _scrollController.jumpTo(newOffset);
          setState(() {});
        }
      }
    });
  }

  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  void _onPanStart(DragStartDetails details, int index) {
    setState(() {
      _isDrawing = true;
      _globalDragStart = details.globalPosition;
      _globalDragCurrent = details.globalPosition;
      _dragStartScrollOffset = _scrollController.hasClients ? _scrollController.offset : 0.0;
    });
    _startAutoScroll();
  }

  void _onPanUpdate(DragUpdateDetails details, int index) {
    setState(() {
      _globalDragCurrent = details.globalPosition;
    });
  }

  void _onPanEnd(DragEndDetails details, int index) {
    _stopAutoScroll();
    if (!_isDrawing || _globalDragStart == null || _globalDragCurrent == null) {
      setState(() {
        _isDrawing = false;
        _globalDragStart = null;
        _globalDragCurrent = null;
      });
      return;
    }

    final totalPages = ref.read(pdfPageCountProvider).value ?? 0;
    final Map<int, Rect> intersectedPages = {};

    for (int i = 0; i < totalPages; i++) {
      final rect = _getLocalDrawingRect(i);
      if (rect != null && rect.width > 10 && rect.height > 10) {
        intersectedPages[i] = rect;
      }
    }

    if (intersectedPages.isEmpty) {
      setState(() {
        _isDrawing = false;
        _globalDragStart = null;
        _globalDragCurrent = null;
      });
      return;
    }

    _showMetadataSelection(intersectedPages);
  }

  void _onPanCancel(int index) {
    _stopAutoScroll();
    setState(() {
      _isDrawing = false;
      _globalDragStart = null;
      _globalDragCurrent = null;
    });
  }

  Rect? _getLocalDrawingRect(int index) {
    if (!_isDrawing || _globalDragStart == null || _globalDragCurrent == null) {
      return null;
    }
    final imageKey = _imageKeys[index];
    if (imageKey == null || imageKey.currentContext == null) return null;

    final RenderBox box = imageKey.currentContext!.findRenderObject() as RenderBox;
    final Size pageSize = box.size;

    final double scrollDelta = _scrollController.hasClients ? (_scrollController.offset - _dragStartScrollOffset) : 0.0;
    final Offset adjustedStart = _globalDragStart! - Offset(0, scrollDelta);

    final Offset localStart = box.globalToLocal(adjustedStart);
    final Offset localCurrent = box.globalToLocal(_globalDragCurrent!);

    final Rect localRect = Rect.fromPoints(localStart, localCurrent);
    final Rect pageRect = Rect.fromLTWH(0, 0, pageSize.width, pageSize.height);

    if (localRect.overlaps(pageRect)) {
      return Rect.fromLTRB(
        localRect.left.clamp(0.0, pageSize.width),
        localRect.top.clamp(0.0, pageSize.height),
        localRect.right.clamp(0.0, pageSize.width),
        localRect.bottom.clamp(0.0, pageSize.height),
      );
    }
    return null;
  }

  CoordinateRegion _normalizeRectForPage(Rect rect, Size containerSize, int pageIdx) {
    final state = ref.read(taggingControllerProvider);
    final imageSize = state.imageSizes[pageIdx] ?? state.imageSizes[0];
    if (imageSize == null || imageSize.width == 0 || imageSize.height == 0) {
      return CoordinateRegion(
        x: (rect.left / containerSize.width).clamp(0, 1),
        y: (rect.top / containerSize.height).clamp(0, 1),
        width: (rect.width / containerSize.width).clamp(0, 1),
        height: (rect.height / containerSize.height).clamp(0, 1),
      );
    }

    final double scaleX = containerSize.width / imageSize.width;
    final double scaleY = containerSize.height / imageSize.height;
    final double scale = scaleX < scaleY ? scaleX : scaleY;

    final Size renderedSize = Size(imageSize.width * scale, imageSize.height * scale);
    final Offset renderedOffset = Offset(
      (containerSize.width - renderedSize.width) / 2,
      (containerSize.height - renderedSize.height) / 2,
    );

    final Rect relative = rect.shift(-renderedOffset);

    return CoordinateRegion(
      x: (relative.left / renderedSize.width).clamp(0.0, 1.0),
      y: (relative.top / renderedSize.height).clamp(0.0, 1.0),
      width: (relative.width / renderedSize.width).clamp(0.0, 1.0),
      height: (relative.height / renderedSize.height).clamp(0.0, 1.0),
    );
  }

  bool _checkOverlapForPage(CoordinateRegion newRegion, List<TagRegion> existingTags, MetadataType type, int pageIdx) {
    if (type == MetadataType.ignoreArea) return false;

    final newRect = Rect.fromLTWH(newRegion.x, newRegion.y, newRegion.width, newRegion.height);
    final draft = ref.read(submissionDraftControllerProvider);
    final currentPath = draft.uploadedFiles.isNotEmpty
        ? (draft.uploadedFiles.first.toLowerCase().endsWith('.pdf')
            ? draft.uploadedFiles.first
            : draft.uploadedFiles[pageIdx])
        : '';
    
    for (final tag in existingTags) {
      if (tag.type == MetadataType.ignoreArea.name) continue;
      if (tag.source.filePath != currentPath) continue;

      final isPdf = draft.uploadedFiles.isNotEmpty && draft.uploadedFiles.first.toLowerCase().endsWith('.pdf');
      if (isPdf && tag.source.pageNumber != pageIdx + 1) continue;
      
      final existingRect = Rect.fromLTWH(tag.region.x, tag.region.y, tag.region.width, tag.region.height);
      if (newRect.overlaps(existingRect)) {
        return true;
      }
    }
    return false;
  }

  void _showMetadataSelection(Map<int, Rect> intersectedPages) {
    final draft = ref.read(submissionDraftControllerProvider);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => _MetadataSelectorDialog(
        questionType: draft.questionType ?? QuestionType.singleOption,
        existingTags: draft.tags,
        optionCount: draft.optionCount,
        onSelect: (type) async {
          final draftNotifier = ref.read(
            submissionDraftControllerProvider.notifier,
          );
          final draft = ref.read(submissionDraftControllerProvider);

          bool hasOverlapError = false;
          bool hasUniquenessError = false;
          String errorMessage = '';

          final List<MapEntry<int, CoordinateRegion>> normalizedRegions = [];

          // 1. Uniqueness Checks across existing tags
          if (type == MetadataType.questionArea) {
            if (draft.tags.any(
              (t) => t.type == MetadataType.questionArea.name,
            )) {
              hasUniquenessError = true;
              errorMessage = 'Error: Only one Question Area allowed.';
            }
          }

          if (type == MetadataType.solutionArea) {
            if (draft.tags.any(
              (t) => t.type == MetadataType.solutionArea.name,
            )) {
              hasUniquenessError = true;
              errorMessage = 'Error: Only one Solution Area allowed.';
            }
          }

          String? customTypeName;
          if (type == MetadataType.optionArea) {
            // Dismiss metadata selector dialog
            Navigator.pop(dialogContext);

            // Find already used option letters
            final usedLetters = draft.tags
                .where((t) => t.type.startsWith('${MetadataType.optionArea.name}_'))
                .map((t) => t.type.split('_').last)
                .toSet();

            final selectedLetter = await showDialog<String>(
              context: context,
              barrierDismissible: false,
              builder: (letterDialogContext) {
                final letters = List.generate(draft.optionCount, (index) => String.fromCharCode(65 + index))
                    .where((letter) => !usedLetters.contains(letter))
                    .toList();
                return AlertDialog(
                  title: const Text('Select Option Letter'),
                  content: Column(
                     mainAxisSize: MainAxisSize.min,
                     children: letters.map((letter) {
                       return ListTile(
                         leading: const Icon(Icons.abc_rounded, color: AppColors.orange),
                         title: Text('Option $letter'),
                         onTap: () => Navigator.pop(letterDialogContext, letter),
                       );
                     }).toList(),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(letterDialogContext),
                      child: const Text('Cancel'),
                    ),
                  ],
                );
              },
            );

            if (!mounted) return;

            if (selectedLetter == null) {
              setState(() {
                _isDrawing = false;
                _globalDragStart = null;
                _globalDragCurrent = null;
              });
              return;
            }
            customTypeName = '${MetadataType.optionArea.name}_$selectedLetter';
          } else {
            // Dismiss metadata selector dialog for non-option types
            Navigator.pop(dialogContext);
          }

          final isPdf = draft.uploadedFiles.isNotEmpty && draft.uploadedFiles.first.toLowerCase().endsWith('.pdf');

          // Check overlap error on all pages before adding
          for (final entry in intersectedPages.entries) {
            final pageIdx = entry.key;
            final rect = entry.value;
            final imageKey = _imageKeys[pageIdx]!;
            final RenderBox box = imageKey.currentContext!.findRenderObject() as RenderBox;

            final normalized = _normalizeRectForPage(rect, box.size, pageIdx);
            if (_checkOverlapForPage(normalized, draft.tags, type, pageIdx)) {
              hasOverlapError = true;
              errorMessage = 'Error: Regions cannot overlap (except Ignore Areas).';
              break;
            }
            normalizedRegions.add(MapEntry(pageIdx, normalized));
          }

          if (hasUniquenessError || hasOverlapError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: AppColors.redAccent,
              ),
            );
            setState(() {
              _isDrawing = false;
              _globalDragStart = null;
              _globalDragCurrent = null;
            });
            return;
          }

          // If no errors, add all regions
          final tagId = DateTime.now().millisecondsSinceEpoch.toString();
          for (final entry in normalizedRegions) {
            final pageIdx = entry.key;
            final normalized = entry.value;
            final currentPath = isPdf ? draft.uploadedFiles.first : draft.uploadedFiles[pageIdx];

            draftNotifier.addTag(
              type,
              normalized,
              SourceReference(
                filePath: currentPath,
                pageNumber: pageIdx + 1,
              ),
              customTypeName: customTypeName,
              id: tagId,
            );
          }

          setState(() {
            _isDrawing = false;
            _globalDragStart = null;
            _globalDragCurrent = null;
          });
        },
        onCancel: () {
          setState(() {
            _isDrawing = false;
            _globalDragStart = null;
            _globalDragCurrent = null;
          });
          Navigator.pop(dialogContext);
        },
      ),
    );
  }

  double _getPageOffset(int targetIndex, double containerWidth) {
    double offset = 0;
    final state = ref.read(taggingControllerProvider);
    final pageWidth = (containerWidth - 80).clamp(300.0, 800.0);
    final margin = 16.h * 2;

    for (int i = 0; i < targetIndex; i++) {
      final size = state.imageSizes[i] ?? state.imageSizes[0];
      final aspect = size != null ? size.width / size.height : 0.707;
      final pageHeight = pageWidth / aspect;
      offset += pageHeight + margin;
    }
    return offset;
  }

  int _getPageIndexFromOffset(double scrollOffset, int totalPages, double containerWidth) {
    double accumulatedOffset = 0;
    final state = ref.read(taggingControllerProvider);
    final pageWidth = (containerWidth - 80).clamp(300.0, 800.0);
    final margin = 16.h * 2;

    for (int i = 0; i < totalPages; i++) {
      final size = state.imageSizes[i] ?? state.imageSizes[0];
      final aspect = size != null ? size.width / size.height : 0.707;
      final pageHeight = pageWidth / aspect + margin;

      if (scrollOffset < accumulatedOffset + pageHeight / 2) {
        return i;
      }
      accumulatedOffset += pageHeight;
    }
    return totalPages - 1;
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(submissionDraftControllerProvider);
    final pageCountAsync = ref.watch(pdfPageCountProvider);

    if (draft.uploadedFiles.isEmpty) {
      return const Center(child: Text('No files to tag'));
    }

    final isPdf = draft.uploadedFiles.isNotEmpty && draft.uploadedFiles.first.toLowerCase().endsWith('.pdf');

    // Scroll to active page when changed externally (e.g. from thumbnails sidebar)
    ref.listen<int>(
      taggingControllerProvider.select((s) => s.currentPageIndex),
      (previous, next) {
        print('ref.listen(currentPageIndex): previous=$previous, next=$next, _isScrollingFromList=$_isScrollingFromList');
        if (_scrollController.hasClients && !_isScrollingFromList) {
          final totalPages = ref.read(pdfPageCountProvider).value ?? 0;
          if (totalPages == 0) return;

          final containerWidth = MediaQuery.of(context).size.width - 480;
          final offset = _getPageOffset(next, containerWidth);
          print('ref.listen(currentPageIndex): scrolling to offset=$offset for page=$next');

          _isProgrammaticScroll = true;
          _scrollController.animateTo(
            offset,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          ).then((_) {
            print('ref.listen(currentPageIndex): scroll to offset=$offset finished');
            _isProgrammaticScroll = false;
          });
        }
      },
    );

    return Container(
      color: AppColors.gray200,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final containerWidth = constraints.maxWidth;
          return pageCountAsync.when(
            data: (totalPages) {
              return ListView.builder(
                controller: _scrollController,
                itemCount: totalPages,
                padding: EdgeInsets.symmetric(vertical: 24.h),
                itemBuilder: (context, index) {
                  return _buildPageItem(index, totalPages, containerWidth, isPdf);
                },
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.blueBright),
            ),
            error: (e, _) => Center(
              child: Text(
                'Error: $e',
                style: const TextStyle(color: AppColors.redAccent),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPageItem(int index, int totalPages, double containerWidth, bool isPdf) {
    final draft = ref.watch(submissionDraftControllerProvider);
    final state = ref.watch(taggingControllerProvider);
    final currentPath = isPdf ? draft.uploadedFiles.first : draft.uploadedFiles[index];
    final webCache = ref.watch(webFileCacheProvider);
    final rasterCache = ref.watch(rasterCacheProvider);
    final rasterKey = '${currentPath}_$index';

    // Page image size
    final imageSize = state.imageSizes[index] ?? state.imageSizes[0];
    // Aspect ratio
    final double aspect = imageSize != null ? imageSize.width / imageSize.height : 0.707;

    // Page width is constrained to 800 max but fits containerWidth (minus padding)
    final double pageWidth = (containerWidth - 80).clamp(300.0, 800.0);
    final double pageHeight = pageWidth / aspect;

    final imageKey = _imageKeys.putIfAbsent(index, () => GlobalKey());

    // Trigger rasterization if needed (web + PDF + not yet cached)
    if (kIsWeb && isPdf && !rasterCache.containsKey(rasterKey) && !_rasterizingPages.contains(index) && webCache.containsKey(currentPath)) {
      _rasterizingPages.add(index);
      rasterizePdfPage(webCache[currentPath]!, index).then((bytes) {
        if (bytes != null && mounted) {
          ref.read(rasterCacheProvider.notifier).update((s) => {...s, rasterKey: bytes});
          ref.read(taggingControllerProvider.notifier).updateImageSize(
            index, currentPath,
            bytes: bytes,
          );
        }
        _rasterizingPages.remove(index);
      });
    }

    Widget pageWidget;
    if (isPdf) {
      if (kIsWeb) {
        if (rasterCache.containsKey(rasterKey)) {
          pageWidget = Image.memory(
            rasterCache[rasterKey]!,
            key: imageKey,
            fit: BoxFit.contain,
            frameBuilder: (ctx, child, frame, _) {
              if (frame != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(taggingControllerProvider.notifier)
                      .updateImageSize(index, currentPath, bytes: rasterCache[rasterKey]!);
                });
              }
              return child;
            },
          );
        } else {
          pageWidget = const Center(child: CircularProgressIndicator());
        }
      } else {
        pageWidget = IgnorePointer(
          child: SfPdfViewer.file(
            File(currentPath),
            key: imageKey,
            initialPageNumber: index + 1,
            pageLayoutMode: PdfPageLayoutMode.single,
            canShowScrollHead: false,
            canShowScrollStatus: false,
            enableDoubleTapZooming: false,
            onDocumentLoaded: (details) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final pageSize = details.document.pages.count > 0
                    ? details.document.pages[index].size
                    : const Size(800, 1131);
                ref.read(taggingControllerProvider.notifier)
                    .updateImageSize(index, currentPath, knownSize: pageSize);
              });
            },
          ),
        );
      }
    } else {
      if (kIsWeb) {
        if (webCache.containsKey(currentPath)) {
          pageWidget = Image.memory(
            webCache[currentPath]!,
            key: imageKey,
            fit: BoxFit.contain,
            frameBuilder: (ctx, child, frame, _) {
              if (frame != null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(taggingControllerProvider.notifier)
                      .updateImageSize(index, currentPath, bytes: webCache[currentPath]!);
                });
              }
              return child;
            },
          );
        } else {
          pageWidget = const Center(child: CircularProgressIndicator());
        }
      } else {
        pageWidget = Image.file(
          File(currentPath),
          key: imageKey,
          fit: BoxFit.contain,
          frameBuilder: (context, child, frame, _) {
            if (frame != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref.read(taggingControllerProvider.notifier)
                    .updateImageSize(index, currentPath);
              });
            }
            return child;
          },
        );
      }
    }

    final isSelected = state.currentPageIndex == index;

    return Center(
      child: Container(
        width: pageWidth,
        height: pageHeight,
        margin: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
            if (isSelected)
              BoxShadow(
                color: AppColors.blueBright.withValues(alpha: 0.25),
                blurRadius: 15,
                spreadRadius: 2,
              ),
          ],
          border: Border.all(
            color: isSelected ? AppColors.blueBright : AppColors.transparent,
            width: 2.r,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: GestureDetector(
            onPanStart: (d) => _onPanStart(d, index),
            onPanUpdate: (d) => _onPanUpdate(d, index),
            onPanEnd: (d) => _onPanEnd(d, index),
            onPanCancel: () => _onPanCancel(index),
            child: Stack(
              children: [
                Positioned.fill(child: pageWidget),
                // Existing Tags for this specific page
                ...draft.tags
                    .where((t) => t.source.filePath == currentPath && (isPdf ? t.source.pageNumber == index + 1 : true))
                    .map((tag) {
                      return _buildTagOverlay(tag, index);
                    }),
                // Current Drawing Box for this specific page
                if (_getLocalDrawingRect(index) != null)
                  Positioned.fromRect(
                    rect: _getLocalDrawingRect(index)!,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.blueBright.withValues(alpha: 0.2),
                        border: Border.all(
                          color: AppColors.blueBright,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                // Page indicator watermark
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      'Page ${index + 1} of $totalPages',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTagOverlay(TagRegion tag, int index) {
    final state = ref.read(taggingControllerProvider);
    final imageSize = state.imageSizes[index] ?? state.imageSizes[0];
    final imageKey = _imageKeys[index];
    if (imageSize == null || imageKey == null || imageKey.currentContext == null) {
      return const SizedBox.shrink();
    }

    final RenderBox box =
        imageKey.currentContext!.findRenderObject() as RenderBox;
    final containerSize = box.size;

    // Recalculate rendered image size and offset (BoxFit.contain)
    final double scaleX = containerSize.width / imageSize.width;
    final double scaleY = containerSize.height / imageSize.height;
    final double scale = scaleX < scaleY ? scaleX : scaleY;
    final Size renderedSize = Size(imageSize.width * scale, imageSize.height * scale);
    final Offset renderedOffset = Offset(
      (containerSize.width - renderedSize.width) / 2,
      (containerSize.height - renderedSize.height) / 2,
    );

    // Coordinates are stored as 0-1 normalized -> convert to logical pixels
    final color = _getTagColor(tag.type);

    final draft = ref.read(submissionDraftControllerProvider);
    bool showLabel = true;
    if (tag.id.isNotEmpty) {
      final related = draft.tags.where((t) => t.id == tag.id).toList();
      if (related.length > 1) {
        final minPage = related.map((t) => t.source.pageNumber).reduce((a, b) => a < b ? a : b);
        if (tag.source.pageNumber > minPage) {
          showLabel = false;
        }
      }
    }

    return Positioned(
      left: tag.region.x * renderedSize.width + renderedOffset.dx,
      top: tag.region.y * renderedSize.height + renderedOffset.dy,
      width: tag.region.width * renderedSize.width,
      height: tag.region.height * renderedSize.height,
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          border: Border.all(color: color, width: 2),
        ),
        child: Stack(
          children: [
            if (showLabel)
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  color: color,
                  child: Text(
                    tag.type.contains('_')
                        ? 'OPTION ${tag.type.split('_')[1]}'
                        : tag.type.replaceAll('Area', '').toUpperCase(),
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 8.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getTagColor(String type) {
    if (type.startsWith(MetadataType.optionArea.name)) return AppColors.orange;
    if (type == MetadataType.questionArea.name) return AppColors.red;
    if (type == MetadataType.correctAnswerArea.name) return AppColors.green;
    if (type == MetadataType.numericalAnswerArea.name) return AppColors.green;
    if (type == MetadataType.solutionArea.name) return AppColors.purple;
    if (type == MetadataType.ignoreArea.name) return AppColors.gray500;
    return AppColors.blueBright;
  }
}

class _MetadataSelectorDialog extends StatelessWidget {
  const _MetadataSelectorDialog({
    required this.questionType,
    required this.existingTags,
    required this.optionCount,
    required this.onSelect,
    required this.onCancel,
  });

  final QuestionType questionType;
  final List<TagRegion> existingTags;
  final int optionCount;
  final ValueChanged<MetadataType> onSelect;
  final VoidCallback onCancel;

  // These types can only be tagged once across the whole question
  static const _singleUseTypes = {
    MetadataType.questionArea,
    MetadataType.solutionArea,
  };

  @override
  Widget build(BuildContext context) {
    // Collect already-used single-use type names
    final usedTypeNames = existingTags.map((t) => t.type).toSet();

    // Find already used option letters
    final taggedOptions = existingTags
        .where((t) => t.type.startsWith('${MetadataType.optionArea.name}_'))
        .map((t) => t.type.split('_').last)
        .toSet();
    final allOptionsTagged = taggedOptions.length >= optionCount;

    final filteredTypes = MetadataType.values.where((type) {
      // Correct answer tagging is removed; only selection is used.
      if (type == MetadataType.correctAnswerArea ||
          type == MetadataType.numericalAnswerArea) {
        return false;
      }
      // Remove question-type-incompatible entries
      if (questionType == QuestionType.numerical) {
        if (type == MetadataType.optionArea) {
          return false;
        }
      }
      // Hide single-use types that have already been tagged
      if (_singleUseTypes.contains(type) && usedTypeNames.contains(type.name)) {
        return false;
      }
      // Hide optionArea once all options (A, B, C, D...) have been tagged
      if (type == MetadataType.optionArea && allOptionsTagged) {
        return false;
      }
      return true;
    }).toList();

    return AlertDialog(
      title: const Text('Assign Metadata'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: filteredTypes.map((type) {
          return ListTile(
            leading: Icon(
              Icons.label_important_outline,
              color: _getTagColor(type.name),
            ),
            title: Text(type.displayName),
            onTap: () => onSelect(type),
          );
        }).toList(),
      ),
      actions: [TextButton(onPressed: onCancel, child: const Text('Cancel'))],
    );
  }

  Color _getTagColor(String type) {
    if (type.startsWith(MetadataType.optionArea.name)) return AppColors.orange;
    if (type == MetadataType.questionArea.name) return AppColors.red;
    if (type == MetadataType.correctAnswerArea.name) return AppColors.green;
    if (type == MetadataType.numericalAnswerArea.name) return AppColors.green;
    if (type == MetadataType.solutionArea.name) return AppColors.purple;
    if (type == MetadataType.ignoreArea.name) return AppColors.gray500;
    return AppColors.blueBright;
  }
}
