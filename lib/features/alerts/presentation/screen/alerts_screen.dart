import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/auth/data/auth_service.dart';
import 'package:synora/features/alerts/data/model/alerts_model.dart';
import 'package:synora/features/alerts/logic/cubit/alerts_cubit.dart';
import 'package:synora/features/alerts/data/repo/alerts_repository.dart';

// Alerts tab: active alerts from every module, plus recent events.
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AlertsCubit(
        repository: AlertsRepository(uid: AuthService().uid),
      )..start(),
      child: const _AlertsView(),
    );
  }
}

class _AlertsView extends StatelessWidget {
  const _AlertsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<AlertsCubit, AlertsState>(
          builder: (context, state) {
            final data = state.data;
            final active = data?.active ?? const <AlertItem>[];
            final events = data?.events ?? const <AlertEvent>[];

            final String summary;
            final Color summaryColor;
            if (data == null) {
              summary = 'Connecting…';
              summaryColor = AppColors.textMuted;
            } else if (active.isEmpty) {
              summary = 'All clear';
              summaryColor = AppColors.success;
            } else {
              summary = '${active.length} active';
              summaryColor = AppColors.critical;
            }

            final Widget activeContent = active.isEmpty
                ? const _EmptyCard(
                    icon: Icons.check_circle_outline,
                    text: 'No active alerts',
                  )
                : Column(
                    children: [
                      for (final item in active) ...[
                        _AlertCard(item: item),
                        const SizedBox(height: 10),
                      ],
                    ],
                  );

            final Widget eventsContent = events.isEmpty
                ? const _EmptyCard(
                    icon: Icons.history,
                    text: 'No events yet',
                  )
                : _EventsCard(events: events);

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                Text('Alerts', style: AppTextStyles.pageTitle),
                const SizedBox(height: 4),
                Text(
                  summary,
                  style: AppTextStyles.body.copyWith(color: summaryColor),
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    state.errorMessage!,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.critical,
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                const _SectionLabel('Active'),
                const SizedBox(height: 10),
                activeContent,
                const SizedBox(height: 22),
                const _SectionLabel('Recent events'),
                const SizedBox(height: 10),
                eventsContent,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.item});

  final AlertItem item;

  @override
  Widget build(BuildContext context) {
    final isCritical = item.severity == AlertSeverity.critical;
    final color = isCritical ? AppColors.critical : AppColors.primary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCritical ? Icons.warning_rounded : Icons.info_outline,
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.module.toUpperCase(),
                  style: AppTextStyles.caption.copyWith(letterSpacing: 1),
                ),
                const SizedBox(height: 2),
                Text(
                  item.title,
                  style: AppTextStyles.label.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(item.subtitle, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EventsCard extends StatelessWidget {
  const _EventsCard({required this.events});

  final List<AlertEvent> events;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < events.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          events[i].text,
                          style: AppTextStyles.label.copyWith(
                            color: AppColors.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(events[i].module, style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                  Text(events[i].hourMinute, style: AppTextStyles.caption),
                ],
              ),
            ),
            if (i != events.length - 1)
              const Divider(height: 1, color: AppColors.divider),
          ],
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: AppColors.textMuted),
          const SizedBox(height: 8),
          Text(text, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: AppTextStyles.caption.copyWith(
        letterSpacing: 1.2,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}