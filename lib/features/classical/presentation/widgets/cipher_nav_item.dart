import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final void Function()? onTap;

  const CipherNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 108,
        height: 50,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryClr : AppColors.dividerClr,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: selected ? AppColors.primaryClr : AppColors.primaryClr,
            ),
            SizedBox(height: 3),
            Text(label, style: selected ? AppStyles.style13Regular : AppStyles.style13SemiBold),
          ],
        ),
      ),
    );
  }
}