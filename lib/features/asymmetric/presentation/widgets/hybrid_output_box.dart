
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

class HybridOutputBox extends StatelessWidget {
  final Map<String, dynamic> envelope;

  const HybridOutputBox({
    super.key,
    required this.envelope,
  });

  Widget outputItem(String title, String value, IconData icon) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.resultBackClr,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryClr.withOpacity(0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primaryClr, size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: AppStyles.style14SemiBold.copyWith(
                    color: AppColors.primaryClr,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: value));
                },
                icon: Icon(
                  Icons.copy,
                  size: 18,
                  color: AppColors.whiteClr,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          SelectableText(
            value,
            style: AppStyles.style14SemiBold.copyWith(
              color: AppColors.whiteClr,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        outputItem(
          'Ciphertext · AES-GCM',
          envelope['cipherText'],
          Icons.lock,
        ),
        SizedBox(height: 10),
        outputItem(
          'Nonce',
          envelope['nonce'],
          Icons.tag,
        ),
        SizedBox(height: 10),
        outputItem(
          'Authentication Tag · MAC',
          envelope['mac'],
          Icons.verified_user,
        ),
        SizedBox(height: 10),
        outputItem(
          'Protected AES Key · RSA-OAEP',
          envelope['encryptedAesKey'],
          Icons.vpn_key,
        ),
      ],
    );
  }
}