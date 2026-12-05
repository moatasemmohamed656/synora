import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/log_card.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/core/widgets/module_alert_banner.dart';
import 'package:synora/features/access/logic/cubit/access_cubit.dart';
import 'package:synora/features/access/logic/cubit/access_state.dart';
import 'package:synora/features/access/data/repo/access_repository.dart';
import 'package:synora/features/access/presentation/widgets/auto_lock_card.dart';
import 'package:synora/features/access/presentation/widgets/door_status_card.dart';
import 'package:synora/features/access/presentation/widgets/access_action_buttons.dart';

// Access module screen: live data through AccessCubit.
class AccessScreen extends StatelessWidget {
  const AccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'module-access',
      child: BlocProvider(
        create: (_) => AccessCubit(repository: AccessRepository())..start(),
        child: const _AccessView(),
      ),
    );
  }
}

class _AccessView extends StatelessWidget {
  const _AccessView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<AccessCubit, AccessState>(
          builder: (context, state) {
            final access = state.access;
            final isError = state.status == AccessStatus.error;
            final cubit = context.read<AccessCubit>();

            final String status;
            final Color statusColor;
            if (isError) {
              status = 'Offline';
              statusColor = AppColors.critical;
            } else if (access == null) {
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
                  title: 'Access',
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
                DoorStatusCard(
                  lockState: access?.lockState,
                  distanceCm: access?.distanceCm,
                ),
                const SizedBox(height: 14),
                AccessActionButtons(
                  onUnlock: () => cubit.sendLockCommand('UNLOCK'),
                  onLock: () => cubit.sendLockCommand('LOCK'),
                ),
                const SizedBox(height: 14),
                AutoLockCard(
                  enabled: access?.autoLock ?? true,
                  delaySec: access?.autoLockDelaySec ?? 10,
                  onEnabledChanged: cubit.setAutoLock,
                  onDelayChanged: cubit.setAutoLockDelay,
                ),
                const SizedBox(height: 14),
                LogCard(
                  title: 'Recent',
                  items: state.events
                      .map((e) => LogItem(text: e.text, time: e.hourMinute))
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
