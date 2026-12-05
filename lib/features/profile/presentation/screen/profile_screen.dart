import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/core/widgets/module_header.dart';
import 'package:synora/features/auth/data/auth_service.dart';

// Profile screen: user identity and sign out.
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final name = _auth.displayName;
    final email = _auth.email;
    final initials = name.isEmpty ? 'U' : name[0].toUpperCase();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            ModuleHeader(
              title: 'Profile',
              status: 'Signed in',
              statusColor: AppColors.success,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 28),
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Center(
                  child: Text(
                    initials,
                    style: AppTextStyles.pageTitle.copyWith(
                      fontSize: 40,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(name, style: AppTextStyles.sectionTitle),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                email,
                style: AppTextStyles.body.copyWith(color: AppColors.textMuted),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _InfoRow(label: 'Name', value: name),
                  const Divider(height: 1, color: AppColors.divider),
                  _InfoRow(label: 'Email', value: email),
                  const Divider(height: 1, color: AppColors.divider),
                  const _InfoRow(label: 'Sign-in method', value: 'Email & password'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => _signOut(context),
              icon: const Icon(Icons.logout, color: AppColors.critical),
              label: Text(
                'Sign out',
                style: AppTextStyles.button.copyWith(color: AppColors.critical),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                side: const BorderSide(color: AppColors.critical),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    // Close this screen first, so the root AuthGate shows Login cleanly.
    Navigator.of(context).popUntil((route) => route.isFirst);
    await _auth.signOut();
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Text(label, style: AppTextStyles.caption),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.label.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}