import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_strings.dart';
import '../widgets/preview_details.dart';
import '../widgets/source_image_list.dart';

class QuestionPreviewView extends StatelessWidget {
  const QuestionPreviewView({super.key, required this.question});
  final dynamic question;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray100,
      appBar: AppBar(
        title: const Text(AppStrings.questionDetailTitle, style: TextStyle(color: AppColors.navy, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.navy),
      ),
      body: Row(
        children: [
          // Left: The rendered question details (LaTeX etc.)
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(40.r),
              child: PreviewDetails(question: question),
            ),
          ),
          
          // Right: The source images (Vertical Scroll)
          Expanded(
            flex: 4,
            child: SourceImageList(question: question),
          ),
        ],
      ),
    );
  }
}

