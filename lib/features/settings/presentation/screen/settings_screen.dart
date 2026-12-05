import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/auth/data/auth_service.dart';
import 'package:synora/features/settings/data/model/settings_model.dart';
import 'package:synora/features/settings/logic/cubit/settings_cubit.dart';
import 'package:synora/features/settings/logic/cubit/settings_state.dart';
import 'package:synora/features/settings/data/repo/settings_repository.dart';
import 'package:synora/features/profile/presentation/screen/profile_screen.dart';


// Settings tab: profile, automation rules, and notification preferences.
class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SettingsCubit(
        repository: SettingsRepository(uid: _auth.uid),
      )..start(),
      child: _SettingsView(auth: _auth),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView({required this.auth});

  final AuthService auth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            final cubit = context.read<SettingsCubit>();
            final data = state.data ?? SettingsModel.fromMaps(null, null);
            final name = auth.displayName;
            final initials = name.isEmpty ? 'U' : name[0].toUpperCase();

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                Text('Settings', style: AppTextStyles.pageTitle),
                const SizedBox(height: 18),
                _ProfileCard(
                  initials: initials,
                  name: name,
                  subtitle: '${data.role} · ${auth.email}',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProfileScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const _SectionLabel('Automation rules'),
                const SizedBox(height: 8),
                _Card(
                  children: [
                    _SwitchRow(
                      title: 'Fan above ${data.fanThresholdC.round()}°C',
                      subtitle: 'Climate',
                      value: data.fanAuto,
                      color: AppColors.heat,
                      onChanged: cubit.setFanAuto,
                    ),
                    const _RowDivider(),
                    _SwitchRow(
                      title: 'LED below ${data.lightThresholdLux.round()} lux',
                      subtitle: 'Lighting',
                      value: data.ledAuto,
                      color: AppColors.lighting,
                      onChanged: cubit.setLedAuto,
                    ),
                    const _RowDivider(),
                    _SwitchRow(
                      title: 'Motion turns on light',
                      subtitle: 'Motion',
                      value: data.motionLight,
                      color: AppColors.motion,
                      onChanged: cubit.setMotionLight,
                    ),
                    const _RowDivider(),
                    _SwitchRow(
                      title: 'Gas alert at ${data.gasThreshold.round()} raw',
                      subtitle: 'Safety',
                      value: data.gasAlert,
                      color: AppColors.critical,
                      onChanged: cubit.setGasAlert,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const _SectionLabel('Notifications'),
                const SizedBox(height: 8),
                _Card(
                  children: [
                    _PlainRow(
                      title: 'Critical alerts',
                      trailing: Text(
                        'Always on',
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const _RowDivider(),
                    _SwitchRow(
                      title: 'Warnings and info',
                      subtitle: 'Shown in the Alerts tab',
                      value: data.warnings,
                      color: AppColors.success,
                      onChanged: cubit.setWarnings,
                    ),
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

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.initials,
    required this.name,
    required this.subtitle,
    required this.onTap,
  });

  final String initials;
  final String name;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: AppTextStyles.button.copyWith(
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.sectionTitle),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textMuted),
            ],
          ),
        ),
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

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, color: AppColors.divider);
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final Color color;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: _Labels(title: title, subtitle: subtitle)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
          ),
        ],
      ),
    );
  }
}

class _PlainRow extends StatelessWidget {
  const _PlainRow({required this.title, required this.trailing});

  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.label.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}

class _Labels extends StatelessWidget {
  const _Labels({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.label.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 2),
        Text(subtitle, style: AppTextStyles.caption),
      ],
    );
  }
}