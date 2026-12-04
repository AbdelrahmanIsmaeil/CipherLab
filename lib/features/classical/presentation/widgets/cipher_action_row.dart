import 'package:cipherlab/features/classical/presentation/widgets/cipher_primary_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:flutter/material.dart';

class CipherActionRow extends StatelessWidget {
  final void Function()? onEncrypt;
  final void Function() onDecrypt;

  const CipherActionRow({super.key, required this.onEncrypt, required this.onDecrypt});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CipherPrimaryButton(label: 'Encrypt', onTap: onEncrypt)),
        SizedBox(width: 10),
        Expanded(child: CipherSecondaryButton(label: 'Decrypt', onTap: onDecrypt)),
      ],
    );
  }
}