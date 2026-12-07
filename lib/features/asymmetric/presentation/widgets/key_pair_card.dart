import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class KeyPairCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const KeyPairCard({super.key, required this.title, required this.subtitle});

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
            title,
            style: AppStyles.style20ExtraBold.copyWith(
              color: AppColors.onPrimaryClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 14),
          Text(
            subtitle,
            style: AppStyles.style14Medium.copyWith(
              color: AppColors.onPrimaryClr,
            ),
          ),
        ],
      ),
    );
  }
}