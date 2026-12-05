import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';


class CipherSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const CipherSecondaryButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: AppStyles.style16Bold.copyWith(color: AppColors.whiteClr)),
      ),
    );
  }
}