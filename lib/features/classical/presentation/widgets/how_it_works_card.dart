
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class HowItWorksCard extends StatelessWidget {
  const HowItWorksCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.borderClr,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HOW IT WORKS',
            style: AppStyles.style13Bold.copyWith(
              color: AppColors.primaryClr,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Classical ciphers explain the foundations, but must never be used to protect real data.',
            style: AppStyles.style14Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
        ],
      ),
    );
  }
}