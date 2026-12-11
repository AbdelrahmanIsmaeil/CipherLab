import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';


class CipherSecondaryButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;
  final bool isSelected;

  const CipherSecondaryButton({super.key, required this.label, required this.onTap, this.isSelected = false,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryClr : AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: AppStyles.style16Bold.copyWith(color: isSelected ? AppColors.backgroundClr : AppColors.whiteClr)),
      ),
    );
  }
}