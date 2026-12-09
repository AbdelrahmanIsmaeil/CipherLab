import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DesCipherScreen extends StatefulWidget {
  DesCipherScreen({super.key});

  @override
  State<DesCipherScreen> createState() => DesCipherScreenState();
}

class DesCipherScreenState extends State<DesCipherScreen> {
  TextEditingController blockController = TextEditingController(
    text: '0123456789ABCDEF',
  );
  TextEditingController keyController = TextEditingController(
    text: '133457799BBCDFF1',
  );

  String encodingMode = 'Hex';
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

  void onEncodingChanged(String mode) {
    setState(() {
      encodingMode = mode;
    });
  }

  void onBlockChanged(String value) {}

  void onKeyChanged(String value) {}

  void onEncrypt() {
    setState(() {
      resultTitle = 'Block encrypted';
      resultText = '85E813540F0AB405';
    });
  }

  void onDecrypt() {
    setState(() {
      resultTitle = 'Block decrypted';
      resultText = '0123456789ABCDEF';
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
              title: 'DES',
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
                    CipherBreadcrumb(text: 'SYMMETRIC / LEGACY STANDARD'),
                    SizedBox(height: 12),
                    CipherHeadline(
                      title: 'A classic,\nbit by bit',
                      subtitle: 'Explore 16 rounds of a Feistel network',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Input encoding'),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceClr,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderClr),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => onEncodingChanged('Text'),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: encodingMode == 'Text'
                                      ? AppColors.primaryClr
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Text',
                                  style: AppStyles.style14SemiBold.copyWith(
                                    color: encodingMode == 'Text'
                                        ? AppColors.backgroundClr
                                        : AppColors.textSecondaryClr,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 6),
                          Expanded(
                            child: InkWell(
                              onTap: () => onEncodingChanged('Hex'),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: encodingMode == 'Hex'
                                      ? AppColors.primaryClr
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Hex',
                                  style: AppStyles.style14SemiBold.copyWith(
                                    color: encodingMode == 'Hex'
                                        ? AppColors.backgroundClr
                                        : AppColors.textSecondaryClr,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Input block - 64 bits'),
                    CipherTextField(
                      controller: blockController,
                      onChanged: onBlockChanged,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Key - 64 bits including parity'),
                    CipherTextField(
                      controller: keyController,
                      onChanged: onKeyChanged,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(
                      text: 'ECB - single-block demonstration\n56 effective key bits. DES is no longer secure.',
                    ),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText),
                    SizedBox(height: 16),
                    CipherFieldLabel(
                      text: 'HOW IT WORKS\nSplit -> expand -> substitute -> permute. Repeat for 16 rounds, then apply the final permutation.',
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
