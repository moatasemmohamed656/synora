import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/history_chart_card.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
import 'package:synora/features/climate/logic/cubit/climate_cubit.dart';
import 'package:synora/features/climate/logic/cubit/climate_state.dart';
import 'package:synora/features/climate/data/repo/climate_repository.dart';
import 'package:synora/features/climate/presentation/widgets/fan_control_card.dart';
import 'package:synora/features/climate/presentation/widgets/climate_reading_card.dart';
import 'package:synora/features/climate/presentation/widgets/climate_threshold_card.dart';

// Climate module screen: live data through ClimateCubit.

class ClimateScreen extends StatelessWidget {
  const ClimateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ClimateCubit(repository: ClimateRepository())..start(),
      child: const _ClimateView(),
    );
  }
}

class _ClimateView extends StatelessWidget {
  const _ClimateView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<ClimateCubit, ClimateState>(
          builder: (context, state) {
            final climate = state.climate;
            final temperature = climate?.temperature;
            final isError = state.status == ClimateStatus.error;

            final String status;
            final Color statusColor;
            if (isError) {
              status = 'Offline';
              statusColor = AppColors.critical;
            } else if (climate == null) {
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
                  title: 'Climate',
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
                if (temperature != null && temperature > 35) ...[
                  const ModuleAlertBanner(
                    title: 'Temperature above 35°C',
                    message: 'Fan turns on automatically above this value.',
                  ),
                  const SizedBox(height: 16),
                ],
                ClimateReadingCard(
                  temperature: temperature,
                  humidity: climate?.humidity,
                ),
                const SizedBox(height: 14),
                // TODO: wire to commands/fan after segmented_control.dart is updated.
                // Fan mode: AUTO / ON / OFF, written to commands/fan.
                FanControlCard(
                  command: climate?.fanCommand ?? 'AUTO',
                  onChanged: (v) =>
                      context.read<ClimateCubit>().setFanCommand(v),
                ),
                const SizedBox(height: 14),
                ClimateThresholdCard(
                  value: climate?.fanThresholdC ?? 35,
                  onChangeEnd: (v) =>
                      context.read<ClimateCubit>().setFanThreshold(v),
                ),
                const SizedBox(height: 14),
                const HistoryChartCard(
                  title: 'Last 24 hours',
                  color: AppColors.heat,
                  points: [
                    Offset(0.0, 0.80),
                    Offset(0.12, 0.75),
                    Offset(0.30, 0.68),
                    Offset(0.50, 0.58),
                    Offset(0.70, 0.35),
                    Offset(0.85, 0.20),
                    Offset(1.0, 0.22),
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
