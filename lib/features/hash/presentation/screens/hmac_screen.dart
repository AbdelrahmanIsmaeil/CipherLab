import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_output_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_result_box.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/hash/presentation/widgets/verification_status_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/verify_tag_card.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/features/hash/data/services/hmac_service.dart';
import 'package:flutter/services.dart';

class HmacScreen extends StatefulWidget {
  const HmacScreen({super.key});

  @override
  State<HmacScreen> createState() => _HmacScreenState();
}

class _HmacScreenState extends State<HmacScreen> {
  final HmacService hmacService = HmacService();

  final TextEditingController messageController =
      TextEditingController(text: 'hello');

  final TextEditingController keyController =
      TextEditingController(text: 'secret');

  String generatedHmac = '';
  bool? isVerified;
  String resultError = '';

  void generateHmac() {
    final messageError =
      CipherValidator.validateHmacMessage(messageController.text);

    final keyError =
        CipherValidator.validateHmacKey(keyController.text);

    if (messageError != null || keyError != null) {
      setState(() {
        generatedHmac = '';
        resultError = messageError ?? keyError!;
        isVerified = null;
      });
      return;
    }
    setState(() {
      resultError = '';
      generatedHmac = hmacService.generateHmac(
        messageController.text,
        keyController.text,
      );

      isVerified = null;
    });
  }

  void verifyHmac() {
    if (generatedHmac.isEmpty) return;

    setState(() {
      isVerified = hmacService.verifyHmac(
        messageController.text,
        keyController.text,
        generatedHmac,
      );
    });
  }

  @override
  void dispose() {
    messageController.dispose();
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
              title: 'HMAC',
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
                    CipherBreadcrumb(text: 'Authentication / HMAC-SHA256'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Trust the message\nVerify its origin',
                      subtitle: 'A shared secret makes integrity verifiable.',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Message · UTF-8'),
                    CipherTextField(
                      controller: messageController,
                      onChanged: (value) {
                        setState(() {
                          resultError = '';
                          isVerified = null;
                        });
                      },
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Secret key · UTF-8'),
                    CipherTextField(
                      controller: keyController,
                      onChanged: (value) {
                        setState(() {
                          resultError = '';
                          isVerified = null;
                        });
                      },
                    ),
                    SizedBox(height: 16),
                    PrimaryArrowButton(label: 'Generate HMAC', onTap: generateHmac),
                    SizedBox(height: 20),
                    CipherOutputHeader(
                      label: 'OUTPUT / HEX',
                      onCopy: () {
                        if (generatedHmac.isNotEmpty) {
                          Clipboard.setData(
                            ClipboardData(text: generatedHmac),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    CipherResultBox(
                      title: resultError.isNotEmpty
                            ? 'Validation Error'
                            : generatedHmac.isEmpty
                                ? 'Waiting for input'
                                : 'Authentication tag generated',
                        result: resultError.isNotEmpty
                            ? resultError
                            : generatedHmac.isEmpty
                                ? 'Your HMAC will appear here'
                                : generatedHmac,
                        isError: resultError.isNotEmpty,
                    ),
                    SizedBox(height: 16),
                    VerifyTagCard(
                      tag: generatedHmac.isEmpty
                            ? 'Generate HMAC first'
                            : generatedHmac,
                      caption: 'Original authentication tag',
                      onVerify: verifyHmac,
                    ),
                    SizedBox(height: 16),
                    if (isVerified != null)
                    VerificationStatusCard(
                      isSuccess: isVerified!,
                      title: isVerified! ? 'Verification successful' : 'Verification failed',
                      message: isVerified!
                          ? 'The message and secret key are valid. Integrity verified.'
                          : 'The tag does not match. The message or secret key may have changed.',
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