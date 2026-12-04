
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: AppColors.borderClr,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: AppColors.textPrimaryClr,
            size: 23,
          ),
          SizedBox(width: 12),
          Expanded(
            child: TextField(
              style: AppStyles.style14Regular.copyWith(
                color: AppColors.textPrimaryClr,
              ),
              decoration: InputDecoration(
                hintText: 'Search algorithms, e.g. AES',
                hintStyle: AppStyles.style14Regular.copyWith(
                  color: AppColors.textSecondaryClr,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}