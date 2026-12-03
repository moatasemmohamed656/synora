import 'package:flutter/material.dart';
import 'package:synora/core/theme/appcolors.dart';
import 'package:google_fonts/google_fonts.dart';



// lib/core/text/app_text_styles.dart
// All text styles for Synora.
// Headings use Space Grotesk, body and labels use Inter (both from google_fonts).

class AppTextStyles {
  AppTextStyles._();

  // Headings (Space Grotesk)
  static final TextStyle display = GoogleFonts.spaceGrotesk(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
    height: 1.2,
  );

  static final TextStyle pageTitle = GoogleFonts.spaceGrotesk(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static final TextStyle sectionTitle = GoogleFonts.spaceGrotesk(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static final TextStyle cardValue = GoogleFonts.spaceGrotesk(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  // Body and labels (Inter)
  static final TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.45,
  );

  static final TextStyle label = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static final TextStyle caption = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  // Buttons and badges
  static final TextStyle button = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.onPrimary,
  );

  static final TextStyle badge = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
}
