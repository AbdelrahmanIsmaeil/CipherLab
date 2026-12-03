import 'package:cipherlab/app_colors.dart';
import 'package:cipherlab/app_styles.dart';
import 'package:flutter/material.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Learn Screen", style: AppStyles.style28ExtraBold.copyWith(color: AppColors.whiteClr),),
      ),
    );
  }
}