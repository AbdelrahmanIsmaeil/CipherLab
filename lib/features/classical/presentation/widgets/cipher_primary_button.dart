import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherPrimaryButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;
  final bool isSelected;

  const CipherPrimaryButton({super.key, required this.label, required this.onTap, this.isSelected = false,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryClr : AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: AppStyles.style16Bold.copyWith(color: isSelected ? AppColors.backgroundClr : AppColors.whiteClr)),
            SizedBox(width: 6),
            Icon(Icons.arrow_forward, size: 16, color: isSelected ? AppColors.backgroundClr : AppColors.whiteClr),
          ],
        ),
      ),
    );
  }
}