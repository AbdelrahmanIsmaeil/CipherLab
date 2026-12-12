import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class Authenticated extends StatelessWidget {
  const Authenticated({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Row(
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: AppColors.primaryClr,
          ),
          SizedBox(width: 12),
          Text(
            'AES-GCM',
            style: AppStyles.style14SemiBold.copyWith(
              color: AppColors.textPrimaryClr,
            ),
          ),
          Spacer(),
          Text(
            'Authenticated',
            style: AppStyles.style12Regular.copyWith(
              color: AppColors.primaryClr,
            ),
          ),
        ],
      ),
    );
  }
}