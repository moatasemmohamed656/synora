import 'buzzer_test_row.dart';
import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/toggle_row.dart';

// Ventilation switch and buzzer test in one card. UI only.

class VentilationCard extends StatelessWidget {
  const VentilationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          ToggleRow(
            title: 'Ventilation fan',
            subtitle: 'Starts automatically on gas alert',
            isOn: true,
            activeColor: AppColors.critical,
          ),
          SizedBox(height: 16),
          Divider(height: 1, color: AppColors.divider),
          SizedBox(height: 16),
          BuzzerTestRow(),
        ],
      ),
    );
  }
}
