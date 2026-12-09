import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class HashInputCard extends StatelessWidget {
  final String input;
  final String algorithm;
  final String caption;

  const HashInputCard({
    super.key,
    required this.input,
    required this.algorithm,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primaryClr,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            input,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.style28Bold.copyWith(
              color: AppColors.onPrimaryClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.arrow_downward, size: 14, color: AppColors.onPrimaryClr),
              SizedBox(width: 8),
              Text(
                algorithm,
                style: AppStyles.style12Medium.copyWith(
                  color: AppColors.onPrimaryClr,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            caption,
            style: AppStyles.style18ExtraBold.copyWith(
              color: AppColors.onPrimaryClr,
            ),
          ),
        ],
      ),
    );
  }
}