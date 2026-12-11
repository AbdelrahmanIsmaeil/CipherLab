
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardECDClr,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        'ECB · single-block demonstration\n'
        '56 effective key bits. DES is no longer secure',
        style: AppStyles.style12Regular.copyWith(color: AppColors.textSecondaryClr),
      ),
    );
  }
}