import 'package:flutter/material.dart';

class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF5E1053);
  static const Color primaryLight = Color.fromRGBO(246, 229, 244, 1);
  static const Color primaryDark = Color(0xFF4A0D42);

  // Background Colors
  static const Color background = Color.fromRGBO(255, 255, 255, 1);
  static const Color surface = Color.fromRGBO(248, 248, 248, 1);
  static const Color filterBackground = Color.fromARGB(255, 249, 245, 248);

  // Text Colors
  static const Color textPrimary = Color.fromRGBO(0, 0, 0, 1);
  static const Color textSecondary = Color.fromRGBO(110, 111, 115, 1);
  static const Color textOnPrimary = Color.fromRGBO(255, 255, 255, 1);

  // Avatar Background Colors
  static const Color avatarPink = Color.fromRGBO(255, 197, 202, 1);
  static const Color avatarOrange = Color.fromRGBO(255, 218, 163, 1);
  static const Color avatarPurple = Color.fromRGBO(246, 229, 244, 1);

  // System UI Colors
  static const Color statusBarColor = Color.fromRGBO(255, 255, 255, 1);

  // Shadow Colors
  static const Color shadowColor = Color.fromRGBO(0, 0, 0, 0.18);

  // Mixer Plan Colors
  static const Color closeButton = Color.fromRGBO(179, 180, 183, 1);
  static const Color mixerFont = Color.fromRGBO(34, 36, 43, 1);
  static const Color allTheAbove = Color.fromRGBO(68, 70, 75, 1);
  
  // Mixer Plan Status Bar Colors
  static const Color statusBarPurple = Color.fromARGB(255, 243, 213, 239);
  static const Color statusBarOrange = Color.fromRGBO(245, 229, 208, 1);
  
  // Mixer Plan Gradient Colors
  static const Color gradientPurpleStart = Color.fromARGB(255, 210, 171, 205);
  static const Color gradientOrangeStart = Color.fromRGBO(245, 229, 208, 1);
  
  // Mixer Plan Card Colors
  static const Color cardPurple = Color.fromRGBO(179, 1, 66, 0.31);
  static const Color cardOrange = Color.fromRGBO(255, 229, 190, 1);
  
  // Mixer Plan Button Colors
  static const Color buttonPurpleStart = Color.fromRGBO(136, 0, 120, 1);
  static const Color buttonPurpleEnd = Color.fromRGBO(229, 0, 4, 1);
  static const Color buttonOrangeStart = Color.fromRGBO(213, 147, 49, 1);
  static const Color buttonOrangeEnd = Color.fromRGBO(169, 111, 24, 1);
  
  // Mixer Plan Feature Colors
  static const Color featurePurple = Color.fromRGBO(94, 16, 83, 1);
  static const Color featureOrange = Color.fromRGBO(187, 111, 0, 1);
  static const Color featureText = Color.fromRGBO(80, 82, 84, 1);

  // Legacy color constants for backward compatibility
  static const Color kAccent = primary;
  static const Color chip = surface;
  static const Color bg = background;
  static const Color fontChip = textSecondary;
}
