import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherTextField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onChanged;
  final Color? borderColor;

  const CipherTextField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: AppColors.backgroundClr,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppStyles.style14Regular.copyWith(
          color: AppColors.textSecondaryClr,
        ),
        cursorColor: AppColors.primaryClr,
        decoration: InputDecoration(border: InputBorder.none),
      ),
    );
  }
}
