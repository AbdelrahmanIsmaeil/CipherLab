import 'package:cipherlab/features/symmetric/presentation/screens/aes_cipher_screen.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_option_item.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:cipherlab/features/symmetric/presentation/screens/des_cipher_screen.dart';
class SymmetricEncryptionScreen extends StatefulWidget {
  const SymmetricEncryptionScreen({super.key});

  @override
  State<SymmetricEncryptionScreen> createState() => _SymmetricEncryptionScreenState();
}

class _SymmetricEncryptionScreenState extends State<SymmetricEncryptionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Symmetric encryption',
              onBack: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(
                      text: 'SYMMETRIC / 02',
                    ),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'One shared key.\nPowerful protection',
                      subtitle:
                          'Explore the ciphers behind shared-key encryption.',
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primaryClr,
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'DES',
                                style: AppStyles.style18ExtraBold.copyWith(
                                  color: AppColors.onPrimaryClr,
                                ),
                              ),
                              SizedBox(width: 18),
                              Icon(
                                Icons.arrow_forward,
                                color: AppColors.onPrimaryClr,
                                size: 20,
                              ),
                              SizedBox(width: 18),
                              Text(
                                'AES',
                                style: AppStyles.style18ExtraBold.copyWith(
                                  color: AppColors.onPrimaryClr,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text(
                            'From legacy blocks to the modern standard.',
                            style: AppStyles.style13Regular.copyWith(
                              color: AppColors.onPrimaryClr,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    CipherOptionItem(
                      iconText: 'Ds',
                      title: 'DES',
                      subtitle: '64-bit blocks · Legacy standard',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DesCipherScreen(),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 12),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AesCipherScreen(),
                          ),
                        );
                      },
                      iconText: 'Ae',
                      title: 'AES',
                      subtitle: '128-bit blocks · Modern standard',
                    ),
                    SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.borderClr,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'HOW IT WORKS',
                            style: AppStyles.style11Bold.copyWith(
                              color: AppColors.primaryClr,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'DES is included for learning only. For real applications, use authenticated encryption such as AES-GCM.',
                            style: AppStyles.style12Regular.copyWith(
                              color: AppColors.textSecondaryClr,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14),
                    CipherPrimaryButton(
                      label: 'Explore AES',
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AesCipherScreen(),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}