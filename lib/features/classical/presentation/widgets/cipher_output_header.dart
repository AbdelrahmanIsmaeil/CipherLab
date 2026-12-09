import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherOutputHeader extends StatelessWidget {
  final void Function()? onCopy;
  final String label;
  const CipherOutputHeader({super.key, required this.onCopy, this.label = 'OUTPUT / TEXT',});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('OUTPUT / TEXT', style: AppStyles.style11Bold.copyWith(color: AppColors.textSecondaryClr)),
        GestureDetector(
          onTap: onCopy,
          child: Row(
            children: [
              Icon(Icons.copy_all_outlined, size: 13, color: AppColors.primaryClr),
              SizedBox(width: 4),
              Text('Copy', style: AppStyles.style14SemiBold.copyWith(color: AppColors.primaryClr)),
            ],
          ),
        ),
      ],
    );
  }
}