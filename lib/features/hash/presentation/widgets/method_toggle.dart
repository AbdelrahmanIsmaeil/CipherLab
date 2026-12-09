import 'package:cipherlab/core/themes/app_colors.dart';
import 'package:cipherlab/core/themes/app_styles.dart';
import 'package:flutter/material.dart';

class MethodToggle extends StatelessWidget {
  final List<String> options;
  final String selected;
  final void Function(String)? onChanged;

  const MethodToggle({
    super.key,
    required this.options,
    required this.selected,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surfaceClr,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderClr),
      ),
      child: Row(
        children: [
          for (int i = 0; i < options.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  if (onChanged != null) {
                    onChanged!(options[i]);
                  }
                },
                child: Container(
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: options[i] == selected
                        ? AppColors.primaryClr
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    options[i],
                    style: AppStyles.style14Bold.copyWith(
                      color: options[i] == selected
                          ? AppColors.onPrimaryClr
                          : AppColors.textSecondaryClr,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}