import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/home/data/model/home_summary.dart';
import 'package:synora/features/home/presentation/widgets/module_card.dart';
import 'package:synora/features/access/presentation/screens/access_screen.dart';
import 'package:synora/features/motion/presentation/screens/motion_screen.dart';
import 'package:synora/features/safety/presentation/screens/safety_screen.dart';
import 'package:synora/features/climate/presentation/screens/climate_screen.dart';
import 'package:synora/features/lighting/presentation/screens/lighting_screen.dart';
import 'package:synora/features/home/presentation/widgets/home_add_module_card_widget.dart';

class RoomsSection extends StatelessWidget {
  const RoomsSection({super.key, this.summary});

  final HomeSummary? summary;

  static const _waiting = ModuleSummary(
    value: '--',
    subtitle: 'Connecting…',
    online: false,
    alert: false,
  );

  @override
  Widget build(BuildContext context) {
    final s = summary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Rooms', style: AppTextStyles.sectionTitle),
            Text('Live', style: AppTextStyles.caption),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.15,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _moduleCard(
              context,
              name: 'Climate',
              icon: Icons.thermostat_outlined,
              accent: AppColors.climate,
              data: s?.climate ?? _waiting,
              screen: const ClimateScreen(),
            ),
            _moduleCard(
              context,
              name: 'Lighting',
              icon: Icons.lightbulb_outline,
              accent: AppColors.lighting,
              data: s?.lighting ?? _waiting,
              screen: const LightingScreen(),
            ),
            _moduleCard(
              context,
              name: 'Motion',
              icon: Icons.sensors,
              accent: AppColors.motion,
              data: s?.motion ?? _waiting,
              screen: const MotionScreen(),
            ),
            _moduleCard(
              context,
              name: 'Safety',
              icon: Icons.local_fire_department_outlined,
              accent: AppColors.safety,
              data: s?.safety ?? _waiting,
              screen: const SafetyScreen(),
            ),
            _moduleCard(
              context,
              name: 'Access',
              icon: Icons.lock_outline,
              accent: AppColors.access,
              data: s?.access ?? _waiting,
              screen: const AccessScreen(),
            ),
            const AddModuleCard(),
          ],
        ),
      ],
    );
  }

  Widget _moduleCard(
    BuildContext context, {
    required String name,
    required IconData icon,
    required Color accent,
    required ModuleSummary data,
    required Widget screen,
  }) {
    return Hero(
      tag: 'module-${name.toLowerCase()}',
      child: ModuleCard(
        name: name,
        icon: icon,
        accent: accent,
        value: data.value,
        subtitle: data.subtitle,
        subtitleColor: data.alert ? AppColors.critical : AppColors.textMuted,
        statusColor: data.online ? AppColors.success : AppColors.textDisabled,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => screen)),
      ),
    );
  }
}
