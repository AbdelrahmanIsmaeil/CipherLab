import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class VerificationStatusCard extends StatelessWidget {
  final String title;
  final String message;
  final bool isSuccess;

  const VerificationStatusCard({
    super.key,
    required this.title,
    required this.message,
    this.isSuccess = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSuccess
        ? AppColors.resultBackClr
        : AppColors.surfaceClr;

    final borderColor = isSuccess
        ? AppColors.successClr
        : AppColors.errorClr;

    final textColor = isSuccess
        ? AppColors.successLightClr
        : AppColors.errorClr;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isSuccess ? Icons.check_circle : Icons.close, size: 18, color: textColor),
              SizedBox(width: 8),
              Text(
                title,
                style: AppStyles.style16Bold.copyWith(color: textColor),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            message,
            style: AppStyles.style13Regular.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}