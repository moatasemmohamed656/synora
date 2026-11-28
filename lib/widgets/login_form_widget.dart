import 'package:flutter/material.dart';
import 'package:synora/core/app_style.dart';
import 'package:synora/core/appcolors.dart';
import 'package:synora/screens/home_screen.dart';

class LoginFormCard extends StatelessWidget {
  const LoginFormCard({super.key});

  InputDecoration _fieldDecoration({required String hint, Widget? suffix}) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: AppColors.border),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.body.copyWith(color: AppColors.textMuted),
      filled: true,
      fillColor: AppColors.surfaceHigh,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      suffixIcon: suffix,
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 26),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Log in to continue', style: AppTextStyles.caption),
          const SizedBox(height: 20),

          // Email
          Text('Email', style: AppTextStyles.label),
          const SizedBox(height: 8),
          TextField(
            keyboardType: TextInputType.emailAddress,
            style: AppTextStyles.body.copyWith(color: AppColors.text),
            decoration: _fieldDecoration(hint: 'you@example.com'),
          ),
          const SizedBox(height: 16),

          // Password
          Text('Password', style: AppTextStyles.label),
          const SizedBox(height: 8),
          TextField(
            obscureText: true,
            style: AppTextStyles.body.copyWith(color: AppColors.text),
            decoration: _fieldDecoration(
              hint: 'Enter your password',
              suffix: const Icon(
                Icons.visibility_off_outlined,
                color: AppColors.textMuted,
                size: 20,
              ),
            ),
          ),

          // Forgot password
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                minimumSize: const Size(44, 44),
              ),
              child: Text(
                'Forgot password?',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Log in button
          Material(
            type: MaterialType.transparency,
            child: Ink(
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                child: Center(
                  child: Text('Log in', style: AppTextStyles.button),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
