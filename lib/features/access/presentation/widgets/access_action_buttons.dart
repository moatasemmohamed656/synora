import 'package:flutter/material.dart';
import 'package:synora/core/theme/app_style.dart';
import 'package:synora/core/theme/appcolors.dart';
// Unlock and Lock now buttons. UI only, taps are wired later.

class AccessActionButtons extends StatelessWidget {
  const AccessActionButtons({
    super.key,
    this.onUnlock,
    this.onLock,
  });

  final VoidCallback? onUnlock;
  final VoidCallback? onLock;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            label: 'Unlock',
            onTap: onUnlock,
            filled: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionButton(
            label: 'Lock now',
            onTap: onLock,
            filled: false,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.onTap,
    required this.filled,
  });

  final String label;
  final VoidCallback? onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            color: filled ? AppColors.access : AppColors.surface,
            borderRadius: radius,
            border: filled ? null : Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTextStyles.button.copyWith(
                color: filled ? AppColors.background : AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
