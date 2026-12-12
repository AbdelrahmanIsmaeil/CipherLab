import 'package:cipherlab/features/asymmetric/presentation/viewmodels/hybrid_view_model.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/hybrid_output_box.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/hybrid_step_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/note_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_action_row.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:flutter/material.dart';

class HybridEncryptionScreen extends StatefulWidget {
  const HybridEncryptionScreen({super.key});

  @override
  State<HybridEncryptionScreen> createState() => HybridEncryptionScreenState();
}

class HybridEncryptionScreenState extends State<HybridEncryptionScreen> {
  HybridViewModel viewModel = HybridViewModel();

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CipherAppBar(
                  title: 'Hybrid encryption',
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
                        CipherBreadcrumb(text: 'AES + RSA / Better together'),
                        SizedBox(height: 14),
                        CipherHeadline(
                          title: 'Fast meets\nsecure exchange',
                          subtitle: 'AES protects your data. RSA protects its key.',
                        ),
                        SizedBox(height: 20),
                        CipherFieldLabel(text: 'Message'),
                        CipherTextField(
                          controller: viewModel.messageController,
                          onChanged: viewModel.onMessageChanged,
                        ),
                        SizedBox(height: 16),
                        HybridStepCard(
                          number: viewModel.steps[0].number,
                          title: viewModel.steps[0].title,
                          subtitle: viewModel.steps[0].subtitle,
                          isActive: viewModel.activeStep == 0,
                          onTap: () {
                            viewModel.selectStep(0);
                          },
                        ),
                        SizedBox(height: 12),
                        HybridStepCard(
                          number: viewModel.steps[1].number,
                          title: viewModel.steps[1].title,
                          subtitle: viewModel.steps[1].subtitle,
                          isActive: viewModel.activeStep == 1,
                          onTap: () {
                            viewModel.selectStep(1);
                          },
                        ),
                        SizedBox(height: 12),
                        HybridStepCard(
                          number: viewModel.steps[2].number,
                          title: viewModel.steps[2].title,
                          subtitle: viewModel.steps[2].subtitle,
                          isActive: viewModel.activeStep == 2,
                          onTap: () {
                            viewModel.selectStep(2);
                          },
                        ),
                        SizedBox(height: 16),
                        CipherActionRow(
                          onEncrypt: viewModel.encrypt,
                          onDecrypt: viewModel.decrypt,
                        ),
                        SizedBox(height: 20),
                        CipherOutputHeader(
                          label: 'OUTPUT / PACKAGE',
                          onCopy: viewModel.copy,
                        ),
                        SizedBox(height: 10),
                        if (viewModel.encryptedEnvelope != null &&
                            viewModel.resultTitle.contains('Encrypted'))
                          HybridOutputBox(
                            envelope: viewModel.encryptedEnvelope!,
                          )
                        else
                          CipherResultBox(
                            title: viewModel.resultTitle,
                            result: viewModel.resultText,
                            isError: viewModel.resultTitle.contains('Error') ||
                                      viewModel.resultTitle.contains('failed') ||
                                      viewModel.resultTitle.contains('No encrypted message'),
                          ),
                        SizedBox(height: 14),
                        NoteCard(
                          text:
                              'To decrypt: unwrap the AES key with your RSA private key, then verify and decrypt the payload.',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}