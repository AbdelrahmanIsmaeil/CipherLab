import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:cipherlab/features/classical/presentation/widgets/matrix_row.dart';
import 'package:flutter/material.dart';

class KeywordMatrixCard extends StatelessWidget {
  final List<String> cells;

  const KeywordMatrixCard({super.key, required this.cells});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryClr,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MatrixRow(letters: cells.sublist(0, 5)),
          MatrixRow(letters: cells.sublist(5, 10)),
          MatrixRow(letters: cells.sublist(10, 15)),
          MatrixRow(letters: cells.sublist(15, 20)),
          MatrixRow(letters: cells.sublist(20, 25)),
          SizedBox(height: 12),
          Text('I / J share one cell · X pads odd-length text', style: AppStyles.style10Regular),
        ],
      ),
    );
  }
}