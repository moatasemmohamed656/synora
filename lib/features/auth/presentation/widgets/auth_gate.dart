import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:synora/features/home/presentation/screens/home_shell.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:synora/features/auth/presentation/screens/login_screen.dart';
import 'package:synora/features/auth/data/auth_service.dart';
// Shows the login screen when signed out, and the app when signed in.

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data == null ? const LoginScreen() : const HomeShell();
      },
    );
  }
}
