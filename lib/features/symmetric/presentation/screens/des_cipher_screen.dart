import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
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
import 'package:cipherlab/features/classical/presentation/widgets/how_it_works_card.dart';
import 'package:cipherlab/features/symmetric/presentation/widgets/info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:dart_des/dart_des.dart';

class DesCipherScreen extends StatefulWidget {
  const DesCipherScreen({super.key});

  @override
  State<DesCipherScreen> createState() => DesCipherScreenState();
}

class DesCipherScreenState extends State<DesCipherScreen> {
  bool hasError = false;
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
  void dispose() {
    blockController.dispose();
    keyController.dispose();
    super.dispose();
  }

  void onEncodingChanged(String mode) {
    setState(() {
      encodingMode = mode;
      resultTitle = '';
      resultText = '';
      hasError = false;
    });
  }

  void onBlockChanged(String value) {
    setState(() {
    resultTitle = '';
    resultText = '';
    hasError = false;
  });
  }

  void onKeyChanged(String value) {
    setState(() {
    resultTitle = '';
    resultText = '';
    hasError = false;
  });
  }

  
  List<int> getInputBytes(String value) {
    if (encodingMode == 'Hex') {
    return hexToBytes(value);
    }

    return utf8.encode(value);
  }

  void onEncrypt() {
    final messageError = CipherValidator.validateDesMessage(
    blockController.text,
    isHex: encodingMode == 'Hex',
    );

    final keyError = CipherValidator.validateDesKey(
      keyController.text,
      isHex: encodingMode == 'Hex',
    );

    if (messageError != null || keyError != null) {
      setState(() {
        hasError = true;
        resultTitle = 'Encryption failed';
        resultText = messageError ?? keyError!;
      });
      return;
    }
    try {
      final block = getInputBytes(blockController.text);
      final key = getInputBytes(keyController.text);

      final des = DES(
        key: key,
        mode: DESMode.ECB,
        paddingType: DESPaddingType.None,
      );

      final encrypted = des.encrypt(block);

      setState(() {
        hasError = false;
        resultTitle = 'Block encrypted';
        resultText = bytesToHex(encrypted);
      });
    } catch (e) {
      setState(() {
        hasError = true;
        resultTitle = 'Encryption failed';
        resultText = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void onDecrypt() {
    final messageError = CipherValidator.validateDesMessage(
    blockController.text,
    isHex: true,
    );

    final keyError = CipherValidator.validateDesKey(
      keyController.text,
      isHex: encodingMode == 'Hex',
    );

    if (messageError != null || keyError != null) {
      setState(() {
        hasError = true;
        resultTitle = 'Decryption failed';
        resultText = messageError ?? keyError!;
      });
      return;
    }
    try {
      final block = hexToBytes(blockController.text);
      final key = getInputBytes(keyController.text);

      final des = DES(
        key: key,
        mode: DESMode.ECB,
        paddingType: DESPaddingType.None,
      );

      final decrypted = des.decrypt(block);

      setState(() {
        resultTitle = 'Block decrypted';
        resultText = encodingMode == 'Hex'
            ? bytesToHex(decrypted)
            : utf8.decode(decrypted, allowMalformed: true);
      });
    } catch (e) {
      setState(() {
      hasError = true;
      resultTitle = 'Decryption failed';
      resultText = e.toString().replaceFirst('Exception: ', '');
    });
    }
  }

  void onCopy() {
    Clipboard.setData(ClipboardData(text: resultText));
  }

  void onNavTap(int index) {
    setState(() {
      navIndex = index;
    });
  }
  List<int> hexToBytes(String hex) {
    final cleanHex = hex.replaceAll(RegExp(r'\s+'), '');

    if (!RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(cleanHex)) {
      throw Exception('Enter exactly 16 hexadecimal characters');
    }

    return List.generate(
      8,
      (i) => int.parse(
        cleanHex.substring(i * 2, i * 2 + 2),
        radix: 16,
      ),
    );
  }

  String bytesToHex(List<int> bytes) {
    return bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join()
        .toUpperCase();
  }

  void showError(String message) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: AppStyles.style14SemiBold.copyWith(
          color: Colors.white,
        ),
      ),
      backgroundColor: Colors.red.shade700,
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 3),
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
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
                    CipherFieldLabel(text: 'Input block - Text to Encrypt / Hex to Decrypt'),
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
                    InfoCard(),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText, isError: hasError,),
                    SizedBox(height: 16),
                    HowItWorksCard(howItWork: "Split → expand → substitute → permute.\nRepeat for 16 rounds, then apply the final permutation")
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
