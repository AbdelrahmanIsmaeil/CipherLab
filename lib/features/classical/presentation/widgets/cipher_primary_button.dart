import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherPrimaryButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;

  const CipherPrimaryButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.primaryClr,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: AppStyles.style16Bold),
            SizedBox(width: 6),
            Icon(Icons.arrow_forward, size: 16, color: AppColors.blackClr),
          ],
        ),
      ),
    );
  }
}