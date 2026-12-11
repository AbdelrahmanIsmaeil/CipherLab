import 'package:cipherlab/features/classical/presentation/screens/mono_alphabetic_cipher_screen.dart';
import 'package:cipherlab/features/classical/presentation/screens/play_fair_screen.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_option_item.dart';
import 'package:cipherlab/features/classical/presentation/widgets/classical_header.dart';
import 'package:cipherlab/features/classical/presentation/widgets/how_it_works_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/letter_shift_card.dart';
import 'package:cipherlab/features/classical/presentation/widgets/start_caesar_button.dart';
import 'package:cipherlab/features/classical/presentation/screens/transposition_cipher_screen.dart';
import 'package:flutter/material.dart';
import 'package:cipherlab/features/classical/presentation/screens/caesar_cipher_screen.dart';

class ClassicalEncryptionScreen extends StatelessWidget {
  const ClassicalEncryptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClassicalHeader(),
                SizedBox(height: 18),
                LetterShiftCard(),
                SizedBox(height: 18),
                CipherOptionItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CaesarCipherScreen(),
                      ),
                    );
                  },
                  iconText: 'Ca',
                  title: 'Caesar cipher',
                  subtitle: 'Shift letters by a fixed number',
                ),
                SizedBox(height: 16),
                CipherOptionItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MonoAlphabeticCipherScreen(),
                      ),
                    );
                  },
                  iconText: 'Mo',
                  title: 'Monoalphabetic',
                  subtitle: 'One alphabet, completely remapped',
                ),
                SizedBox(height: 16),
                CipherOptionItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PlayFairScreen()),
                    );
                  },
                  iconText: 'Pf',
                  title: 'Playfair cipher',
                  subtitle: 'Letter pairs meet a 5 × 5 grid',
                ),
                SizedBox(height: 16),
                CipherOptionItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TranspositionCipherScreen(),
                      ),
                    );
                  },

                  iconText: 'Tr',
                  title: 'Transposition',
                  subtitle: 'Same letters. A different order.',
                ),

                SizedBox(height: 18),
                HowItWorksCard(howItWork: 'Classical ciphers explain the foundations, but must never be used to protect real data',),
                SizedBox(height: 18),
                StartCaesarButton(),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
