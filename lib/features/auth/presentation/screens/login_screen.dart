import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/auth/presentation/widgets/login_form_widget.dart';
import 'package:synora/features/auth/presentation/widgets/login_header_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const LoginHeaderWidget(),
            Transform.translate(
              offset: const Offset(0, -10),
              child: LoginFormCard(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
