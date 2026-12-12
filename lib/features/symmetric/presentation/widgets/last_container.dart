import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class LastContainer extends StatelessWidget {
  const LastContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surfaceClr,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderClr),
        ),
        child: Text(
          "AES-GCM provides encryption and authentication. A fresh nonce is generated for every encryption",
          style: AppStyles.style12Regular.copyWith(
            color: AppColors.textSecondaryClr,
            height: 1.45,
          ),
        ),
      );
  }
}