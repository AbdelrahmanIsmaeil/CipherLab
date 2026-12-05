import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class LearningOnlyCard extends StatelessWidget {
  const LearningOnlyCard({super.key, required this.learningText});
  final String learningText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'LEARNING ONLY',
            style: AppStyles.style13Bold.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
          SizedBox(height: 8),
          Text(
            learningText,
            style: AppStyles.style14Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
        ],
      ),
    );
  }
}
