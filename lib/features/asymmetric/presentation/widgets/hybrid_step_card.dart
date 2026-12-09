import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class HybridStepCard extends StatelessWidget {
  final String number;
  final String title;
  final String subtitle;
  final bool isActive;
  final void Function()? onTap;

  const HybridStepCard({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color mainColor = isActive ? AppColors.onPrimaryClr : AppColors.textPrimaryClr;
    Color subColor = isActive ? AppColors.onPrimaryClr : AppColors.textSecondaryClr;
    Color numberColor = isActive ? AppColors.onPrimaryClr : AppColors.primaryClr;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryClr : AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isActive ? AppColors.primaryClr : AppColors.borderClr,
          ),
        ),
        child: Row(
          children: [
            Text(
              number,
              style: AppStyles.style24ExtraBold.copyWith(
                color: numberColor,
                fontFamily: 'monospace',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyles.style16Bold.copyWith(color: mainColor),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppStyles.style13Regular.copyWith(color: subColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}