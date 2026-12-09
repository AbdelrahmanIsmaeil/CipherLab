import 'package:cipherlab/features/asymmetric/presentation/widgets/info_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/key_pair_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_option_item.dart';
import 'package:cipherlab/features/hash/presentation/screens/hmac_screen.dart';
import 'package:cipherlab/features/hash/presentation/screens/otp_screen.dart';
import 'package:cipherlab/features/hash/presentation/screens/sha_256_screen.dart';
import 'package:flutter/material.dart';

class HashAuthenticationScreen extends StatelessWidget {
  const HashAuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Hash & authentication',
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
                    CipherBreadcrumb(text: 'Integrity / 04'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Verify the data.\nTrust the source',
                      subtitle:
                          'Explore fingerprints, authentication tags and codes.',
                    ),
                    SizedBox(height: 20),
                    KeyPairCard(
                      title: 'HASH  /  MAC  /  OTP',
                      subtitle: 'Different tools. One goal: confidence.',
                    ),
                    SizedBox(height: 16),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Sha256Screen()));
                      },
                      iconText: '#',
                      title: 'SHA-256',
                      subtitle: 'Create a 256-bit digital fingerprint',
                    ),
                    SizedBox(height: 16),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HmacScreen()));
                      },
                      iconText: 'Hm',
                      title: 'HMAC',
                      subtitle: 'Verify integrity with a shared secret',
                    ),
                    SizedBox(height: 16),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => OtpScreen()));
                      },
                      iconText: 'Ot',
                      title: 'One-time password',
                      subtitle: 'Explore a time-based code',
                    ),
                    SizedBox(height: 16),
                    InfoCard(
                      label: 'HOW IT WORKS',
                      text:
                          'Hashing is not encryption. HMAC authenticates a message, while an OTP helps authenticate a user.',
                    ),
                    SizedBox(height: 18),
                    PrimaryArrowButton(label: 'Explore SHA-256', 
                    onTap: () {
                      Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Sha256Screen(),
                      ),
                    );
                    }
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