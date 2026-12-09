import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:flutter/material.dart';

class VerifyTagCard extends StatelessWidget {
  final String tag;
  final String caption;
  final void Function() onVerify;

  const VerifyTagCard({
    super.key,
    required this.tag,
    required this.caption,
    required this.onVerify,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'VERIFY A RECEIVED TAG',
            style: AppStyles.style11Bold.copyWith(
              color: AppColors.textSecondaryClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 14),
          Text(
            tag,
            style: AppStyles.style18SemiBold.copyWith(
              color: AppColors.whiteClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 8),
          Text(
            caption,
            style: AppStyles.style12Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
          SizedBox(height: 14),
          CipherSecondaryButton(
            label: 'Verify HMAC',
            onTap: onVerify,
          ),
        ],
      ),
    );
  }
}