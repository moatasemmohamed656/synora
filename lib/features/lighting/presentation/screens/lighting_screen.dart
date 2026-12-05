import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/history_chart_card.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
import 'package:synora/features/lighting/logic/cubit/lighting_cubit.dart';
import 'package:synora/features/lighting/logic/cubit/lighting_state.dart';
import 'package:synora/features/lighting/data/repo/lighting_repository.dart';
import 'package:synora/features/lighting/presentation/widgets/light_hero_card.dart';
import 'package:synora/features/lighting/presentation/widgets/led_control_card.dart';
import 'package:synora/features/lighting/presentation/widgets/lighting_threshold_card.dart';

// Lighting module screen: live data through LightingCubit.
class LightingScreen extends StatelessWidget {
  const LightingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'lighting',
      child: BlocProvider(
        create: (_) => LightingCubit(repository: LightingRepository())..start(),
        child: const _LightingView(),
      ),
    );
  }
}

class _LightingView extends StatelessWidget {
  const _LightingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<LightingCubit, LightingState>(
          builder: (context, state) {
            final lighting = state.lighting;
            final lux = lighting?.lightLevel;
            final threshold = lighting?.lightThresholdLux ?? 300;
            final command = lighting?.ledCommand ?? 'AUTO';
            final isError = state.status == LightingStatus.error;

            final ledOn =
                command == 'ON' ||
                (command == 'AUTO' && lux != null && lux < threshold);

            final String status;
            final Color statusColor;
            if (isError) {
              status = 'Offline';
              statusColor = AppColors.critical;
            } else if (lighting == null) {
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
                  title: 'Lighting',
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
                LightHeroCard(
                  lux: lux,
                  thresholdLux: lighting?.lightThresholdLux,
                ),
                const SizedBox(height: 14),
                LedControlCard(
                  command: command,
                  isOn: ledOn,
                  onChanged: (v) =>
                      context.read<LightingCubit>().setLedCommand(v),
                ),
                const SizedBox(height: 14),
                LightingThresholdCard(
                  value: threshold,
                  onChangeEnd: (v) =>
                      context.read<LightingCubit>().setLightThreshold(v),
                ),
                const SizedBox(height: 14),
                const HistoryChartCard(
                  title: 'Light level, last 6 hours',
                  color: AppColors.lighting,
                  filled: true,
                  referenceFraction: null,
                  points: [
                    Offset(0.0, 0.82),
                    Offset(0.15, 0.75),
                    Offset(0.30, 0.60),
                    Offset(0.45, 0.42),
                    Offset(0.60, 0.30),
                    Offset(0.75, 0.36),
                    Offset(0.90, 0.44),
                    Offset(1.0, 0.52),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
