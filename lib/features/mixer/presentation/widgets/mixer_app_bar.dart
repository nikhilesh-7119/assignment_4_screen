import 'package:assignment_4_screen/features/home/presentation/pages/home_page.dart';
import 'package:assignment_4_screen/features/mixer_plan/presentation/pages/mixer_plan_page.dart';
import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer app bar widget following clean architecture principles
/// 
/// PURPOSE: Provides app bar with title and navigation action buttons for mixer screen
/// WHY CREATED: To centralize app bar functionality and navigation logic for mixer feature
/// WHAT IT CALLS:
///   - HomePage: When flash-circle icon is tapped (navigate back to home)
///   - MixerPlanPage: When notification icon is tapped (navigate to mixer plan)
///   - AppStrings: For app title text
///   - AppColors: For consistent theming
///   - AppDimensions: For consistent sizing
///   - SvgPicture: For navigation icons
///   - GoogleFonts: For typography
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer
class MixerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MixerAppBar({super.key});

  /// Builds the mixer app bar UI
  /// 
  /// PURPOSE: Creates app bar with title and action buttons for mixer screen
  /// WHY: To provide consistent navigation across the mixer feature
  /// WHAT IT CALLS: AppBar, Text, SvgPicture, GestureDetector for interactions
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      // App title with consistent styling
      title: Text(
        AppStrings.appTitle,
        style: GoogleFonts.onest(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        Row(
          children: [
            // Flash circle icon - navigates back to HomePage
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              child: SvgPicture.asset(
                'assets/homepage/icons/flash-circle.svg',
                width: AppDimensions.iconLarge,
                height: AppDimensions.iconLarge,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: AppDimensions.spacingLarge),
            // Notification icon - navigates to MixerPlanPage
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MixerPlanPage()),
                );
              },
              child: SvgPicture.asset(
                'assets/homepage/icons/notification.svg',
                width: AppDimensions.iconLarge,
                height: AppDimensions.iconLarge,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: AppDimensions.spacingLarge),
          ],
        ),
      ],
    );
  }

  /// Returns the preferred size for the app bar
  /// 
  /// PURPOSE: Implements PreferredSizeWidget interface
  /// WHY: To ensure consistent app bar height
  /// WHAT IT CALLS: Size.fromHeight with kToolbarHeight
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
