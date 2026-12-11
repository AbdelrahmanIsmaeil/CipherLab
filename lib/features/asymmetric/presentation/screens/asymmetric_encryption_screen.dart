import 'package:cipherlab/features/asymmetric/presentation/screens/hybrid_encryption_screen.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/info_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/key_pair_card.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/primary_arrow_button.dart';
import 'package:cipherlab/features/asymmetric/presentation/screens/rsa_cipher_screen.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_app_bar.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_breadcrumb.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_headline.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_option_item.dart';
import 'package:flutter/material.dart';

class AsymmetricEncryptionScreen extends StatelessWidget {
  const AsymmetricEncryptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CipherAppBar(
              title: 'Asymmetric & hybrid',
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
                    CipherBreadcrumb(text: 'Public-key / 03'),
                    SizedBox(height: 14),
                    CipherHeadline(
                      title: 'Two keys.\nMore possibilities',
                      subtitle:
                          'See how key pairs make secure exchange possible.',
                    ),
                    SizedBox(height: 20),
                    KeyPairCard(
                      title: 'PUBLIC  +  PRIVATE',
                      subtitle: 'Share a key. Keep the other one secret.',
                    ),
                    SizedBox(height: 16),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => RsaCipherScreen()));
                      },
                      iconText: 'Rs',
                      title: 'RSA',
                      subtitle: 'Public-key encryption · Toy demo',
                    ),
                    SizedBox(height: 16),
                    CipherOptionItem(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HybridEncryptionScreen()));
                      },
                      iconText: 'Hy',
                      title: 'Hybrid encryption',
                      subtitle: 'AES protects data · RSA protects keys',
                    ),
                    SizedBox(height: 16),
                    InfoCard(
                      label: 'HOW IT WORKS',
                      text:
                          'Hybrid encryption combines fast symmetric encryption with public-key key exchange.',
                    ),
                    SizedBox(height: 18),
                    PrimaryArrowButton(label: 'Explore hybrid', 
                    onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HybridEncryptionScreen()));
                      },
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