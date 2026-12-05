import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class CipherBreadcrumb extends StatelessWidget {
  final String text;

  const CipherBreadcrumb({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(), style: AppStyles.style11Bold.copyWith(color: AppColors.primaryClr));
  }
}