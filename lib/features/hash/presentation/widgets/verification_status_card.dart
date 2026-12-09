import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class VerificationStatusCard extends StatelessWidget {
  final String title;
  final String message;
  final bool isSuccess;

  const VerificationStatusCard({
    super.key,
    required this.title,
    required this.message,
    this.isSuccess = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Color(0xFF3A2024),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Color(0xFF5A2D31)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.close, size: 18, color: Color(0xFFFF8F8F)),
              SizedBox(width: 8),
              Text(
                title,
                style: AppStyles.style16Bold.copyWith(color: Color(0xFFFF8F8F)),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            message,
            style: AppStyles.style13Regular.copyWith(color: Color(0xFFD98A8A)),
          ),
        ],
      ),
    );
  }
}