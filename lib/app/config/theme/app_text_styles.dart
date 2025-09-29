import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // App Bar Styles
  static TextStyle get appBarTitle => GoogleFonts.onest(
        fontWeight: FontWeight.bold,
        fontSize: 24,
        color: AppColors.textPrimary,
      );

  // Filter Chip Styles
  static TextStyle get filterChipActive => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      );

  static TextStyle get filterChipInactive => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      );

  // Main Content Styles
  static TextStyle get mainHeading => GoogleFonts.manrope(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      );

  static TextStyle get mainDescription => GoogleFonts.manrope(
        fontWeight: FontWeight.w500,
        fontSize: 13,
        color: AppColors.textSecondary,
      );

  // Button Styles
  static TextStyle get primaryButton => GoogleFonts.manrope(
        color: AppColors.textOnPrimary,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      );
}
