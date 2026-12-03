import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/home/presentation/widgets/module_card.dart';
import 'package:synora/features/access/presentation/screens/access_screen.dart';
import 'package:synora/features/motion/presentation/screens/motion_screen.dart';
import 'package:synora/features/safety/presentation/screens/safety_screen.dart';
import 'package:synora/features/climate/presentation/screens/climate_screen.dart';
import 'package:synora/features/lighting/presentation/screens/lighting_screen.dart';
import 'package:synora/features/home/presentation/widgets/home_add_module_card_widget.dart';

class RoomsSection extends StatelessWidget {
  const RoomsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Rooms', style: AppTextStyles.sectionTitle),
            Text('Updated just now', style: AppTextStyles.caption),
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
            ModuleCard(
              name: 'Climate',
              icon: Icons.thermostat_outlined,
              accent: AppColors.climate,
              value: '36.2°C',
              subtitle: 'Fan on · above 35°',
              subtitleColor: AppColors.critical,
              statusColor: AppColors.success,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ClimateScreen()),
              ),
            ),
            ModuleCard(
              name: 'Lighting',
              icon: Icons.lightbulb_outline,
              accent: AppColors.lighting,
              value: '420 lux',
              subtitle: 'LED off · auto',
              statusColor: AppColors.success,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const LightingScreen()),
              ),
            ),
            ModuleCard(
              name: 'Motion',
              icon: Icons.sensors,
              accent: AppColors.motion,
              value: 'Detected',
              subtitle: '2 min ago · armed',
              subtitleColor: AppColors.motion,
              statusColor: AppColors.success,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const MotionScreen()),
              ),
            ),
            ModuleCard(
              name: 'Safety',
              icon: Icons.local_fire_department_outlined,
              accent: AppColors.safety,
              value: 'Gas 1230',
              subtitle: 'Flame clear',
              statusColor: AppColors.critical,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const SafetyScreen()),
              ),
            ),
            ModuleCard(
              name: 'Access',
              icon: Icons.lock_outline,
              accent: AppColors.access,
              value: 'Locked',
              subtitle: 'Auto-lock 10 s',
              statusColor: AppColors.success,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AccessScreen()),
              ),
            ),
            const AddModuleCard(),
          ],
        ),
      ],
    );
  }
}
