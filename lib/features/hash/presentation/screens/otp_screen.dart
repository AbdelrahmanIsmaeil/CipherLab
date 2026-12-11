import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_field_label.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_text_field.dart';
import 'package:cipherlab/features/hash/data/services/o_t_p_service.dart';
import 'package:cipherlab/features/hash/presentation/widgets/hash_note_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/method_toggle.dart';
import 'package:cipherlab/features/hash/presentation/widgets/otp_code_card.dart';
import 'package:cipherlab/features/hash/presentation/widgets/verification_status_card.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/services.dart';
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final OTPService otpService = OTPService();

  final TextEditingController secretController =
      TextEditingController(
    text: 'GEZDGNBVGY3TQOJQGEZDGNBVGY3TQOJQ',
  );

  final TextEditingController codeController =
      TextEditingController();

  String selectedMethod = 'TOTP';
  String generatedCode = '';
  bool? isVerified;

  int counter = 0;
  int secondsRemaining = 30;

  Timer? timer;
  String get formattedCode {
    if (generatedCode.length != 6) return generatedCode;

    return '${generatedCode.substring(0, 3)} ${generatedCode.substring(3)}';
  }

  @override
  void initState() {
    super.initState();

    generateCode();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (selectedMethod == 'TOTP') {
          setState(() {
            secondsRemaining =
                otpService.getRemainingSeconds(secretController.text);

            generatedCode =
                otpService.generateTotp(secretController.text);
          });
        }
      },
    );
  }

  void generateCode() {
    final secret = secretController.text.trim();

    if (secret.isEmpty) return;

    setState(() {
      isVerified = null;

      if (selectedMethod == 'TOTP') {
        generatedCode = otpService.generateTotp(secret);
        secondsRemaining = otpService.getRemainingSeconds(secret);
      } else {
        generatedCode = otpService.generateHotp(secret, counter);
      }
    });
  }

  void verifyCode() {
    final secret = secretController.text.trim();
    final code = codeController.text.trim();

    if (secret.isEmpty || code.isEmpty || generatedCode.isEmpty) {
      return;
    }

    setState(() {
      if (selectedMethod == 'TOTP') {
        isVerified = otpService.verifyTotp(secret, code);
      } else {
        isVerified = otpService.verifyHotp(
          secret,
          code,
          counter,
        );

        if (isVerified == true) {
          counter++;
          generatedCode = otpService.generateHotp(secret, counter);
        }
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    secretController.dispose();
    codeController.dispose();
    super.dispose();
  }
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
                      selected: selectedMethod,
                      onChanged: (value) {
                        setState(() {
                        selectedMethod = value;
                        isVerified = null;
                        codeController.clear();
                      });
                      generateCode();
                      },
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Shared secret · Base32'),
                    CipherTextField(
                      controller: secretController,
                      onChanged: (value) {
                        generateCode();
                      },
                    ),
                    SizedBox(height: 16),
                    OtpCodeCard(
                      code: formattedCode,
                      secondsRemaining: selectedMethod == 'TOTP' ? secondsRemaining  : 0,
                      period: 30,
                      caption: selectedMethod == 'TOTP'
                                              ? '30-second period · SHA-1 · 6 digits'
                                              : 'Counter: $counter · SHA-1 · 6 digits',
                      onCopy:  () {
                        Clipboard.setData(
                          ClipboardData(text: generatedCode),
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    PrimaryArrowButton(
                      label: 'Generate code',
                      icon: Icons.refresh,
                      onTap: generateCode,
                    ),
                    SizedBox(height: 16),
                    HashNoteCard(
                      text:
                          selectedMethod == 'TOTP'
                          ? 'TIME-BASED OTP\nCode changes every 30 seconds. Remaining time: $secondsRemaining seconds'
                          : 'COUNTER-BASED OTP\nCode changes when the counter increases. Current counter: $counter',
                    ),
                    SizedBox(height: 16),
                    CipherFieldLabel(text: 'Enter code to verify'),
                    CipherTextField(
                      controller: codeController,
                      onChanged: (value) {
                        setState(() {
                          isVerified = null;
                        });
                      },
                    ),
                    SizedBox(height: 14),
                    CipherSecondaryButton(label: 'Verify code', onTap: verifyCode),
                    SizedBox(height: 16),
                    if (isVerified != null)
                    VerificationStatusCard(
                      isSuccess: isVerified!,
                      title:isVerified! ? 'Code verified'
                              : 'Invalid or expired code',
                      message: isVerified!  ? 'The OTP is valid'
                                            : 'The code is incorrect or outside the allowed time window',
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