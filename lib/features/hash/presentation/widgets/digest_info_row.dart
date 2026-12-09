import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class DigestInfoRow extends StatelessWidget {
  final String title;
  final String detail;

  const DigestInfoRow({super.key, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppStyles.style16Bold.copyWith(color: AppColors.whiteClr),
          ),
          Text(
            detail,
            style: AppStyles.style12Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
        ],
      ),
    );
  }
}