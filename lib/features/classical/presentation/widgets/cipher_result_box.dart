import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherResultBox extends StatelessWidget {
  final String title;
  final String result;
  final bool isError;

  const CipherResultBox({super.key, required this.title, required this.result, this.isError = false,});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.resultBackClr,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isError ? Colors.red : AppColors.primaryClr, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isError ? Icons.close : Icons.check, size: 18, color: isError ? Colors.red : AppColors.primaryClr, fontWeight: FontWeight.w900,),
              SizedBox(width: 10),
              Text(title, style: AppStyles.style14SemiBold.copyWith(color: isError ? Colors.red : AppColors.primaryClr)),
            ],
          ),
          SizedBox(height: 12),
          Text(result, style: AppStyles.style16Bold.copyWith(color: AppColors.whiteClr)),
        ],
      ),
    );
  }
}