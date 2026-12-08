import 'package:cipherlab/features/asymmetric/presentation/widgets/info_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/key_pair_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_option_item.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_primary_button.dart';
import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  final void Function()? onBackToLab;

  const HistoryScreen({super.key, this.onBackToLab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'History',
              onBack: onBackToLab,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CipherBreadcrumb(text: 'RECENT EXPERIMENTS / DEMO'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Small experiments.\nLasting discoveries',
                      subtitle:
                          'Sample activity from the lab. Tap an entry to explore.',
                    ),
                    SizedBox(height: 16),
                    KeyPairCard(
                      title: '03  EXPERIMENTS',
                      subtitle: 'A quick way back to the ideas you explored.',
                    ),
                    SizedBox(height: 14),
                    CipherOptionItem(
                      iconText: 'Ae',
                      title: 'AES',
                      subtitle: 'Sample block · Encrypted successfully',
                    ),
                    SizedBox(height: 14),
                    CipherOptionItem(
                      iconText: '#',
                      title: 'SHA-256',
                      subtitle: 'abc · 256-bit fingerprint',
                    ),
                    SizedBox(height: 14),
                    CipherOptionItem(
                      iconText: 'Ca',
                      title: 'Caesar cipher',
                      subtitle: 'HELLO WORLD → KHOOR ZRUOG',
                    ),
                    SizedBox(height: 14),
                    InfoCard(
                      label: 'HOW IT WORKS',
                      text:
                          'This is a sample activity list for the prototype, not a saved record of your sessions.',
                    ),
                    SizedBox(height: 14),
                    CipherPrimaryButton(
                      label: 'Back to the lab',
                      onTap: onBackToLab,
                    ),
                    SizedBox(height: 80),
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