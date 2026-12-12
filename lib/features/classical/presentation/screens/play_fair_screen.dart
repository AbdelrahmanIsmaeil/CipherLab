import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/classical/presentation/widgets/keyword_matrix_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/learning_only_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/play_fair_cipher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PlayFairScreen extends StatefulWidget {
  const PlayFairScreen({super.key});

  @override
  State<PlayFairScreen> createState() => _PlayFairScreenState();
}

class _PlayFairScreenState extends State<PlayFairScreen> {
  bool isError = false;
  TextEditingController textController = TextEditingController(
    text: 'INSTRUMENTS',
  );
  TextEditingController keywordController = TextEditingController(
    text: 'MONARCH',
  );

  List<String> cells = [];
  String resultTitle = '';
  String resultText = '';

  @override
  void initState() {
    super.initState();
    cells = PlayFairCipher.buildMatrix(keywordController.text);
    onEncrypt();
  }

  @override
  void dispose() {
    textController.dispose();
    keywordController.dispose();
    super.dispose();
  }

  void onKeywordChanged(String value) {
    setState(() {
      cells = PlayFairCipher.buildMatrix(value);
      resultText = '';
      resultTitle = 'Ready to encrypt or decrypt';
      isError = false;
    });
  }

  void onTextChanged(String value) {
    setState(() {
    resultText = '';
    resultTitle = 'Ready to encrypt or decrypt';
    isError = false;
  });
  }
  

  void onEncrypt() {
    final messageError =
      CipherValidator.validatePlayfairMessage(textController.text);

  final keyError =
      CipherValidator.validatePlayfairKey(keywordController.text);

  setState(() {
    if (messageError != null || keyError != null) {
      resultText = '';
      resultTitle = messageError ?? keyError!;
      isError = true;
      return;
    }

      resultText = PlayFairCipher.encrypt(
        textController.text,
        keywordController.text,
      );
      resultTitle = 'Encrypted successfully';
      isError = false;
    });
  }

  void onDecrypt() {
    final messageError = CipherValidator.validatePlayfairMessage(
    textController.text,
    isDecrypt: true,
  );

  final keyError =
      CipherValidator.validatePlayfairKey(keywordController.text);

  setState(() {
    if (messageError != null || keyError != null) {
      resultText = '';
      resultTitle = messageError ?? keyError!;
      isError = true;
      return;
    }
      resultText = PlayFairCipher.decrypt(
        textController.text,
        keywordController.text,
      );
      resultTitle = 'Decrypted successfully';
      isError = false;
    });
  }

  void onCopy() {
    if (resultText.isEmpty || isError) return;
    Clipboard.setData(ClipboardData(text: resultText));
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Playfair cipher',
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
                    CipherBreadcrumb(text: 'Classical / Digraph cipher'),
                    SizedBox(height: 12),
                    CipherHeadline(
                      title: 'Two letters\nOne clever grid',
                      subtitle: 'Encrypt pairs using a keyword matrix',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Plaintext / ciphertext'),
                    CipherTextField(
                      controller: textController,
                      onChanged: onTextChanged,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Keyword'),
                    CipherTextField(
                      controller: keywordController,
                      onChanged: onKeywordChanged,
                    ),
                    SizedBox(height: 16),
                    KeywordMatrixCard(cells: cells),
                    SizedBox(height: 16),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText, isError: isError,),
                    SizedBox(height: 16),
                    LearningOnlyCard(
                      learningText: 'Frequency Analysis Of Letter Pairs',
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