import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan selection section widget following clean architecture principles
/// 
/// PURPOSE: Displays the instruction text "Select a plan" for mixer plan screen
/// WHY CREATED: To provide clear instruction to users about plan selection
/// WHAT IT CALLS:
///   - AppStrings: For the instruction text (selectPlan)
///   - AppColors: For consistent theming (textSecondary)
///   - AppDimensions: For consistent spacing
///   - GoogleFonts: For consistent typography (manrope font)
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for mixer plan feature
class PlanSelectionSection extends StatelessWidget {
  const PlanSelectionSection({super.key});

  /// Builds the mixer plan selection section UI
  /// 
  /// PURPOSE: Creates the instruction text for plan selection
  /// WHY: To guide users through the plan selection process
  /// WHAT IT CALLS: Padding, Text, GoogleFonts for typography styling
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 9.0,
      ),
      child: Text(
        AppStrings.selectPlan,
        style: GoogleFonts.manrope(
          fontWeight: FontWeight.w500,
          fontSize: 15,
          color: AppColors.textSecondary,
        ),
        textAlign: TextAlign.start,
      ),
    );
  }
}
