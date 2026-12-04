
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset("assets/images/logo.png", width: 150,),
        SizedBox(height: 38),
        Text(
          'YOUR\nCRYPTOGRAPHY\nWORKSPACE',
          style: AppStyles.style33ExtraBold.copyWith(
            color: AppColors.primaryClr,
            height: 1.05,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Small experiments, Powerful ideas',
          style: AppStyles.style14Regular.copyWith(
            color: AppColors.textSecondaryClr,
          ),
        ),
      ],
    );
  }
}