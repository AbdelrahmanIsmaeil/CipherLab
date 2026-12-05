
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class LetterShiftCard extends StatelessWidget {
  const LetterShiftCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryClr,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'A  →  D',
                style: AppStyles.style20ExtraBold.copyWith(
                  color: AppColors.onPrimaryClr,
                ),
              ),
              Text(
                'B  →  E',
                style: AppStyles.style20ExtraBold.copyWith(
                  color: AppColors.onPrimaryClr,
                ),
              ),
              Text(
                'C  →  F',
                style: AppStyles.style20ExtraBold.copyWith(
                  color: AppColors.onPrimaryClr,
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          Text(
            'Before computers, there were clever rules',
            style: AppStyles.style14Medium.copyWith(
              color: AppColors.onPrimaryClr,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}