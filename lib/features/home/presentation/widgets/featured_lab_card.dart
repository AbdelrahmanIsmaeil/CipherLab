
import 'package:cipherlab/features/symmetric/presentation/screens/aes_cipher_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class FeaturedLabCard extends StatelessWidget {
  const FeaturedLabCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.borderClr,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FEATURED LAB / 01',
            style: AppStyles.style11Bold.copyWith(
              color: AppColors.primaryClr,
            ),
          ),
          SizedBox(height: 14),
          Text(
            'Make a message\nonly yours',
            style: AppStyles.style28ExtraBold.copyWith(
              color: AppColors.textPrimaryClr,
              height: 1.2,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Explore AES-256, one step at a time.',
            style: AppStyles.style13Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
          SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => AesCipherScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryClr,
                foregroundColor: AppColors.onPrimaryClr,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Launch AES lab',
                    style: AppStyles.style14Bold.copyWith(
                      color: AppColors.onPrimaryClr,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}