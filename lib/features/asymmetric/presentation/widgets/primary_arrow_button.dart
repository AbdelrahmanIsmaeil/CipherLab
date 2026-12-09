import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class PrimaryArrowButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;
  final IconData icon;

  const PrimaryArrowButton({super.key, required this.label, this.onTap, this.icon = Icons.arrow_forward,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.primaryClr,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: AppStyles.style16Bold.copyWith(
                color: AppColors.onPrimaryClr,
              ),
            ),
            SizedBox(width: 9),
            Icon(Icons.arrow_forward, color: AppColors.onPrimaryClr, size: 20),
          ],
        ),
      ),
    );
  }
}