import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';


class MonoAlphabetCard extends StatelessWidget {
  const MonoAlphabetCard({
    super.key,
    required this.plainTopRow,
    required this.plainBottomRow,
    required this.cipherTopRow,
    required this.cipherBottomRow,
  });

  final String plainTopRow;
  final String plainBottomRow;
  final String cipherTopRow;
  final String cipherBottomRow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryClr,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PLAIN → CIPHER ALPHABET',
            style: AppStyles.style12Medium.copyWith(
              color: AppColors.onPrimaryClr,
              letterSpacing: 1.1,
            ),
          ),
          SizedBox(height: 12),
          Text(
            plainTopRow,
            style: AppStyles.style16SemiBold.copyWith(
              color: AppColors.onPrimaryClr,
              letterSpacing: 1.5,
            ),
          ),
          Text(
            plainBottomRow,
            style: AppStyles.style16SemiBold.copyWith(
              color: AppColors.onPrimaryClr,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 14),
          Text(
            cipherTopRow,
            style: AppStyles.style16SemiBold.copyWith(
              color: AppColors.onPrimaryClr,
              letterSpacing: 1.5,
            ),
          ),
          Text(
            cipherBottomRow,
            style: AppStyles.style16SemiBold.copyWith(
              color: AppColors.onPrimaryClr,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
