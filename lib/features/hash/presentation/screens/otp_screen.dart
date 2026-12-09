import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/hash/presentation/widgets/hash_note_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/method_toggle.dart';
import 'package:cipherlab/features/hash/presentation/widgets/otp_code_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/verification_status_card.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'One-time password',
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
                    CipherBreadcrumb(text: 'Authentication / OTP'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Here for\na moment',
                      subtitle: 'See how time creates a one-time code.',
                    ),
                    SizedBox(height: 20),
                    CipherFieldLabel(text: 'Generation method'),
                    MethodToggle(
                      options: ['TOTP', 'HOTP'],
                      selected: 'TOTP',
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Shared secret · Base32'),
                    CipherTextField(
                      controller: TextEditingController(
                        text: 'GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ',
                      ),
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 16),
                    OtpCodeCard(
                      code: '287 082',
                      secondsRemaining: 1,
                      period: 30,
                      caption: '30-second period · SHA-1 · 6 digits',
                      onCopy: () {},
                    ),
                    SizedBox(height: 16),
                    PrimaryArrowButton(
                      label: 'Generate code',
                      icon: Icons.refresh,
                      onTap: () {},
                    ),
                    SizedBox(height: 16),
                    HashNoteCard(
                      text:
                          'SIMULATED CLOCK · Unix time 59 seconds\nRFC 6238 example. Advance time to see a new code.',
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Enter code to verify'),
                    CipherTextField(
                      controller: TextEditingController(text: '287082'),
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 14),
                    CipherSecondaryButton(label: 'Verify code', onTap: () {}),
                    SizedBox(height: 16),
                    VerificationStatusCard(
                      isSuccess: true,
                      title: 'Code verified',
                      message: 'Valid for the current time window.',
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