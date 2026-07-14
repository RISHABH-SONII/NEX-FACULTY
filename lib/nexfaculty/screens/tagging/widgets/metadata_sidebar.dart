import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';
import '../../../controllers/submission_draft_controller.dart';
import '../../../models/submission_draft.dart';
import '../../../theme/app_colors.dart';
import '../controller/tagging_controller.dart';

class MetadataSidebar extends ConsumerWidget {
  const MetadataSidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(submissionDraftControllerProvider);
    final notifier = ref.read(submissionDraftControllerProvider.notifier);
    final taggingState = ref.watch(taggingControllerProvider);

    // Group draft.tags by id
    final Map<String, List<TagRegion>> groupedTags = {};
    for (final tag in draft.tags) {
      if (tag.id.isNotEmpty) {
        groupedTags.putIfAbsent(tag.id, () => []).add(tag);
      }
    }

    final List<List<TagRegion>> displayGroups = [];
    final Set<String> processedGroups = {};
    for (final tag in draft.tags) {
      if (tag.id.isNotEmpty) {
        if (!processedGroups.contains(tag.id)) {
          processedGroups.add(tag.id);
          displayGroups.add(groupedTags[tag.id]!);
        }
      } else {
        displayGroups.add([tag]);
      }
    }

    return Container(
      width: 320.w,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(left: BorderSide(color: AppColors.gray200)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader('QUESTION PROPERTIES'),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              children: [
                _buildPropertyRow(
                  'Question Type',
                  draft.questionType?.displayName ?? 'Not Selected',
                  Icons.quiz_outlined,
                ),
                SizedBox(height: 12.h),
                if (draft.questionType != QuestionType.numerical)
                  _buildPropertyRow(
                    'Option Count',
                    draft.optionCount.toString(),
                    Icons.format_list_numbered_rounded,
                  ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.gray200),
          _buildHeader('TAGGED REGIONS (${displayGroups.length})'),
          Expanded(
            child: ListView.builder(
              itemCount: displayGroups.length,
              itemBuilder: (context, index) {
                final group = displayGroups[index];
                return _TagListItem(
                  tags: group,
                  imageSizes: taggingState.imageSizes,
                  onDelete: () => notifier.removeTag(group.first.id),
                );
              },
            ),
          ),
          const Divider(height: 1, color: AppColors.gray200),
          _AnswerPanel(draft: draft, notifier: notifier),
        ],
      ),
    );
  }

  Widget _buildHeader(String title) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: AppColors.gray100,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.gray600,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildPropertyRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18.r, color: AppColors.gray400),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10.sp, color: AppColors.gray400)),
            Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.navy)),
          ],
        ),
      ],
    );
  }
}

class _TagListItem extends StatelessWidget {
  const _TagListItem({
    required this.tags,
    required this.imageSizes,
    required this.onDelete,
  });

  final List<TagRegion> tags;
  final Map<int, Size?> imageSizes;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final firstTag = tags.first;
    final color = _getTagColor(firstTag.type);
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.gray100)),
      ),
      child: Row(
        children: [
          Container(
            width: 32.r,
            height: 32.r,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Icon(Icons.layers_outlined, color: color, size: 18.r),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  firstTag.type.contains('_')
                      ? 'OPTION ${firstTag.type.split('_')[1]}'
                      : firstTag.type.replaceAll('Area', '').toUpperCase(),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navy,
                  ),
                ),
                Text(
                  _getCoordinatesText(),
                  style: TextStyle(fontSize: 10.sp, color: AppColors.gray400),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, size: 20.r, color: AppColors.gray400),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }

  String _getCoordinatesText() {
    if (tags.isEmpty) return '';

    // Sort tags by pageNumber
    final sorted = List<TagRegion>.from(tags)..sort((a, b) => a.source.pageNumber.compareTo(b.source.pageNumber));

    // Page range text
    final String pageRangeText;
    if (sorted.length == 1) {
      pageRangeText = 'Page ${sorted.first.source.pageNumber}';
    } else {
      final minPage = sorted.first.source.pageNumber;
      final maxPage = sorted.last.source.pageNumber;
      if (minPage == maxPage) {
        pageRangeText = 'Page $minPage';
      } else {
        pageRangeText = 'Page $minPage-$maxPage';
      }
    }

    final List<String> boxesText = [];
    for (final tag in sorted) {
      final pageIdx = tag.source.pageNumber - 1;
      final originalSize = imageSizes[pageIdx];
      if (originalSize == null || originalSize.width == 0 || originalSize.height == 0) {
        final leftPct = (tag.region.x * 100).toStringAsFixed(0);
        final topPct = (tag.region.y * 100).toStringAsFixed(0);
        final wPct = (tag.region.width * 100).toStringAsFixed(0);
        final hPct = (tag.region.height * 100).toStringAsFixed(0);
        boxesText.add('[$leftPct%, $topPct%, $wPct%, $hPct%]');
      } else {
        final left = (tag.region.x * originalSize.width).round();
        final top = (tag.region.y * originalSize.height).round();
        final width = (tag.region.width * originalSize.width).round();
        final height = (tag.region.height * originalSize.height).round();
        boxesText.add('[$left, $top, $width, $height]');
      }
    }

    return '$pageRangeText \u2022 Box: ${boxesText.join(' + ')}';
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

class _AnswerPanel extends ConsumerWidget {
  const _AnswerPanel({required this.draft, required this.notifier});
  final SubmissionDraft draft;
  final SubmissionDraftController notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (draft.questionType == null) {
      return const SizedBox.shrink();
    }
    final isNumerical = draft.questionType == QuestionType.numerical;

    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isNumerical ? 'NUMERICAL ANSWER *' : 'MCQ RIGHT ANSWER',
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.gray600,
              letterSpacing: 1.1,
            ),
          ),
          SizedBox(height: 12.h),
          if (isNumerical)
            _NumericalInputWidget(draft: draft, notifier: notifier)
          else
            _McqInputWidget(draft: draft, notifier: notifier),
        ],
      ),
    );
  }
}

