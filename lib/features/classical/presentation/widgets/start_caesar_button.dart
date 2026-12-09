
import 'package:cipherlab/features/classical/presentation/screens/ceaser_cipher_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class StartCaesarButton extends StatelessWidget {
  const StartCaesarButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CaesarCipherScreen(),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryClr,
          foregroundColor: AppColors.onPrimaryClr,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Start with Caesar',
              style: AppStyles.style16Bold.copyWith(
                color: AppColors.onPrimaryClr,
              ),
            ),
            SizedBox(width: 9),
            Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }
}