import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class OtpCodeCard extends StatelessWidget {
  final String code;
  final int secondsRemaining;
  final int period;
  final String caption;
  final void Function()? onCopy;

  const OtpCodeCard({
    super.key,
    required this.code,
    required this.secondsRemaining,
    required this.period,
    required this.caption,
    this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.backgroundClr,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'YOUR ONE-TIME CODE',
            style: AppStyles.style10Regular.copyWith(
              color: AppColors.primaryClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 16),
          Text(
            code,
            style: AppStyles.style48ExtraBold.copyWith(
              color: AppColors.whiteClr,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${secondsRemaining.toString().padLeft(2, '0')}s remaining',
                style: AppStyles.style14Bold.copyWith(
                  color: AppColors.primaryClr,
                ),
              ),
              GestureDetector(
                onTap: onCopy,
                child: Row(
                  children: [
                    Icon(
                      Icons.copy_all_outlined,
                      size: 13,
                      color: AppColors.textPrimaryClr,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Copy',
                      style: AppStyles.style12Medium.copyWith(
                        color: AppColors.textPrimaryClr,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.borderClr,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: secondsRemaining / period,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryClr,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 12),
          Text(
            caption,
            style: AppStyles.style10Regular.copyWith(
              color: AppColors.textSecondaryClr,
            ),
          ),
        ],
      ),
    );
  }
}