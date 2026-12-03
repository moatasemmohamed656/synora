import 'package:flutter/material.dart';
import 'package:synora/features/auth/presentation/widgets/auth_gate.dart';
import 'package:synora/firebase_options.dart';
import 'package:synora/core/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const SynoraApp());
}

class SynoraApp extends StatelessWidget {
  const SynoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Synora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const AuthGate(),
    );
  }
}
