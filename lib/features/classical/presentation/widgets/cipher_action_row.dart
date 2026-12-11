import 'package:cipherlab/features/classical/presentation/widgets/cipher_primary_button.dart';
import 'package:cipherlab/features/classical/presentation/widgets/cipher_secondary_button.dart';
import 'package:flutter/material.dart';

class CipherActionRow extends StatefulWidget {
  final void Function() onEncrypt;
  final void Function() onDecrypt;

  const CipherActionRow({super.key, required this.onEncrypt, required this.onDecrypt});

  @override
  State<CipherActionRow> createState() => _CipherActionRowState();
}

class _CipherActionRowState extends State<CipherActionRow> {
  int selectedButton = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CipherPrimaryButton(label: 'Encrypt', isSelected: selectedButton == 0, 
        onTap: () {
              setState(() {
                selectedButton = 0;
              });
              widget.onEncrypt();
            },
          ),
        ),
        SizedBox(width: 10),
        Expanded(child: CipherSecondaryButton(label: 'Decrypt', isSelected: selectedButton == 1, 
        onTap: () {
            setState(() {
                selectedButton = 1;
              });
              widget.onDecrypt();
            },
        )),
      ],
    );
  }
}