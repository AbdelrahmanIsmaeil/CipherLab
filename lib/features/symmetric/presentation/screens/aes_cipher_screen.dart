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

class AesCipherScreen extends StatefulWidget {
  const AesCipherScreen({super.key});

  @override
  State<AesCipherScreen> createState() => AesCipherScreenState();
}

class AesCipherScreenState extends State<AesCipherScreen> {
  TextEditingController blockController = TextEditingController(
    text: '00112233445566778899aabbccddeeff',
  );
  TextEditingController keyController = TextEditingController(
    text: '000102030405060708090a0b0c0d0e0f',
  );

  int keySize = 128;
  List<int> keySizes = [128, 192, 256];
  String selectedMode = 'ECB · single block';
  List<String> modes = [
    'ECB · single block',
    'CBC · chained blocks',
    'CTR · counter mode',
  ];

  String resultTitle = '';
  String resultText = '';
  int navIndex = 0;

  @override
  void initState() {
    super.initState();
    onEncrypt();
  }

  @override
  void dispose() {
    blockController.dispose();
    keyController.dispose();
    super.dispose();
  }

  int getRoundsCount() {
    if (keySize == 192) {
      return 12;
    }
    if (keySize == 256) {
      return 14;
    }
    return 10;
  }

  void onKeySizeChanged(int size) {
    setState(() {
      keySize = size;
      resultTitle = 'Encrypted · ${getRoundsCount()} rounds';
    });
  }

  void onModeChanged(String value) {
    setState(() {
      selectedMode = value;
    });
  }

  void onBlockChanged(String value) {}

  void onKeyChanged(String value) {}

  void onEncrypt() {
    setState(() {
      resultTitle = 'Encrypted · ${getRoundsCount()} rounds';
      resultText = '69c4e0d86a7b0430\nd8cdb78070b4c55a';
    });
  }

  void onDecrypt() {
    setState(() {
      resultTitle = 'Decrypted · ${getRoundsCount()} rounds';
      resultText = blockController.text;
    });
  }

  void onCopy() {
    Clipboard.setData(ClipboardData(text: resultText));
  }

  void onNavTap(int index) {
    setState(() {
      navIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'AES',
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
                    CipherBreadcrumb(text: 'SYMMETRIC / MODERN STANDARD'),
                    SizedBox(height: 12),
                    CipherHeadline(
                      title: 'Serious security.\nMade tangible',
                      subtitle: 'Experiment with the Rijndael block cipher.',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Key size (bits)'),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Row(
                        children: keySizes.map((size) {
                          bool isSelected = keySize == size;
                          return Expanded(
                            child: InkWell(
                              onTap: () => onKeySizeChanged(size),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryClr
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '$size',
                                  style: AppStyles.style14SemiBold.copyWith(
                                    color: isSelected
                                        ? AppColors.backgroundClr
                                        : AppColors.textSecondaryClr,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Plaintext / ciphertext · hex'),
                    CipherTextField(
                      controller: blockController,
                      onChanged: onBlockChanged,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Secret key · $keySize-bit hex'),
                    CipherTextField(
                      controller: keyController,
                      onChanged: onKeyChanged,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Encryption mode'),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedMode,
                          isExpanded: true,
                          dropdownColor: AppColors.surfaceClr,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.textSecondaryClr,
                          ),
                          style: AppStyles.style14Regular.copyWith(
                            color: AppColors.textPrimaryClr,
                          ),
                          items: modes.map((mode) {
                            return DropdownMenuItem<String>(
                              value: mode,
                              child: Text(mode),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              onModeChanged(value);
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Text(
                        'ECB is shown for learning only. Use authenticated AES-GCM with a fresh nonce in production.',
                        style: AppStyles.style12Regular.copyWith(
                          color: AppColors.textSecondaryClr,
                          height: 1.45,
                        ),
                      ),
                    ),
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
