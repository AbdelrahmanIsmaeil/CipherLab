import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherAppBar extends StatelessWidget {
  final String title;
  final void Function()? onBack;

  const CipherAppBar({super.key, required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.backgroundClr,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.dividerClr),
              ),
              child: Icon(
                Icons.chevron_left,
                size: 22,
                color: AppColors.whiteClr,
              ),
            ),
          ),
          SizedBox(width: 12),
          Text(title, style: AppStyles.style18ExtraBold.copyWith(color: AppColors.whiteClr)),
        ],
      ),
    );
  }
}