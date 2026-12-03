import 'package:flutter/material.dart';
// lib/core/colors/app_colors.dart
// Synora dark palette (from the dark Dashboard design).
// Screens and widgets must use these constants, never hard-coded hex values.

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF0B1020);
  static const Color surface = Color(0xFF141B2D);
  static const Color surfaceHigh = Color(0xFF1C2540);
  static const Color navBar = Color(0xFF0F1628);

  // Lines
  static const Color border = Color(0x14FFFFFF);
  static const Color divider = Color(0x0FFFFFFF);
  static const Color heat = Color(0xFFFF8A5B);

  // Text
  static const Color text = Color(0xFFF4F6FB);
  static const Color textSecondary = Color(0xFFC7CEE3);
  static const Color textMuted = Color(0xFF9AA4BF);
  static const Color textDisabled = Color(0xFF6B7593);

  // Accent (primary actions and selected states)
  static const Color primary = Color(0xFFFFB547);
  static const Color onPrimary = Color(0xFF1A1200);

  // Status
  static const Color success = Color(0xFF3DDC97);
  static const Color critical = Color(0xFFFF6B6B);
  static const Color info = Color(0xFF60A5FA);


  // Module accents
  static const Color climate = Color(0xFF4FD1C5);
  static const Color lighting = Color(0xFFFFB547);
  static const Color motion = Color(0xFFA78BFA);
  static const Color safety = Color(0xFFFF6B6B);
  static const Color access = Color(0xFF60A5FA);

}