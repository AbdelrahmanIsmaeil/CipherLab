import 'package:cipherlab/features/symmetric/presentation/des_cipher_screen.dart';
import 'package:cipherlab/features/symmetric/presentation/screens/aes_cipher_screen.dart';
import 'package:cipherlab/features/classical/presentation/screens/classical_encryption_screen.dart';
import 'package:cipherlab/features/symmetric/presentation/screens/des_cipher_screen.dart';
import 'package:cipherlab/features/hash/presentation/screens/hash_authentication_screen.dart';
import 'package:cipherlab/features/home/presentation/widgets/category_item.dart';
import 'package:cipherlab/features/classical/presentation/screens/rsa_cipher_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';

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
              MaterialPageRoute(builder: (context) => DesCipherScreen()),
            );
          },
          iconText: 'DE',
          title: 'DES',
          subtitle: 'Symmetric · 64-bit block',
        ),
        SizedBox(height: 14),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AesCipherScreen()),
            );
          },
          iconText: 'AE',
          title: 'AES',
          subtitle: 'Symmetric · 128 / 192 / 256-bit key',
        ),
        SizedBox(height: 14),
        CategoryItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RsaCipherScreen()),
            );
          },
          iconText: 'RS',
          title: 'RSA',
          subtitle: 'Asymmetric · Public & private key',
        ),
        CategoryItem(
          iconText: '#',
          title: 'Hash & authentication',
          subtitle: 'SHA-256 · HMAC · OTP',
        ),
      ],
    );
  }
}
