import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan bottom action section widget following clean architecture principles
/// 
/// PURPOSE: Displays continue button and terms and conditions with dynamic styling
/// WHY CREATED: To provide call-to-action and legal information for mixer plan selection
/// WHAT IT CALLS:
///   - AppStrings: For button text and terms content (continueBasic, continueVip, termsAndConditions)
///   - AppColors: For dynamic theming (buttonPurpleStart, buttonPurpleEnd, buttonOrangeStart, buttonOrangeEnd, textSecondary)
///   - AppDimensions: For consistent spacing
///   - GoogleFonts: For consistent typography
///   - LinearGradient: For dynamic button styling
///   - Image.asset: For button background image
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer with dynamic styling
class BottomActionSection extends StatelessWidget {
  /// Currently selected plan index (0 for Basic, 1 for VIP)
  /// 
  /// PURPOSE: Determines button text and gradient colors
  /// WHY: To provide dynamic styling based on user's plan selection
  /// WHAT IT AFFECTS: Button text, gradient colors, visual emphasis
  final int selectedIndex;
  
  const BottomActionSection({
    super.key,
    required this.selectedIndex,
  });

  /// Builds the mixer plan bottom action section UI
  /// 
  /// PURPOSE: Creates continue button and terms with dynamic styling
  /// WHY: To provide clear call-to-action and legal information
  /// WHAT IT CALLS: Padding, Column, Container, LinearGradient, Row, Text for layout and styling
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 16),
      child: Column(
        children: [
          // Dynamic continue button with gradient
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: LinearGradient(
                colors: selectedIndex == 0
                    ? [
                        // Purple gradient for basic plan
                        AppColors.buttonPurpleStart,
                        AppColors.buttonPurpleEnd,
                      ]
                    : [
                        // Orange gradient for VIP plan
                        AppColors.buttonOrangeStart,
                        AppColors.buttonOrangeEnd,
                      ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Button background image
                  Image.asset('assets/plannerpage/images/background.png'),
                  SizedBox(width: 4),
                  // Dynamic button text based on selection
                  Text(
                    selectedIndex == 0
                        ? AppStrings.continueBasic
                        : AppStrings.continueVip,
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Terms and conditions text
          Text(
            AppStrings.termsAndConditions,
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w300,
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
