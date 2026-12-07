import 'package:cipherlab/features/asymmetric/presentation/screens/asymmetric_encryption_screen.dart';
import 'package:cipherlab/features/classical/presentation/screens/classical_encryption_screen.dart';
import 'package:cipherlab/features/hash/presentation/screens/hash_authentication_screen.dart';
import 'package:cipherlab/features/symmetric/presentation/screens/symmetric_encryption_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

import 'category_item.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Choose a category',
              style: AppStyles.style16ExtraBold.copyWith(
                color: AppColors.textPrimaryClr,
              ),
            ),
            Text(
              '11 ALGORITHMS',
              style: AppStyles.style11Bold.copyWith(
                color: AppColors.textSecondaryClr,
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ClassicalEncryptionScreen(),
              ),
            );
          },
          iconText: 'Cl',
          title: 'Classical encryption',
          subtitle: '4 ciphers · Transform letters',
        ),
        SizedBox(height: 14),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SymmetricEncryptionScreen(),
              ),
            );
          },
          iconText: 'Sy',
          title: 'Symmetric encryption',
          subtitle: 'DES · AES',
        ),
        SizedBox(height: 14),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AsymmetricEncryptionScreen(),
              ),
            );
          },
          iconText: 'As',
          title: 'Asymmetric & hybrid',
          subtitle: 'RSA · Hybrid encryption',
        ),
        SizedBox(height: 14),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HashAuthenticationScreen(),
              ),
            );
          },
          iconText: '#',
          title: 'Hash & authentication',
          subtitle: 'SHA-256 · HMAC · OTP',
        ),
      ],
    );
  }
}
