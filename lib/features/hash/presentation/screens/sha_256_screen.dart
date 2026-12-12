import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/info_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/hash/presentation/viewmodels/sha256_view_model.dart';
import 'package:cipherlab/features/hash/presentation/widgets/digest_info_row.dart';
import 'package:cipherlab/features/hash/presentation/widgets/hash_input_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/hash_note_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Sha256Screen extends StatefulWidget {
  const Sha256Screen({super.key});

  @override
  State<Sha256Screen> createState() => _Sha256ScreenState();
}

class _Sha256ScreenState extends State<Sha256Screen> {
  late final Sha256ViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Sha256ViewModel();
  }
  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'SHA-256',
              onBack: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 24, 24, 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'Hashing / Digital fingerprints'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Tiny input\nUnique imprint',
                      subtitle: 'Turn any message into a fixed-length digest.',
                    ),
                    SizedBox(height: 20),
                    HashInputCard(
                      input: viewModel.inputController.text,
                      algorithm: 'SHA-256',
                      caption: '256 bits. One fingerprint',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Text input · UTF-8'),
                    CipherTextField(
                      controller: viewModel.inputController,
                      onChanged: viewModel.onInputChanged,
                      borderColor: AppColors.primaryClr,
                    ),
                    SizedBox(height: 14),
                    PrimaryArrowButton(label: 'Generate hash',
                    onTap: () {
                      setState(() {
                        viewModel.generateHash();
                      });
                    }
                    ),
                    SizedBox(height: 20),
                    CipherOutputHeader(
                      label: 'OUTPUT / HEX',
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(text: viewModel.hashResult),
                        );
                      },
                    ),
                    SizedBox(height: 10),
                    CipherResultBox(
                      title: viewModel.hashResult.isEmpty
                          ? 'Waiting for input'
                          : viewModel.hashResult == 'Message is required'
                              ? 'Validation Error'
                              : 'SHA-256 digest generated',
                      result: viewModel.hashResult.isEmpty
                          ? 'Your hash will appear here'
                          : viewModel.hashResult,
                      isError: viewModel.hashResult == 'Message is required',
                    ),
                    SizedBox(height: 14),
                    DigestInfoRow(
                      title: '256 bits',
                      detail: '64 hex characters',
                    ),
                    SizedBox(height: 14),
                    InfoCard(
                      label: 'HOW IT WORKS',
                      text:
                          'Change even one character and the digest changes dramatically. This is called the avalanche effect.',
                    ),
                    SizedBox(height: 14),
                    HashNoteCard(
                      text:
                          'Hashing is one-way, not encryption. SHA-256 alone is not a password-storage scheme.',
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