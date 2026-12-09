import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class HashNoteCard extends StatelessWidget {
  final String text;

  const HashNoteCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: AppStyles.style13Regular.copyWith(
          color: AppColors.textSecondaryClr,
        ),
      ),
    );
  }
}