
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class CategoryItem extends StatelessWidget {
  final String iconText;
  final String title;
  final String subtitle;
  final void Function()? onTap;

  const CategoryItem({
    super.key,
    required this.iconText,
    required this.title,
    required this.subtitle, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: AppColors.borderClr,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: AppColors.primaryLightClr,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                iconText,
                style: AppStyles.style14Bold.copyWith(
                  color: AppColors.primaryClr,
                ),
              ),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyles.style14SemiBold.copyWith(
                      color: AppColors.textPrimaryClr,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppStyles.style12Regular.copyWith(
                      color: AppColors.textSecondaryClr,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.textSecondaryClr,
              size: 26,
            ),
          ],
        ),
      ),
    );
  }
}