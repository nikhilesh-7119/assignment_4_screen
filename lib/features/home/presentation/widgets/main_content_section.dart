import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Main content section widget following clean architecture principles
/// 
/// PURPOSE: Contains the main heading, description, and action button
/// WHY CREATED: To centralize the main content display and call-to-action
/// WHAT IT CALLS:
///   - AppStrings: For text content (mainHeading, mainDescription, adjustLocation)
///   - AppColors: For consistent theming (textPrimary, textSecondary, primary, textOnPrimary)
///   - AppDimensions: For consistent spacing and sizing
///   - GoogleFonts: For consistent typography
///   - Container: For button styling
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer
class MainContentSection extends StatelessWidget {
  const MainContentSection({super.key});

  /// Builds the main content section UI
  /// 
  /// PURPOSE: Creates the main text content with heading, description, and action button
  /// WHY: To provide clear messaging and call-to-action for users
  /// WHAT IT CALLS: Column, Text, Container, Padding for layout and styling
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.paddingLarge),
        Column(
          children: [
            // Main heading text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall),
              child: Center(
                child: Text(
                  AppStrings.mainHeading,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.manrope(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            // Description text
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                child: Text(
                  AppStrings.mainDescription,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppDimensions.paddingLarge),
            // Action button
            Center(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
                  color: AppColors.primary,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppDimensions.paddingSmall,
                    horizontal: AppDimensions.paddingXLarge,
                  ),
                  child: Text(
                    AppStrings.adjustLocation,
                    style: GoogleFonts.manrope(
                      color: AppColors.textOnPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
