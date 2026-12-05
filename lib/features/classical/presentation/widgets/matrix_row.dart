import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class MatrixRow extends StatelessWidget {
  final List<String> letters;

  const MatrixRow({super.key, required this.letters});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 25,
          alignment: Alignment.centerLeft,
          child: Text(letters[0], style: AppStyles.style18ExtraBold),
        ),
        Container(
          width: 34,
          height: 25,
          alignment: Alignment.centerLeft,
          child: Text(letters[1], style: AppStyles.style18ExtraBold),
        ),
        Container(
          width: 34,
          height: 25,
          alignment: Alignment.centerLeft,
          child: Text(letters[2], style: AppStyles.style18ExtraBold),
        ),
        Container(
          width: 34,
          height: 25,
          alignment: Alignment.centerLeft,
          child: Text(letters[3], style: AppStyles.style18ExtraBold),
        ),
        Container(
          width: 34,
          height: 25,
          alignment: Alignment.centerLeft,
          child: Text(letters[4], style: AppStyles.style18ExtraBold),
        ),
      ],
    );
  }
}