import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nexfaculty_contract/enums.dart';
import 'package:nexfaculty_contract/models.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';

class ReviewSidebar extends StatefulWidget {
  const ReviewSidebar({super.key, required this.question});
  final dynamic question;

  @override
  State<ReviewSidebar> createState() => _ReviewSidebarState();
}

class _ReviewSidebarState extends State<ReviewSidebar> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(left: BorderSide(color: AppColors.gray200)),
      ),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: AppColors.blueBright,
            unselectedLabelColor: AppColors.gray500,
            indicatorColor: AppColors.blueBright,
            tabs: const [
              Tab(text: AppStrings.metadataTab),
              Tab(text: AppStrings.previewTab),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMetadataTab(),
                _buildPreviewTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(AppStrings.submissionInfo),
          _buildInfoSection(),
          const Divider(height: 1),
          _buildHeader('${AppStrings.taggedRegions} (${widget.question.tags.length})'),
          _buildTagList(),
        ],
      ),
    );
  }

  Widget _buildPreviewTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(AppStrings.renderedOutput, style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.gray400, fontSize: 10)),
          SizedBox(height: 16.h),
          Math.tex(
            (widget.question.previewLatex ?? '').replaceAll(r'$', ''), 
            mathStyle: MathStyle.display
          ),
          SizedBox(height: 24.h),
          Text(widget.question.fullQuestionText, style: TextStyle(fontSize: 14.sp, height: 1.5)),
          SizedBox(height: 32.h),
          const Text(AppStrings.options, style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.gray400, fontSize: 10)),
          SizedBox(height: 12.h),
          ...widget.question.options.map((opt) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text('\u2022 $opt', style: TextStyle(fontSize: 13.sp)),
          )),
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
        style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w800, color: AppColors.gray600, letterSpacing: 1.1),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        children: [
          _buildRow(AppStrings.labelSubject, widget.question.subject),
          _buildRow(AppStrings.labelStandard, widget.question.standard),
          _buildRow(AppStrings.labelExam, widget.question.exam),
          _buildRow(AppStrings.labelType, widget.question.questionType.displayName),
          _buildRow(AppStrings.submissionId, widget.question.id.length > 8 ? widget.question.id.substring(0, 8).toUpperCase() : widget.question.id.toUpperCase()),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 12.sp, color: AppColors.gray500)),
          Text(value, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: AppColors.navy)),
        ],
      ),
    );
  }

  Widget _buildTagList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.question.tags.length,
      itemBuilder: (context, index) {
        final tag = widget.question.tags[index] as TagRegion;
        // Convert 0-1 normalized values to percentages for display
        final posX = (tag.region.x * 100).toStringAsFixed(1);
        final posY = (tag.region.y * 100).toStringAsFixed(1);
        final width = (tag.region.width * 100).toStringAsFixed(1);
        final height = (tag.region.height * 100).toStringAsFixed(1);
        
        return ListTile(
          dense: true,
          leading: Container(
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              color: _getTagColor(tag.type).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(Icons.layers_outlined, size: 16.r, color: _getTagColor(tag.type)),
          ),
          title: Text(
            tag.type.contains('_')
                ? 'OPTION ${tag.type.split('_')[1]}'
                : tag.type.replaceAll('Area', '').toUpperCase(), 
            style: TextStyle(fontWeight: FontWeight.bold, color: _getTagColor(tag.type), fontSize: 13.sp)
          ),
          subtitle: Text(
            'Pos: ($posX%, $posY%) \u2022 Size: $width%x$height%\nPage ${tag.source.pageNumber}',
            style: TextStyle(fontSize: 11.sp, color: AppColors.gray500),
          ),
          isThreeLine: true,
        );
      },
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

