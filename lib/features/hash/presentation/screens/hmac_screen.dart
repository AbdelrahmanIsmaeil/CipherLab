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

class HmacScreen extends StatelessWidget {
  const HmacScreen({super.key});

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
                      title: 'Trust the message.\nVerify its origin',
                      subtitle: 'A shared secret makes integrity verifiable.',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Message · UTF-8'),
                    CipherTextField(
                      controller: TextEditingController(text: 'hello'),
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Secret key · UTF-8'),
                    CipherTextField(
                      controller: TextEditingController(text: 'secret'),
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    PrimaryArrowButton(label: 'Generate HMAC', onTap: () {}),
                    SizedBox(height: 20),
                    CipherOutputHeader(
                      label: 'OUTPUT / HEX',
                      onCopy: () {},
                    ),
                    SizedBox(height: 10),
                    CipherResultBox(
                      title: 'Authentication tag generated',
                      result:
                          '88aab3ede8d3adf94d26ab90d3bafd4a\n2083070c3bcce9c014ee04a443847c0b',
                    ),
                    SizedBox(height: 16),
                    VerifyTagCard(
                      tag: '00000000…00000000',
                      caption: '64 zeroes · abbreviated for display',
                      onVerify: () {},
                    ),
                    SizedBox(height: 16),
                    VerificationStatusCard(
                      title: 'Verification failed',
                      message:
                          'The received tag does not match. Check the message and secret, then try again.',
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