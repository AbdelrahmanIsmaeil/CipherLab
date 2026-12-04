
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class ClassicalHeader extends StatelessWidget {
  const ClassicalHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: AppColors.surfaceClr,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppColors.borderClr,
                  ),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.textPrimaryClr,
                  size: 20,
                ),
              ),
            ),
            SizedBox(width: 14),
            Text(
              'Classical encryption',
              style: AppStyles.style18ExtraBold.copyWith(
                color: AppColors.textPrimaryClr,
              ),
            ),
          ],
        ),
        SizedBox(height: 36),
        Text(
          'Old-school\nStill fascinating',
          style: AppStyles.style33ExtraBold.copyWith(
            color: AppColors.textPrimaryClr,
            height: 1.15,
          ),
        ),
        SizedBox(height: 18),
        Text(
          'Four ways to turn ordinary letters into something unexpected',
          style: AppStyles.style14Regular.copyWith(
            color: AppColors.textSecondaryClr,
          ),
        ),
      ],
    );
  }
}