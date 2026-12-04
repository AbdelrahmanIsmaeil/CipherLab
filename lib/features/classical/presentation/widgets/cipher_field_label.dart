import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherFieldLabel extends StatelessWidget {
  final String text;

  const CipherFieldLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(text, style: AppStyles.style12Medium.copyWith(color: AppColors.textSecondaryClr)),
    );
  }
}