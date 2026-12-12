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
import 'package:cipherlab/features/classical/presentation/widgets/learning_only_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cipherlab/core/utils/validators/cipher_validator.dart';

class TranspositionCipherScreen extends StatefulWidget {
  const TranspositionCipherScreen({super.key});

  @override
  State<TranspositionCipherScreen> createState() =>
      TranspositionCipherScreenState();
}

class TranspositionCipherScreenState extends State<TranspositionCipherScreen> {
  bool isError = false;
  TextEditingController textController = TextEditingController(
    text: 'ATTACKATDAWN',
  );
  TextEditingController keyController = TextEditingController(text: '3 1 4 2');

  List<int> keys = [3, 1, 4, 2];
  List<List<String>> rows = [
    ['A', 'T', 'T', 'A'],
    ['C', 'K', 'A', 'T'],
    ['D', 'A', 'W', 'N'],
  ];
  String resultTitle = 'Ready to encrypt or decrypt';
  String resultText = '';

  @override
  void dispose() {
    textController.dispose();
    keyController.dispose();
    super.dispose();
  }

  List<int> readKeys() {
    final trimmedKey = keyController.text.trim();

    final parts = trimmedKey.contains(RegExp(r'\s'))
        ? trimmedKey.split(RegExp(r'\s+'))
        : trimmedKey.split('');
    List<int> list = [];
    for (String part in parts) {
      int? n = int.tryParse(part);
      if (n != null && n >= 1) {
        list.add(n);
      }
    }
    return list;
  }
  
  List<List<String>> makeRows(String text, int cols) {
    List<List<String>> grid = [];

    if (cols <= 0 || text.isEmpty) return grid;

    for (int i = 0; i < text.length; i += cols) {
      int end = (i + cols < text.length) ? i + cols : text.length;
      grid.add(text.substring(i, end).split(''));
    }

    return grid;
  }

  void syncGrid(String _) {
    setState(() {
    final keyError =
        CipherValidator.validateColumnarKey(keyController.text);

    if (keyError != null) {
      keys = [];
      rows = [];
    } else {
      keys = readKeys();

      String clean = textController.text
          .replaceAll(RegExp(r'\s+'), '')
          .toUpperCase();

      rows = makeRows(clean, keys.length);
    }
      resultText = '';
      resultTitle = 'Ready to encrypt or decrypt';
      isError = false;
    });
  }

  void onEncrypt() {
    final error = validateInputs();

    if (error != null) {
      setState(() {
        resultText = '';
        resultTitle = error;
        isError = true;
      });
      return;
    }
    keys = readKeys();
    String clean = textController.text
        .replaceAll(RegExp(r'\s+'), '')
        .toUpperCase();
    rows = makeRows(clean, keys.length);

    List<int> sorted = List<int>.from(keys)..sort();
    String out = '';
    for (int k in sorted) {
      int col = keys.indexOf(k);
      if (col != -1) {
        for (List<String> r in rows) {
          if (col < r.length) out += r[col];
        }
      }
    }

    setState(() {
      resultTitle = 'Encrypted successfully';
      resultText = out;
      isError = false;
    });
  }

  void onDecrypt() {
    final error = validateInputs();

    if (error != null) {
      setState(() {
        resultText = '';
        resultTitle = error;
        isError = true;
      });
      return;
    }
    keys = readKeys();
    String cipher = textController.text
        .replaceAll(RegExp(r'\s+'), '')
        .toUpperCase();
    int cols = keys.length;
    int rowCount = cipher.isEmpty ? 0 : (cipher.length / cols).ceil();
    int rem = cipher.isEmpty ? 0 : cipher.length % cols;

    List<List<String>> grid = List<List<String>>.generate(
      rowCount,
      (_) => List<String>.filled(cols, ''),
    );

    List<int> sorted = List<int>.from(keys)..sort();
    int idx = 0;
    for (int k in sorted) {
    int col = keys.indexOf(k);
    int height = (rem != 0 && col >= rem) ? rowCount - 1 : rowCount;
    for (int r = 0; r < height && idx < cipher.length; r++) {
      grid[r][col] = cipher[idx++];
    }
  }

    String plain = grid.map((row) => row.join()).join();
    setState(() {
      rows = grid;
      resultTitle = 'Decrypted successfully';
      resultText = plain;
      isError = false;
    });
  }
  String? validateInputs() {
    final messageError =
        CipherValidator.validateColumnarMessage(textController.text);

    final keyError =
        CipherValidator.validateColumnarKey(keyController.text);

    return messageError ?? keyError;
  }

  void onCopy() {
    if (resultText.isEmpty || isError) return;
    Clipboard.setData(ClipboardData(text: resultText));
  }

  List<Widget> buildGridChildren() {
    List<Widget> children = [
      Row(
        children: [
          for (int k in keys)
            Expanded(
              child: Text(
                '$k',
                textAlign: TextAlign.center,
                style: AppStyles.style16ExtraBold.copyWith(
                  color: AppColors.backgroundClr,
                ),
              ),
            ),
        ],
      ),
    ];

    for (List<String> r in rows) {
      children.add(SizedBox(height: 10));
      children.add(
        Row(
          children: [
            for (int c = 0; c < keys.length; c++)
              Expanded(
                child: Text(
                  c < r.length ? r[c] : '',
                  textAlign: TextAlign.center,
                  style: AppStyles.style16ExtraBold.copyWith(
                    color: AppColors.backgroundClr,
                  ),
                ),
              ),
          ],
        ),
      );
    }

    List<int> sorted = List<int>.from(keys)..sort();
    children.add(SizedBox(height: 16));
    children.add(
      Text(
        'READ COLUMNS  ${sorted.join(' ➔ ')}',
        style: AppStyles.style11Bold.copyWith(
          color: AppColors.backgroundClr,
          letterSpacing: 0.8,
        ),
      ),
    );
    return children;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundClr,
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Transposition',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'CLASSICAL / COLUMNAR CIPHER'),
                    SizedBox(height: 12),
                    CipherHeadline(
                      title: 'Change the order\nNot the letters',
                      subtitle: 'Write in rows, Read columns by key order',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Plaintext / ciphertext'),
                    SizedBox(height: 8),
                    CipherTextField(
                      controller: textController,
                      onChanged: syncGrid,
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(
                      text: 'Column order - a permutation of 1 to 4',
                    ),
                    SizedBox(height: 8),
                    CipherTextField(
                      controller: keyController,
                      onChanged: syncGrid,
                    ),
                    SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.primaryClr,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: buildGridChildren(),
                      ),
                    ),
                    SizedBox(height: 18),
                    CipherActionRow(onEncrypt: onEncrypt, onDecrypt: onDecrypt),
                    SizedBox(height: 20),
                    CipherOutputHeader(onCopy: onCopy),
                    SizedBox(height: 10),
                    CipherResultBox(title: resultTitle, result: resultText,  isError: isError,),
                    SizedBox(height: 16),
                    LearningOnlyCard(
                      learningText: 'Transposition changes position, not identity. Letter frequencies remain unchanged',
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
