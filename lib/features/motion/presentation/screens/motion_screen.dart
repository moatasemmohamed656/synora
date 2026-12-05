import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/log_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
import 'package:synora/features/motion/data/model/motion_model.dart';
import 'package:synora/features/motion/logic/cubit/motion_cubit.dart';
import 'package:synora/features/motion/logic/cubit/motion_state.dart';
import 'package:synora/features/motion/data/repo/motion_repository.dart';
import 'package:synora/features/motion/presentation/widgets/motion_hero_card.dart';
import 'package:synora/features/motion/presentation/widgets/motion_settings_card.dart';

// Motion module screen: live data through MotionCubit.
class MotionScreen extends StatelessWidget {
  const MotionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'module-motion',
      child: BlocProvider(
        create: (_) => MotionCubit(repository: MotionRepository())..start(),
        child: const _MotionView(),
      ),
    );
  }
}

class _MotionView extends StatelessWidget {
  const _MotionView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<MotionCubit, MotionState>(
          builder: (context, state) {
            final motion = state.motion;
            final isError = state.status == MotionStatus.error;
            final cubit = context.read<MotionCubit>();

            final String status;
            final Color statusColor;
            if (isError) {
              status = 'Offline';
              statusColor = AppColors.critical;
            } else if (motion == null) {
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
                  title: 'Motion',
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
                MotionHeroCard(
                  detected: motion?.detected,
                  lastMotionAt: motion?.lastMotionAt,
                  room: motion?.room,
                ),
                const SizedBox(height: 14),
                MotionSettingsCard(
                  armed: motion?.armed ?? true,
                  lightOnMotion: motion?.lightOnMotion ?? true,
                  holdMinutes: motion?.holdMinutes ?? 2,
                  onArmedChanged: cubit.setArmed,
                  onLightChanged: cubit.setLightOnMotion,
                  onHoldChanged: cubit.setHoldMinutes,
                ),
                const SizedBox(height: 14),
                LogCard(
                  title: 'Today',
                  items: state.events
                      .map(
                        (e) => LogItem(
                          text: e.room,
                          time: formatHourMinute(e.timestamp),
                          dotColor: AppColors.motion,
                        ),
                      )
                      .toList(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
