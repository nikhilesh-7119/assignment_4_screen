import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan header section widget following clean architecture principles
/// 
/// PURPOSE: Displays the main heading "Level Up Your Mixer Experience" for mixer plan screen
/// WHY CREATED: To provide a prominent title that introduces the mixer plan feature
/// WHAT IT CALLS:
///   - AppStrings: For the main heading text (levelUpExperience)
///   - AppColors: For consistent theming (mixerFont)
///   - AppDimensions: For consistent spacing
///   - GoogleFonts: For consistent typography (manrope font)
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for mixer plan feature
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  /// Builds the mixer plan header section UI
  /// 
  /// PURPOSE: Creates the main heading text for mixer plan screen
  /// WHY: To provide clear introduction to the mixer plan feature
  /// WHAT IT CALLS: Padding, Text, GoogleFonts for typography styling
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 16),
      child: Text(
        AppStrings.levelUpExperience,
        style: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          fontSize: 18,
          color: AppColors.mixerFont,
        ),
      ),
    );
  }
}
