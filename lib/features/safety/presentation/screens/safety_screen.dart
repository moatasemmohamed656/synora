import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/status_tile.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
import 'package:synora/features/safety/logic/cubit/safety_cubit.dart';
import 'package:synora/features/safety/logic/cubit/safety_state.dart';
import 'package:synora/features/safety/data/repo/safety_repository.dart';
import 'package:synora/features/safety/presentation/widgets/gas_level_card.dart';
import 'package:synora/features/safety/presentation/widgets/ventilation_card.dart';

// Safety module screen (M4): live data through SafetyCubit.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'module-safety',
      child: BlocProvider(
        create: (_) => SafetyCubit(repository: SafetyRepository())..start(),
        child: const _SafetyView(),
      ),
    );
  }
}

class _SafetyView extends StatelessWidget {
  const _SafetyView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SafetyCubit, SafetyState>(
          builder: (context, state) {
            final safety = state.safety;
            final isError = state.status == SafetyStatus.error;
            final cubit = context.read<SafetyCubit>();

            final gas = safety?.gasRaw;
            final threshold = safety?.gasThreshold ?? 1600;
            final flame = safety?.flameDetected == true;
            final alarmActive = safety?.alarmState == 'ALARM';
            final gasAlert = gas != null && gas >= threshold;
            final anyAlert = flame || gasAlert || alarmActive;

            final String status;
            final Color statusColor;
            if (isError) {
              status = 'Offline';
              statusColor = AppColors.critical;
            } else if (safety == null) {
              status = 'Connecting…';
              statusColor = AppColors.textMuted;
            } else {
              status = 'Online · live';
              statusColor = AppColors.success;
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                ModuleHeader(
                  title: 'Safety',
                  status: status,
                  statusColor: statusColor,
                  onBack: () => Navigator.of(context).maybePop(),
                ),
                const SizedBox(height: 18),
                if (isError) ...[
                  ModuleAlertBanner(
                    title: 'Cannot read from Firebase',
                    message: state.errorMessage,
                  ),
                  const SizedBox(height: 16),
                ],
                if (anyAlert) ...[
                  ModuleAlertBanner(
                    title: flame
                        ? 'Flame detected'
                        : 'Gas above ${threshold.round()} raw',
                    message:
                        'Sends a critical alert to everyone in the house and starts the ventilation fan.',
                    showDot: false,
                  ),
                  const SizedBox(height: 16),
                ],
                GasLevelCard(gasRaw: gas, threshold: threshold),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: StatusTile(
                        label: 'Flame',
                        value: flame ? 'Detected' : 'Clear',
                        valueColor: flame
                            ? AppColors.critical
                            : AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatusTile(
                        label: 'Alarm',
                        value: alarmActive ? 'Active' : 'Silent',
                        valueColor: alarmActive
                            ? AppColors.critical
                            : AppColors.text,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                VentilationCard(
                  autoEnabled: safety?.ventilationAuto ?? true,
                  onAutoChanged: cubit.setVentilationAuto,
                  onBuzzerTest: cubit.testBuzzer,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
