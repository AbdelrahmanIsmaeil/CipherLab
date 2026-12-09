import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RsaCipherScreen extends StatefulWidget {
  RsaCipherScreen({super.key});

  @override
  State<RsaCipherScreen> createState() => RsaCipherScreenState();
}

class RsaCipherScreenState extends State<RsaCipherScreen> {
  TextEditingController messageController = TextEditingController(text: '65');

  bool isToyDemo = true;
  int publicExponent = 17;
  int privateExponent = 2753;
  int modulus = 3233;
  String resultTitle = 'Encrypted with public key';
  String resultText = '2790';
  String decryptedText = '65';

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  int modPow(int base, int exponent, int mod) {
    int result = 1;
    int b = base % mod;
    int exp = exponent;
    while (exp > 0) {
      if (exp % 2 == 1) {
        result = (result * b) % mod;
      }
      exp = exp ~/ 2;
      b = (b * b) % mod;
    }
    return result;
  }

  void onGenerateKeyPair() {
    setState(() {
      if (isToyDemo) {
        publicExponent = 17;
        privateExponent = 2753;
        modulus = 3233;
      } else {
        publicExponent = 65537;
        privateExponent = 413;
        modulus = 3233;
      }
    });
  }

  void onEncrypt() {
    int? messageValue = int.tryParse(messageController.text.trim());
    if (messageValue == null || messageValue < 0 || messageValue >= modulus) {
      return;
    }
    setState(() {
      resultTitle = 'Encrypted with public key';
      resultText = modPow(messageValue, publicExponent, modulus).toString();
    });
  }

  void onDecrypt() {
    int? cipherValue = int.tryParse(resultText.trim());
    if (cipherValue == null) {
      return;
    }
    int plainValue = modPow(cipherValue, privateExponent, modulus);
    setState(() {
      decryptedText = plainValue.toString();
      resultTitle = 'Decrypted with private key';
      resultText = plainValue.toString();
    });
  }

  void onCopy() {
    Clipboard.setData(ClipboardData(text: resultText));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'RSA',
              onBack: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'ASYMMETRIC / PUBLIC-KEY CRYPTO'),
                    SizedBox(height: 12),
                    CipherHeadline(
                      title: 'Two keys.\nDifferent powers',
                      subtitle: 'A tiny, transparent example of RSA.',
                    ),
                    SizedBox(height: 18),
                    CipherFieldLabel(text: 'Key profile'),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isToyDemo = true;
                              });
                              onGenerateKeyPair();
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isToyDemo
                                    ? AppColors.primaryClr
                                    : AppColors.surfaceClr,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.borderClr),
                              ),
                              child: Text(
                                'Toy demo',
                                style: AppStyles.style13Bold.copyWith(
                                  color: isToyDemo
                                      ? AppColors.backgroundClr
                                      : AppColors.textSecondaryClr,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                isToyDemo = false;
                              });
                              onGenerateKeyPair();
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: !isToyDemo
                                    ? AppColors.primaryClr
                                    : AppColors.surfaceClr,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.borderClr),
                              ),
                              child: Text(
                                '2048-bit',
                                style: AppStyles.style13Bold.copyWith(
                                  color: !isToyDemo
                                      ? AppColors.backgroundClr
                                      : AppColors.textSecondaryClr,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: onGenerateKeyPair,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.surfaceClr,
                          side: BorderSide(color: AppColors.borderClr),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.refresh,
                              size: 16,
                              color: AppColors.textPrimaryClr,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Generate key pair',
                              style: AppStyles.style13Bold.copyWith(
                                color: AppColors.textPrimaryClr,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.primaryClr,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'PUBLIC KEY',
                                  style: AppStyles.style11Bold.copyWith(
                                    color: AppColors.backgroundClr,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'e = $publicExponent',
                                  style: AppStyles.style14Bold.copyWith(
                                    color: AppColors.backgroundClr,
                                  ),
                                ),
                                Text(
                                  'n = $modulus',
                                  style: AppStyles.style14Bold.copyWith(
                                    color: AppColors.backgroundClr,
                                  ),
                                ),
                                SizedBox(height: 10),
                                InkWell(
                                  onTap: () => Clipboard.setData(
                                    ClipboardData(
                                      text: 'e=$publicExponent, n=$modulus',
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.copy,
                                        size: 13,
                                        color: AppColors.backgroundClr,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Copy key',
                                        style: AppStyles.style12Medium.copyWith(
                                          color: AppColors.backgroundClr,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceClr,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.borderClr),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'PRIVATE KEY',
                                  style: AppStyles.style11Bold.copyWith(
                                    color: AppColors.textSecondaryClr,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'd = $privateExponent',
                                  style: AppStyles.style14Bold.copyWith(
                                    color: AppColors.textPrimaryClr,
                                  ),
                                ),
                                Text(
                                  'n = $modulus',
                                  style: AppStyles.style14Bold.copyWith(
                                    color: AppColors.textPrimaryClr,
                                  ),
                                ),
                                SizedBox(height: 10),
                                InkWell(
                                  onTap: () => Clipboard.setData(
                                    ClipboardData(
                                      text: 'd=$privateExponent, n=$modulus',
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.copy,
                                        size: 13,
                                        color: AppColors.primaryClr,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Copy key',
                                        style: AppStyles.style12Medium.copyWith(
                                          color: AppColors.primaryClr,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Message - integer less than n'),
                    CipherTextField(
                      controller: messageController,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText),
                    SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Decrypted with private key',
                            style: AppStyles.style12Regular.copyWith(
                              color: AppColors.textSecondaryClr,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                decryptedText,
                                style: AppStyles.style13Bold.copyWith(
                                  color: AppColors.primaryClr,
                                ),
                              ),
                              SizedBox(width: 6),
                              Icon(
                                Icons.check,
                                size: 14,
                                color: AppColors.primaryClr,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Text(
                        'Toy values are not secure. Real applications require RSA-OAEP and keys of at least 2048 bits.',
                        style: AppStyles.style10Regular.copyWith(
                          color: AppColors.textSecondaryClr,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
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
