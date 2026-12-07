import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String label;
  final String text;

  InfoCard({super.key, required this.label, required this.text});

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
            label,
            style: AppStyles.style13Bold.copyWith(color: AppColors.primaryClr),
          ),
          SizedBox(height: 8),
          Text(
            text,
            style: AppStyles.style14Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
        ],
      ),
    );
  }
}