class _NumericalInputWidget extends StatefulWidget {
  const _NumericalInputWidget({required this.draft, required this.notifier});
  final SubmissionDraft draft;
  final SubmissionDraftController notifier;

  @override
  State<_NumericalInputWidget> createState() => _NumericalInputWidgetState();
}

class _NumericalInputWidgetState extends State<_NumericalInputWidget> {
  late final TextEditingController _controller;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.draft.numericalCorrectAnswer);
    _validate(widget.draft.numericalCorrectAnswer);
  }

  @override
  void didUpdateWidget(covariant _NumericalInputWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.draft.numericalCorrectAnswer != oldWidget.draft.numericalCorrectAnswer) {
      if (_controller.text != widget.draft.numericalCorrectAnswer) {
        _controller.text = widget.draft.numericalCorrectAnswer;
      }
      _validate(widget.draft.numericalCorrectAnswer);
    }
  }

  void _validate(String value) {
    if (value.trim().isEmpty) {
      setState(() {
        _errorText = 'Answer cannot be blank or just space.';
      });
    } else {
      setState(() {
        _errorText = null;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: _errorText != null ? AppColors.red : AppColors.blueBright,
              width: 1.5,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            children: [
              Text(
                'Answer',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.navy,
                  fontSize: 13.sp,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                width: 1,
                height: 20.h,
                color: AppColors.gray300,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Type numerical answer',
                    hintStyle: TextStyle(color: AppColors.gray400, fontSize: 13.sp),
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                  ),
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.navy,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (val) {
                    _validate(val);
                    widget.notifier.updateNumericalCorrectAnswer(val);
                  },
                ),
              ),
            ],
          ),
        ),
        if (_errorText != null) ...[
          SizedBox(height: 6.h),
          Text(
            _errorText!,
            style: TextStyle(
              color: AppColors.red,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

class _McqInputWidget extends StatefulWidget {
  const _McqInputWidget({required this.draft, required this.notifier});
  final SubmissionDraft draft;
  final SubmissionDraftController notifier;

  @override
  State<_McqInputWidget> createState() => _McqInputWidgetState();
}

class _McqInputWidgetState extends State<_McqInputWidget> {
  String _selectedLetter = 'A';

  @override
  void initState() {
    super.initState();
    _selectedLetter = 'A';
  }

  @override
  Widget build(BuildContext context) {
    final letters = List.generate(widget.draft.optionCount, (index) => String.fromCharCode(65 + index));
    if (!letters.contains(_selectedLetter) && letters.isNotEmpty) {
      _selectedLetter = letters.first;
    }

    final currentAnswers = widget.draft.mcqCorrectAnswers;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Available Answer
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Available Answer',
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gray400,
                ),
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    icon: Icon(Icons.chevron_left, size: 24.r, color: AppColors.navy),
                    onPressed: letters.isEmpty ? null : () {
                      final idx = letters.indexOf(_selectedLetter);
                      setState(() {
                        _selectedLetter = letters[(idx - 1 + letters.length) % letters.length];
                      });
                    },
                  ),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      decoration: BoxDecoration(
                        color: AppColors.gray100,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        _selectedLetter,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    icon: Icon(Icons.chevron_right, size: 24.r, color: AppColors.navy),
                    onPressed: letters.isEmpty ? null : () {
                      final idx = letters.indexOf(_selectedLetter);
                      setState(() {
                        _selectedLetter = letters[(idx + 1) % letters.length];
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              ElevatedButton.icon(
                onPressed: letters.isEmpty ? null : () {
                  if (widget.draft.questionType == QuestionType.singleOption) {
                    widget.notifier.updateMcqCorrectAnswers([_selectedLetter]);
                  } else {
                    if (!currentAnswers.contains(_selectedLetter)) {
                      widget.notifier.updateMcqCorrectAnswers([...currentAnswers, _selectedLetter]);
                    }
                  }
                },
                icon: Icon(Icons.add, size: 14.r),
                label: Text(
                  'Add as Answer',
                  style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE2F9EC),
                  foregroundColor: AppColors.greenDark,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 16.w),
        // Right Column: Right Answer
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Right Answer',
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gray400,
                ),
              ),
              SizedBox(height: 6.h),
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppColors.gray100,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  currentAnswers.isEmpty ? 'None' : (List<String>.from(currentAnswers)..sort()).join(', '),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: currentAnswers.isEmpty ? AppColors.gray400 : AppColors.navy,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              TextButton.icon(
                onPressed: currentAnswers.isEmpty ? null : () {
                  widget.notifier.updateMcqCorrectAnswers([]);
                },
                icon: Icon(Icons.delete_outline, size: 14.r),
                label: Text(
                  'Delete Option',
                  style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.red,
                  disabledForegroundColor: AppColors.gray400,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
