import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherHeadline extends StatelessWidget {
  final String title;
  final String subtitle;

  const CipherHeadline({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppStyles.style28ExtraBold.copyWith(color: AppColors.whiteClr)),
        SizedBox(height: 12),
        Text(subtitle, style: AppStyles.style14Regular.copyWith(color: AppColors.textSecondaryClr)),
      ],
    );
  }
}