import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nexfaculty_contract/enums.dart';

import '../../../controllers/submission_draft_controller.dart';
import '../../../models/submission_draft.dart';
import '../../../providers/service_providers.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../../../theme/app_screen.dart';

class _CategoryColors {
  static const bg = AppColors.bg;
  static const surface = AppColors.surface;
  static const navy = AppColors.blueBright;
  static const navyDark = AppColors.navyDark;
  static const subtle = AppColors.gray500;
  static const border = AppColors.border;
  static const fieldFill = AppColors.fieldFill;
  static const disabledFill = AppColors.disabledFill;
}

class CategorySelectionView extends ConsumerStatefulWidget {
  const CategorySelectionView({super.key});

  @override
  ConsumerState<CategorySelectionView> createState() =>
      _CategorySelectionViewState();
}

class _CategorySelectionViewState extends ConsumerState<CategorySelectionView>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;
  late final TextEditingController _chapterController;
  late final TextEditingController _conceptController;
  late final TextEditingController _topicController;

  late final FocusNode _chapterFocusNode;
  late final FocusNode _topicFocusNode;
  late final FocusNode _conceptFocusNode;

  bool _showChapterSuggestions = false;
  bool _showTopicSuggestions = false;
  bool _showConceptSuggestions = false;

  List<String>? _availableChapters;
  List<String>? _availableTopics;
  List<String>? _availableConcepts;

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

    _chapterController = TextEditingController();
    _conceptController = TextEditingController();
    _topicController = TextEditingController();

    _chapterFocusNode = FocusNode();
    _topicFocusNode = FocusNode();
    _conceptFocusNode = FocusNode();

    _chapterFocusNode.addListener(() {
      if (_chapterFocusNode.hasFocus) {
        setState(() {
          _showChapterSuggestions = true;
          _showTopicSuggestions = false;
          _showConceptSuggestions = false;
        });
      }
    });

    _topicFocusNode.addListener(() {
      if (_topicFocusNode.hasFocus) {
        setState(() {
          _showChapterSuggestions = false;
          _showTopicSuggestions = true;
          _showConceptSuggestions = false;
        });
      }
    });

    _conceptFocusNode.addListener(() {
      if (_conceptFocusNode.hasFocus) {
        setState(() {
          _showChapterSuggestions = false;
          _showTopicSuggestions = false;
          _showConceptSuggestions = true;
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final initialDraft = ref.read(submissionDraftControllerProvider);
        _chapterController.text = initialDraft.chapter;
        _topicController.text = initialDraft.topic;
        _conceptController.text = ''; // concept search input starts empty
      }
    });
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _chapterController.dispose();
    _conceptController.dispose();
    _topicController.dispose();
    _chapterFocusNode.dispose();
    _topicFocusNode.dispose();
    _conceptFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SubmissionDraft>(submissionDraftControllerProvider, (previous, next) {
      if (_chapterController.text != next.chapter) {
        _chapterController.text = next.chapter;
      }
      if (_topicController.text != next.topic) {
        _topicController.text = next.topic;
      }
    });

    final metadataAsync = ref.watch(metadataProvider);
    final draft = ref.watch(submissionDraftControllerProvider);
    final notifier = ref.read(submissionDraftControllerProvider.notifier);

    final isFormValid =
        draft.subject != null &&
        draft.standard != null &&
        draft.exam != null &&
        draft.questionType != null &&
        draft.chapter.trim().isNotEmpty &&
        draft.concept.trim().isNotEmpty &&
        draft.topic.trim().isNotEmpty;
    final isMobile = AppScreen.width < 600;
    final titleSize = isMobile ? 24.0 : 28.sp;
    final subtitleSize = isMobile ? 14.0 : 14.sp;

    return Scaffold(
      backgroundColor: _CategoryColors.bg,
      appBar: AppBar(
        backgroundColor: _CategoryColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,
        toolbarHeight: isMobile ? 58 : null,
        leadingWidth: isMobile ? 52 : 72.w,
        leading: Padding(
          padding: EdgeInsets.only(left: isMobile ? 8 : 16.w),
          child: Center(
            child: Container(
              width: isMobile ? 34 : 38.r,
              height: isMobile ? 34 : 38.r,
              decoration: BoxDecoration(
                color: _CategoryColors.surface,
                borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                border: Border.all(color: _CategoryColors.border),
              ),
              child: IconButton(
                onPressed: () => context.pop(),
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: _CategoryColors.navyDark,
                  size: isMobile ? 18 : 20.r,
                ),
                padding: EdgeInsets.zero,
                tooltip: AppStrings.btnBack,
              ),
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: _CategoryColors.navyDark),
        title: Text(
          AppStrings.newSubmission,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: _CategoryColors.navyDark,
            fontSize: isMobile ? 19 : 20.sp,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.h),
          child: Container(height: 1.h, color: _CategoryColors.border),
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 10 : 24.w,
            vertical: isMobile ? 18 : 40.h,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 16 : 40.r),
              decoration: BoxDecoration(
                color: _CategoryColors.surface,
                borderRadius: BorderRadius.circular(isMobile ? 12 : 20.r),
                border: Border.all(color: _CategoryColors.border, width: 1.3),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.05),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Step 1: ',
                          style: TextStyle(
                            fontSize: titleSize,
                            fontWeight: FontWeight.w900,
                            color: AppColors.gold,
                          ),
                        ),
                        TextSpan(
                          text: AppStrings.stepCategory,
                          style: TextStyle(
                            fontSize: titleSize,
                            fontWeight: FontWeight.w900,
                            color: _CategoryColors.navyDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    AppStrings.categorySelectionSubtitle,
                    style: TextStyle(
                      fontSize: subtitleSize,
                      color: _CategoryColors.subtle,
                      fontWeight: FontWeight.w500,
                      height: 1.45,
                    ),
                  ),
                  SizedBox(height: isMobile ? 28 : 40.h),

                  metadataAsync.when(
                    data: (metadata) {
                      final subjects = metadata['subjects'] ?? const <String>[];
                      final standards =
                          metadata['standards'] ?? const <String>[];
                      final exams = metadata['exams'] ?? const <String>[];

                      _availableChapters ??= List<String>.from(metadata['chapters'] ?? []);
                      _availableTopics ??= List<String>.from(metadata['topics'] ?? []);
                      _availableConcepts ??= List<String>.from(metadata['concepts'] ?? []);

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildDropdown<String>(
                            label: AppStrings.labelSubject,
                            hintText: AppStrings.hintSubject,
                            value: draft.subject,
                            items: subjects,
                            onChanged: (val) =>
                                notifier.updateCategory(subject: val),
                            prefixIcon: Icons.menu_book_rounded,
                          ),
                          SizedBox(height: isMobile ? 18 : 24.h),
                          _buildDropdown<String>(
                            label: AppStrings.labelStandard,
                            hintText: AppStrings.hintStandard,
                            value: draft.standard,
                            items: standards,
                            onChanged: (val) =>
                                notifier.updateCategory(standard: val),
                            prefixIcon: Icons.school_rounded,
                          ),
                          SizedBox(height: isMobile ? 18 : 24.h),
                          _buildDropdown<String>(
                            label: AppStrings.labelExam,
                            hintText: AppStrings.hintExam,
                            value: draft.exam,
                            items: exams,
                            onChanged: (val) =>
                                notifier.updateCategory(exam: val),
                            prefixIcon: Icons.assignment_rounded,
                          ),
                        ],
                      );
                    },
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: CircularProgressIndicator(color: AppColors.gold),
                      ),
                    ),
                    error: (e, _) => Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          'Error loading classifications: $e',
                          style: const TextStyle(color: AppColors.redAccent),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: isMobile ? 18 : 24.h),
                  _buildDropdown<QuestionType>(
                    label: AppStrings.labelQuestionType,
                    hintText: AppStrings.hintQuestionType,
                    value: draft.questionType,
                    items: QuestionType.values,
                    itemLabel: (t) => t.displayName,
                    onChanged: (val) => notifier.updateCategory(type: val),
                    prefixIcon: Icons.help_outline_rounded,
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child:
                        (draft.questionType == QuestionType.singleOption ||
                            draft.questionType == QuestionType.multipleOption)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: isMobile ? 18 : 24.h),
                              _buildOptionIncrementer(
                                draft.optionCount,
                                notifier,
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                  SizedBox(height: isMobile ? 18 : 24.h),
                  _buildDifficultyStepper(draft.difficultyLevel, notifier),
                  SizedBox(height: isMobile ? 18 : 24.h),
                  _buildComboField(
                    label: 'Chapter',
                    hintText: 'Type/Select Chapter...',
                    controller: _chapterController,
                    focusNode: _chapterFocusNode,
                    currentValue: draft.chapter,
                    availableItems: _availableChapters ?? [],
                    onChanged: (val) => notifier.updateCategory(chapter: val),
                    prefixIcon: Icons.collections_bookmark_rounded,
                    addLabel: 'chapter',
                    showSuggestions: _showChapterSuggestions,
                    onShowSuggestionsChanged: (val) => setState(() => _showChapterSuggestions = val),
                  ),
                  SizedBox(height: isMobile ? 18 : 24.h),
                  _buildComboField(
                    label: 'Topic',
                    hintText: 'Type/Select Topic...',
                    controller: _topicController,
                    focusNode: _topicFocusNode,
                    currentValue: draft.topic,
                    availableItems: _availableTopics ?? [],
                    onChanged: (val) => notifier.updateCategory(topic: val),
                    prefixIcon: Icons.topic_rounded,
                    addLabel: 'topic',
                    showSuggestions: _showTopicSuggestions,
                    onShowSuggestionsChanged: (val) => setState(() => _showTopicSuggestions = val),
                  ),
                  SizedBox(height: isMobile ? 18 : 24.h),
                  _buildMultiConceptField(
                    label: 'Concept',
                    hintText: 'Search/Add Concept(s)...',
                    controller: _conceptController,
                    focusNode: _conceptFocusNode,
                    currentValue: draft.concept,
                    availableItems: _availableConcepts ?? [],
                    onChanged: (val) => notifier.updateCategory(concept: val),
                    prefixIcon: Icons.lightbulb_outline_rounded,
                    showSuggestions: _showConceptSuggestions,
                    onShowSuggestionsChanged: (val) => setState(() => _showConceptSuggestions = val),
                  ),
                  SizedBox(height: isMobile ? 34 : 48.h),
                  AnimatedBuilder(
                    animation: _shimmerAnimation,
                    builder: (context, child) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            isMobile ? 12 : 16.r,
                          ),
                          boxShadow: isFormValid
                              ? [
                                  BoxShadow(
                                    color: AppColors.gold.withValues(
                                      alpha: 0.4,
                                    ),
                                    blurRadius: 24,
                                    offset: const Offset(0, 8),
                                    spreadRadius: -2,
                                  ),
                                  BoxShadow(
                                    color: _CategoryColors.navy.withValues(
                                      alpha: 0.12,
                                    ),
                                    blurRadius: 48,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : [],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            isMobile ? 12 : 16.r,
                          ),
                          child: Material(
                            color: AppColors.transparent,
                            child: InkWell(
                              onTap: isFormValid
                                  ? () => context.push(
                                      AppStrings.routeSubmitUpload,
                                    )
                                  : null,
                              splashColor: AppColors.white.withValues(
                                alpha: 0.15,
                              ),
                              highlightColor: AppColors.transparent,
                              child: Container(
                                height: isMobile ? 56 : 64.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: isFormValid
                                      ? const LinearGradient(
                                          colors: [
                                            AppColors.blue,
                                            AppColors.blueHover,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )
                                      : null,
                                  color: isFormValid
                                      ? null
                                      : _CategoryColors.disabledFill,
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    if (isFormValid)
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
                                              end: Alignment(-1.0 + 4.0 * p, 1),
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
                                          AppStrings.continueToUpload,
                                          style: TextStyle(
                                            fontSize: isMobile ? 16 : 18.sp,
                                            fontWeight: FontWeight.w800,
                                            color: isFormValid
                                                ? AppColors.white
                                                : _CategoryColors.subtle,
                                          ),
                                        ),
                                        SizedBox(width: 12.w),
                                        Icon(
                                          Icons.arrow_forward_rounded,
                                          size: isMobile ? 17 : 20.r,
                                          color: isFormValid
                                              ? AppColors.white
                                              : _CategoryColors.subtle,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionIncrementer(
    int currentCount,
    SubmissionDraftController notifier,
  ) {
    final canDecrement = currentCount > 4;
    final canIncrement = currentCount < 6;
    final isMobile = AppScreen.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Number of Options',
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 13.sp,
            fontWeight: FontWeight.w700,
            color: _CategoryColors.navyDark,
          ),
        ),
        SizedBox(height: isMobile ? 8 : 10.h),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 16.w,
            vertical: isMobile ? 10 : 12.h,
          ),
          decoration: BoxDecoration(
            color: _CategoryColors.fieldFill,
            borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
            border: Border.all(color: _CategoryColors.border, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.format_list_bulleted_rounded,
                    color: AppColors.gold,
                    size: isMobile ? 18 : 20.r,
                  ),
                  SizedBox(width: isMobile ? 8 : 12.w),
                  Text(
                    AppStrings.labelOptionsCount,
                    style: TextStyle(
                      fontSize: isMobile ? 15 : 14.sp,
                      color: _CategoryColors.navyDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: canDecrement
                        ? () => notifier.updateOptionCount(currentCount - 1)
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isMobile ? 32 : 36.r,
                      height: isMobile ? 32 : 36.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: canDecrement
                            ? AppColors.gold.withValues(alpha: 0.12)
                            : _CategoryColors.disabledFill,
                        border: Border.all(
                          color: canDecrement
                              ? AppColors.gold.withValues(alpha: 0.32)
                              : _CategoryColors.border,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.remove_rounded,
                        color: canDecrement
                            ? AppColors.gold
                            : _CategoryColors.subtle.withValues(alpha: 0.5),
                        size: isMobile ? 16 : 18.r,
                      ),
                    ),
                  ),
                  SizedBox(width: isMobile ? 10 : 16.w),
                  SizedBox(
                    width: isMobile ? 22 : 24.w,
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                        child: Text(
                          '$currentCount',
                          key: ValueKey<int>(currentCount),
                          style: TextStyle(
                            fontSize: isMobile ? 19 : 18.sp,
                            fontWeight: FontWeight.w800,
                            color: _CategoryColors.navyDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: isMobile ? 10 : 16.w),
                  GestureDetector(
                    onTap: canIncrement
                        ? () => notifier.updateOptionCount(currentCount + 1)
                        : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isMobile ? 32 : 36.r,
                      height: isMobile ? 32 : 36.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: canIncrement
                            ? AppColors.gold.withValues(alpha: 0.12)
                            : _CategoryColors.disabledFill,
                        border: Border.all(
                          color: canIncrement
                              ? AppColors.gold.withValues(alpha: 0.32)
                              : _CategoryColors.border,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.add_rounded,
                        color: canIncrement
                            ? AppColors.gold
                            : _CategoryColors.subtle.withValues(alpha: 0.5),
                        size: isMobile ? 16 : 18.r,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required String hintText,
    required T? value,
    required List<T> items,
    String Function(T)? itemLabel,
    required ValueChanged<T?> onChanged,
    IconData? prefixIcon,
  }) {
    final isMobile = AppScreen.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 13.sp,
            fontWeight: FontWeight.w700,
            color: _CategoryColors.navyDark,
          ),
        ),
        SizedBox(height: isMobile ? 8 : 10.h),
        Theme(
          data: Theme.of(
            context,
          ).copyWith(canvasColor: _CategoryColors.surface),
          child: DropdownButtonFormField<T>(
            initialValue: value,
            dropdownColor: _CategoryColors.surface,
            style: TextStyle(
              color: _CategoryColors.navyDark,
              fontSize: isMobile ? 16 : 14.sp,
              fontWeight: FontWeight.w600,
            ),
            hint: Text(
              hintText,
              style: TextStyle(
                color: _CategoryColors.subtle,
                fontSize: isMobile ? 15 : 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            icon: const Icon(
              Icons.arrow_drop_down_rounded,
              color: _CategoryColors.subtle,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12 : 16.w,
                vertical: isMobile ? 14 : 16.h,
              ),
              prefixIcon: prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(
                        left: isMobile ? 12 : 16.w,
                        right: isMobile ? 10 : 12.w,
                      ),
                      child: Icon(
                        prefixIcon,
                        color: AppColors.gold,
                        size: isMobile ? 18 : 20.r,
                      ),
                    )
                  : null,
              prefixIconConstraints: BoxConstraints(
                minWidth: isMobile ? 36 : 40.w,
                minHeight: isMobile ? 20 : 20.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                borderSide: const BorderSide(color: _CategoryColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                borderSide: const BorderSide(color: _CategoryColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
              ),
              filled: true,
              fillColor: _CategoryColors.fieldFill,
            ),
            items: items
                .map(
                  (i) => DropdownMenuItem(
                    value: i,
                    child: Text(
                      itemLabel != null ? itemLabel(i) : i.toString(),
                      style: TextStyle(
                        fontSize: isMobile ? 16 : 14.sp,
                        color: _CategoryColors.navyDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildDifficultyStepper(
    int difficulty,
    SubmissionDraftController notifier,
  ) {
    final canDecrement = difficulty > 1;
    final canIncrement = difficulty < 5;
    final isMobile = AppScreen.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Difficulty Level',
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 13.sp,
            fontWeight: FontWeight.w700,
            color: _CategoryColors.navyDark,
          ),
        ),
        SizedBox(height: isMobile ? 8 : 10.h),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 16.w,
            vertical: isMobile ? 4 : 6.h,
          ),
          decoration: BoxDecoration(
            color: _CategoryColors.fieldFill,
            borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
            border: Border.all(color: _CategoryColors.border, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: canDecrement
                    ? () => notifier.updateCategory(difficultyLevel: difficulty - 1)
                    : null,
                icon: Icon(
                  Icons.chevron_left_rounded,
                  color: canDecrement
                      ? _CategoryColors.navyDark
                      : _CategoryColors.subtle.withValues(alpha: 0.5),
                  size: isMobile ? 22 : 24.r,
                ),
              ),
              Text(
                '$difficulty',
                style: TextStyle(
                  fontSize: isMobile ? 16 : 14.sp,
                  color: _CategoryColors.navyDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
              IconButton(
                onPressed: canIncrement
                    ? () => notifier.updateCategory(difficultyLevel: difficulty + 1)
                    : null,
                icon: Icon(
                  Icons.chevron_right_rounded,
                  color: canIncrement
                      ? _CategoryColors.navyDark
                      : _CategoryColors.subtle.withValues(alpha: 0.5),
                  size: isMobile ? 22 : 24.r,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComboField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String currentValue,
    required List<String> availableItems,
    required ValueChanged<String> onChanged,
    required IconData prefixIcon,
    required String addLabel,
    required bool showSuggestions,
    required ValueChanged<bool> onShowSuggestionsChanged,
  }) {
    final isMobile = AppScreen.width < 600;

    return TapRegion(
      onTapOutside: (event) {
        if (showSuggestions) {
          focusNode.unfocus();
          onShowSuggestionsChanged(false);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isMobile ? 14.5 : 13.sp,
              fontWeight: FontWeight.w700,
              color: _CategoryColors.navyDark,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 10.h),
          Focus(
            onFocusChange: (hasFocus) {
              setState(() {});
            },
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              onTap: () {
                onShowSuggestionsChanged(true);
              },
              onChanged: (val) {
                onChanged(val);
                setState(() {});
              },
              onFieldSubmitted: (val) {
                final query = val.trim();
                if (query.isNotEmpty) {
                  if (!availableItems.contains(query)) {
                    setState(() {
                      availableItems.add(query);
                    });
                  }
                  onChanged(query);
                }
              },
              style: TextStyle(
                color: _CategoryColors.navyDark,
                fontSize: isMobile ? 16 : 14.sp,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: _CategoryColors.subtle,
                  fontSize: isMobile ? 15 : 13.sp,
                  fontWeight: FontWeight.w500,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16.w,
                  vertical: isMobile ? 14 : 16.h,
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(
                    left: isMobile ? 12 : 16.w,
                    right: isMobile ? 10 : 12.w,
                  ),
                  child: Icon(
                    prefixIcon,
                    color: AppColors.gold,
                    size: isMobile ? 18 : 20.r,
                  ),
                ),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear_rounded,
                          color: _CategoryColors.subtle,
                        ),
                        onPressed: () {
                          controller.clear();
                          onChanged('');
                          setState(() {});
                        },
                      )
                    : IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_down_rounded,
                          color: _CategoryColors.subtle,
                        ),
                        onPressed: () {
                          if (showSuggestions) {
                            focusNode.unfocus();
                            onShowSuggestionsChanged(false);
                          } else {
                            focusNode.requestFocus();
                            onShowSuggestionsChanged(true);
                          }
                        },
                      ),
                prefixIconConstraints: BoxConstraints(
                  minWidth: isMobile ? 36 : 40.w,
                  minHeight: isMobile ? 20 : 20.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: _CategoryColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: _CategoryColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
                ),
                filled: true,
                fillColor: _CategoryColors.fieldFill,
              ),
            ),
          ),
          if (showSuggestions)
            _buildSuggestionsList(
              suggestions: availableItems,
              query: controller.text.trim(),
              onSelected: (newValue) {
                if (!availableItems.contains(newValue)) {
                  setState(() {
                    availableItems.add(newValue);
                  });
                }
                controller.text = newValue;
                onChanged(newValue);
                focusNode.unfocus();
                onShowSuggestionsChanged(false);
              },
              addLabel: addLabel,
            ),
        ],
      ),
    );
  }

  Widget _buildMultiConceptField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String currentValue,
    required List<String> availableItems,
    required ValueChanged<String> onChanged,
    required IconData prefixIcon,
    required bool showSuggestions,
    required ValueChanged<bool> onShowSuggestionsChanged,
  }) {
    final isMobile = AppScreen.width < 600;
    final selectedConcepts = currentValue.isEmpty
        ? <String>[]
        : currentValue.split(',').map((c) => c.trim()).where((c) => c.isNotEmpty).toList();

    return TapRegion(
      onTapOutside: (event) {
        final query = controller.text.trim();
        if (query.isNotEmpty) {
          if (!availableItems.contains(query)) {
            setState(() {
              availableItems.add(query);
            });
          }
          final updatedList = List<String>.from(selectedConcepts);
          if (!updatedList.contains(query)) {
            updatedList.add(query);
            onChanged(updatedList.join(', '));
          }
          controller.clear();
        }
        if (focusNode.hasFocus || showSuggestions) {
          focusNode.unfocus();
          onShowSuggestionsChanged(false);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isMobile ? 14.5 : 13.sp,
              fontWeight: FontWeight.w700,
              color: _CategoryColors.navyDark,
            ),
          ),
          if (selectedConcepts.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: selectedConcepts.map((concept) {
                return Chip(
                  label: Text(
                    concept,
                    style: TextStyle(
                      color: _CategoryColors.navyDark,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                  ),
                  backgroundColor: AppColors.gold.withValues(alpha: 0.12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                    side: BorderSide(color: AppColors.gold.withValues(alpha: 0.32)),
                  ),
                  deleteIcon: Icon(
                    Icons.close_rounded,
                    size: 14.r,
                    color: _CategoryColors.subtle,
                  ),
                  onDeleted: () {
                    final updatedList = List<String>.from(selectedConcepts)..remove(concept);
                    onChanged(updatedList.join(', '));
                  },
                );
              }).toList(),
            ),
          ],
          SizedBox(height: isMobile ? 8 : 10.h),
          Focus(
            onFocusChange: (hasFocus) {
              setState(() {});
            },
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              onTap: () {
                onShowSuggestionsChanged(true);
              },
              onChanged: (val) {
                setState(() {});
              },
              onFieldSubmitted: (val) {
                final query = val.trim();
                if (query.isNotEmpty) {
                  if (!availableItems.contains(query)) {
                    setState(() {
                      availableItems.add(query);
                    });
                  }
                  final updatedList = List<String>.from(selectedConcepts);
                  if (!updatedList.contains(query)) {
                    updatedList.add(query);
                    onChanged(updatedList.join(', '));
                  }
                  controller.clear();
                  setState(() {});
                }
              },
              style: TextStyle(
                color: _CategoryColors.navyDark,
                fontSize: isMobile ? 16 : 14.sp,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: _CategoryColors.subtle,
                  fontSize: isMobile ? 15 : 13.sp,
                  fontWeight: FontWeight.w500,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16.w,
                  vertical: isMobile ? 14 : 16.h,
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(
                    left: isMobile ? 12 : 16.w,
                    right: isMobile ? 10 : 12.w,
                  ),
                  child: Icon(
                    prefixIcon,
                    color: AppColors.gold,
                    size: isMobile ? 18 : 20.r,
                  ),
                ),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear_rounded,
                          color: _CategoryColors.subtle,
                        ),
                        onPressed: () {
                          controller.clear();
                          setState(() {});
                        },
                      )
                    : IconButton(
                        icon: const Icon(
                          Icons.search_rounded,
                          color: _CategoryColors.subtle,
                        ),
                        onPressed: () {
                          focusNode.requestFocus();
                          onShowSuggestionsChanged(true);
                        },
                      ),
                prefixIconConstraints: BoxConstraints(
                  minWidth: isMobile ? 36 : 40.w,
                  minHeight: isMobile ? 20 : 20.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: _CategoryColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: _CategoryColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
                  borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
                ),
                filled: true,
                fillColor: _CategoryColors.fieldFill,
              ),
            ),
          ),
          if (showSuggestions)
            _buildSuggestionsList(
              suggestions: availableItems,
              query: controller.text.trim(),
              onSelected: (newValue) {
                if (!availableItems.contains(newValue)) {
                  setState(() {
                    availableItems.add(newValue);
                  });
                }
                final updatedList = List<String>.from(selectedConcepts);
                if (!updatedList.contains(newValue)) {
                  updatedList.add(newValue);
                  onChanged(updatedList.join(', '));
                }
                controller.clear();
                onShowSuggestionsChanged(false);
              },
              addLabel: 'concept',
              excludeList: selectedConcepts,
            ),
        ],
      ),
    );
  }

  Widget _buildSuggestionsList({
    required List<String> suggestions,
    required String query,
    required ValueChanged<String> onSelected,
    required String addLabel,
    List<String> excludeList = const [],
  }) {
    final availableSuggestions = suggestions.where((item) => !excludeList.contains(item)).toList();

    if (availableSuggestions.isEmpty && query.isEmpty) return const SizedBox.shrink();

    final filtered = availableSuggestions
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    final showAdd = query.isNotEmpty &&
        !suggestions.any((item) => item.toLowerCase() == query.toLowerCase());

    if (filtered.isEmpty && !showAdd) return const SizedBox.shrink();

    final isMobile = AppScreen.width < 600;

    return Container(
      margin: EdgeInsets.only(top: 8.h),
      constraints: BoxConstraints(maxHeight: 180.h),
      decoration: BoxDecoration(
        color: _CategoryColors.surface,
        borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
        border: Border.all(color: _CategoryColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isMobile ? 10 : 12.r),
        child: ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: filtered.length + (showAdd ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == filtered.length) {
              return InkWell(
                onTap: () => onSelected(query),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: Row(
                    children: [
                      Icon(Icons.add_circle_outline_rounded, size: 16.r, color: AppColors.gold),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          'Add new: "$query"',
                          style: TextStyle(
                            color: AppColors.gold,
                            fontWeight: FontWeight.bold,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final item = filtered[index];
            return InkWell(
              onTap: () => onSelected(item),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  border: index < filtered.length - 1 || showAdd
                      ? const Border(bottom: BorderSide(color: _CategoryColors.border))
                      : null,
                ),
                child: Row(
                  children: [
                    Icon(Icons.label_important_outline_rounded, size: 16.r, color: _CategoryColors.navy),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          color: _CategoryColors.navyDark,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
