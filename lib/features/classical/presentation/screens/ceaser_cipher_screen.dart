import 'package:flutter/material.dart';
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
import 'package:cipherlab/features/classical/presentation/widgets/how_it_works_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/learning_only_card.dart';
import 'package:flutter/services.dart';

class CaesarCipherScreen extends StatefulWidget {
  CaesarCipherScreen({super.key});

  @override
  State<CaesarCipherScreen> createState() => CaesarCipherScreenState();
}

class CaesarCipherScreenState extends State<CaesarCipherScreen> {
  TextEditingController textController = TextEditingController(
    text: 'HELLO WORLD',
  );
  TextEditingController shiftController = TextEditingController(text: '3');
  String resultText = 'KHOOR ZRUOG';
  String statusMessage = 'Encrypted successfully';

  String shiftAlphabet(String input, int shift) {
    int normalizedShift = ((shift % 26) + 26) % 26;
    StringBuffer buffer = StringBuffer();

    for (int i = 0; i < input.length; i++) {
      int code = input.codeUnitAt(i);
      if (code >= 65 && code <= 90) {
        int shifted = ((code - 65 + normalizedShift) % 26) + 65;
        buffer.writeCharCode(shifted);
      } else if (code >= 97 && code <= 122) {
        int shifted = ((code - 97 + normalizedShift) % 26) + 97;
        buffer.writeCharCode(shifted);
      } else {
        buffer.writeCharCode(code);
      }
    }

    return buffer.toString();
  }

  void handleEncrypt() {
    int shiftValue = int.tryParse(shiftController.text.trim()) ?? 3;
    setState(() {
      resultText = shiftAlphabet(textController.text, shiftValue);
      statusMessage = 'Encrypted successfully';
    });
  }

  void handleDecrypt() {
    int shiftValue = int.tryParse(shiftController.text.trim()) ?? 3;
    setState(() {
      resultText = shiftAlphabet(textController.text, -shiftValue);
      statusMessage = 'Decrypted successfully';
    });
  }

  void handleCopyResult() {
    Clipboard.setData(ClipboardData(text: resultText));
  }

  @override
  void dispose() {
    textController.dispose();
    shiftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundClr,
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Caesar cipher',
              onBack: () {
                Navigator.of(context).pop();
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CipherBreadcrumb(text: 'CLASSICAL / SHIFT CIPHER'),
                    SizedBox(height: 10),
                    CipherHeadline(
                      title: 'A little shift',
                      subtitle: 'A new secret',
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Move every letter through the alphabet',
                      style: AppStyles.style14Regular.copyWith(
                        color: AppColors.textSecondaryClr,
                      ),
                    ),
                    SizedBox(height: 18),
                    CipherFieldLabel(text: 'Plaintext / ciphertext'),
                    SizedBox(height: 8),
                    CipherTextField(
                      controller: textController,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Shift key · 1-25'),
                    SizedBox(height: 8),
                    CipherTextField(
                      controller: shiftController,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    CipherActionRow(
                      onEncrypt: handleEncrypt,
                      onDecrypt: handleDecrypt,
                    ),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: handleCopyResult),
                    SizedBox(height: 8),

                    CipherResultBox(title: statusMessage, result: resultText),
                    SizedBox(height: 14),
                    HowItWorksCard(),
                    SizedBox(height: 12),
                    LearningOnlyCard(
                      learningText: 'Caesar cipher is a basic educational method and is not secure for protecting sensitive data.',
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
