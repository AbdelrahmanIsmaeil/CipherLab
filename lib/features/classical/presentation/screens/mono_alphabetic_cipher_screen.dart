import 'dart:math';

import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/classical/presentation/widgets/learning_only_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/mono_alphabet_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MonoAlphabeticCipherScreen extends StatefulWidget {
  const MonoAlphabeticCipherScreen({super.key});

  @override
  State<MonoAlphabeticCipherScreen> createState() =>
      MonoAlphabeticCipherScreenState();
}

class MonoAlphabeticCipherScreenState
    extends State<MonoAlphabeticCipherScreen> {
  bool isError = false;
  TextEditingController inputController = TextEditingController(
    text: 'HELLO WORLD',
  );

  String plainAlphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  String cipherAlphabet = 'QWERTYUIOPASDFGHJKLZXCVBNM';
  String outputText = 'ITSSG VGKSR';
  String statusText = 'Encrypted successfully';

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void shuffleAlphabet() {
    List<String> letters = plainAlphabet.split('');
    letters.shuffle(Random());
    setState(() {
      cipherAlphabet = letters.join();
      outputText = transformText(inputController.text, true);
      statusText = 'Encrypted successfully';
    });
  }

  String transformText(String text, bool encryptMode) {
    StringBuffer result = StringBuffer();
    String sourceMap = encryptMode ? plainAlphabet : cipherAlphabet;
    String targetMap = encryptMode ? cipherAlphabet : plainAlphabet;

    for (int i = 0; i < text.length; i++) {
      String ch = text[i];
      String upperCh = ch.toUpperCase();
      int idx = sourceMap.indexOf(upperCh);

      if (idx != -1) {
        String mapped = targetMap[idx];
        bool isLower = ch != upperCh;
        result.write(isLower ? mapped.toLowerCase() : mapped);
      } else {
        result.write(ch);
      }
    }

    return result.toString();
  }

  void handleEncrypt() {
    final messageError =
      CipherValidator.validateMonoMessage(inputController.text);

  final alphabetError =
      CipherValidator.validateMonoAlphabet(cipherAlphabet);

  setState(() {
    if (messageError != null || alphabetError != null) {
      outputText = '';
      statusText = messageError ?? alphabetError!;
      isError = true;
      return;
    }
      outputText = transformText(inputController.text, true);
      statusText = 'Encrypted successfully';
      isError = false;
    });
  }

  void handleDecrypt() {
    final messageError =
      CipherValidator.validateMonoMessage(inputController.text);

  final alphabetError =
      CipherValidator.validateMonoAlphabet(cipherAlphabet);

  setState(() {
    if (messageError != null || alphabetError != null) {
      outputText = '';
      statusText = messageError ?? alphabetError!;
      isError = true;
      return;
    }
      outputText = transformText(inputController.text, false);
      statusText = 'Decrypted successfully';
      isError = false;
    });
  }

  void handleCopy() {
    Clipboard.setData(ClipboardData(text: outputText));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CipherAppBar(
              title: 'Monoalphabetic',
              onBack: () {
                Navigator.of(context).pop();
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'CLASSICAL / SUBSTITUTION'),
                    SizedBox(height: 10),
                    CipherHeadline(
                      title: 'Same letters\nNew identities',
                      subtitle: 'Map each letter to one unique replacement',
                    ),
                    SizedBox(height: 22),
                    CipherFieldLabel(text: 'Plaintext / ciphertext'),
                    SizedBox(height: 8),
                    CipherTextField(
                      controller: inputController,
                      onChanged: (value) {
                        setState(() {
                          outputText = transformText(value, true);
                          statusText = 'Encrypted successfully';
                        });
                      },
                    ),
                    SizedBox(height: 16),
                    MonoAlphabetCard(
                      plainTopRow: plainAlphabet.substring(0, 13),
                      plainBottomRow: plainAlphabet.substring(13, 26),
                      cipherTopRow: cipherAlphabet.substring(0, 13),
                      cipherBottomRow: cipherAlphabet.substring(13, 26),
                    ),
                    SizedBox(height: 14),
                    CipherSecondaryButton(
                      label: 'Shuffle alphabet',
                      onTap: shuffleAlphabet,
                    ),
                    SizedBox(height: 12),
                    CipherActionRow(
                      onEncrypt: handleEncrypt,
                      onDecrypt: handleDecrypt,
                    ),
                    SizedBox(height: 22),
                    CipherOutputHeader(onCopy: handleCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: statusText, result: outputText, isError: isError,),
                    SizedBox(height: 16),
                    LearningOnlyCard(
                      learningText: 'A valid key uses all 26 letters exactly once. Frequency analysis can still break this cipher',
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
