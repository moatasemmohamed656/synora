import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
// Three-option selector (for example ON / OFF / AUTO). UI only.

class SegmentedControl extends StatelessWidget {
  const SegmentedControl({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.selectedColor,
  });

  final List<String> options;
  final int selectedIndex;
  final Color selectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++)
            Expanded(
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: i == selectedIndex
                      ? selectedColor
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  options[i],
                  style: i == selectedIndex
                      ? AppTextStyles.button.copyWith(fontSize: 14)
                      : AppTextStyles.label.copyWith(
                          color: AppColors.textSecondary,
                        ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
