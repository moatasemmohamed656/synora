import 'package:flutter/material.dart';
import 'package:synora/core/appcolors.dart';
import 'package:synora/screens/home_shell.dart';

void main() {
  runApp(const SynoraApp());
}

class SynoraApp extends StatelessWidget {
  const SynoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Synora',
      theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
      home: const HomeShell(),
    );
  }
}
