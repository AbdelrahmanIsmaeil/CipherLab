import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/symmetric/presentation/widgets/authenticated.dart';
import 'package:cipherlab/features/symmetric/presentation/widgets/last_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cryptography/cryptography.dart';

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
  String resultTitle = '';
  String resultText = '';
  bool isError = false;

  SecretBox? lastSecretBox;

  AesGcm getAlgorithm() {
    switch (keySize) {
      case 128:
        return AesGcm.with128bits();
      case 192:
        return AesGcm.with192bits();
      case 256:
        return AesGcm.with256bits();
      default:
        throw FormatException('Invalid AES key size');
    }
  }

  void onKeySizeChanged(int size) {
    setState(() {
      isError = false;
      keySize = size;
      keyController.text = '00' * (size ~/ 8);
      lastSecretBox = null;
      resultTitle = '';
      resultText = '';
    });
  }

  List<int> hexToBytes(String hex) {
    hex = hex.replaceAll(RegExp(r'\s+'), '');

    if (hex.isEmpty ||
        hex.length.isOdd ||
        !RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      throw FormatException('Invalid hexadecimal data');
    }

    return [
      for (int i = 0; i < hex.length; i += 2)
        int.parse(hex.substring(i, i + 2), radix: 16),
    ];
  }

  List<int> getKeyBytes() {
    final key = hexToBytes(keyController.text);

    if (key.length != keySize ~/ 8) {
      throw FormatException('Invalid AES-$keySize key length');
    }

    return key;
  }

  String bytesToHex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join().toUpperCase();

  Future<void> onEncrypt() async {
    final messageError =
      CipherValidator.validateAesMessage(blockController.text);

    final keyError =
        CipherValidator.validateAesKey(keyController.text, keySize);

    if (messageError != null || keyError != null) {
      setState(() {
        isError = true;
        resultTitle = 'Encryption failed';
        resultText = messageError ?? keyError!;
      });
      return;
    }
    try {
      final plainText = hexToBytes(blockController.text);
      final keyBytes = getKeyBytes();

      final algorithm = getAlgorithm();
      final secretKey = SecretKey(keyBytes);
      final nonce = algorithm.newNonce();

      final secretBox = await algorithm.encrypt(
        plainText,
        secretKey: secretKey,
        nonce: nonce,
      );

      if (!mounted) return;
      setState(() {
      isError = false;
      resultTitle = 'Encrypted · AES-$keySize-GCM';
      resultText =
          'Plaintext:\n${bytesToHex(plainText)}\n\n'
          'Ciphertext:\n${bytesToHex(secretBox.cipherText)}\n\n'
          'Nonce:\n${bytesToHex(secretBox.nonce)}\n\n'
          'Authentication Tag:\n${bytesToHex(secretBox.mac.bytes)}';

      lastSecretBox = secretBox;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
      isError = true;
      resultTitle = 'Encryption failed';
      resultText = e.toString();
    });
    }
  }

  Future<void> onDecrypt() async {
    final messageError =
    CipherValidator.validateAesCipherText(blockController.text);
    final keyError =
        CipherValidator.validateAesKey(keyController.text, keySize);
    if (messageError != null || keyError != null) {
      setState(() {
        isError = true;
        resultTitle = 'Decryption failed';
        resultText = messageError ?? keyError!;
      });
      return;
    }
    try {
      if (lastSecretBox == null) {
        setState(() {
            isError = true;
            resultTitle = 'Decryption failed';
            resultText = 'Please encrypt data first before decrypting.';
          });
        return;
      }

      final cipherText = hexToBytes(blockController.text);
      final keyBytes = getKeyBytes();

      final algorithm = getAlgorithm();

      final secretKey = SecretKey(keyBytes);

      final secretBox = SecretBox(
        cipherText,
        nonce: lastSecretBox!.nonce,
        mac: lastSecretBox!.mac,
      );

      final decrypted = await algorithm.decrypt(
        secretBox,
        secretKey: secretKey,
      );

      if (!mounted) return;

      setState(() {
        isError = false;
        resultTitle = 'Decrypted · AES-$keySize-GCM';

        resultText =
            'Recovered Plaintext:\n${bytesToHex(decrypted)}';
      });
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() {
        isError = true;
        resultTitle = 'Decryption failed';
        resultText = e.message;
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          isError = true;
          resultTitle = 'Decryption failed';
          resultText = 'Data authentication failed';
        });
      }
    }
  }

  void onCopy() {
    if (resultText.isEmpty) {
      return;
    }

    Clipboard.setData(
      ClipboardData(text: resultText),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied successfully'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    blockController.dispose();
    keyController.dispose();
    super.dispose();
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
                      title: 'Serious security\nMade tangible',
                      subtitle: 'Experiment with the Rijndael block cipher',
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
                        children: [128, 192, 256].map((size) {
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
                      onChanged: null,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Secret key · $keySize-bit hex'),
                    CipherTextField(
                      controller: keyController,
                      onChanged: null,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Encryption mode'),
                    SizedBox(height: 10),
                    Authenticated(),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText, isError: isError,),
                    SizedBox(height: 16),
                    LastContainer(),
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
