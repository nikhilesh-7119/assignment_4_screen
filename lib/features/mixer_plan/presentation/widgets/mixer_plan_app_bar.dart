import 'package:assignment_4_screen/features/home/presentation/pages/home_page.dart';
import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan app bar widget following clean architecture principles
/// 
/// PURPOSE: Provides dynamic app bar with gradient background based on plan selection
/// WHY CREATED: To centralize app bar functionality with dynamic styling for mixer plan feature
/// WHAT IT CALLS:
///   - HomePage: When close button is tapped (navigate back to home)
///   - AppStrings: For app title text
///   - AppColors: For dynamic theming (statusBarPurple, gradientPurpleStart, gradientOrangeStart, closeButton)
///   - AppDimensions: For consistent sizing
///   - GoogleFonts: For typography
///   - LinearGradient: For dynamic gradient background
///   - IconButton: For close action
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer with dynamic styling
class MixerPlanAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Selected plan index (0 for Basic, 1 for VIP)
  /// 
  /// PURPOSE: Determines the gradient colors and styling
  /// WHY: To provide visual feedback based on user's plan selection
  /// WHAT IT AFFECTS: Gradient colors, background styling
  final int selectedIndex;
  
  const MixerPlanAppBar({
    super.key,
    required this.selectedIndex,
  });

  /// Builds the mixer plan app bar UI with dynamic gradient
  /// 
  /// PURPOSE: Creates app bar with dynamic gradient background and close button
  /// WHY: To provide visual feedback and navigation for mixer plan selection
  /// WHAT IT CALLS: AppBar, Container, LinearGradient, Text, IconButton for dynamic styling
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.statusBarPurple,
      elevation: 0,
      // Dynamic gradient background based on selection
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: selectedIndex == 0
                ? [AppColors.gradientPurpleStart, AppColors.background]
                : [AppColors.gradientOrangeStart, AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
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
        // Close button to navigate back to home
        IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          icon: Icon(Icons.close, color: AppColors.closeButton, size: 20),
        ),
        SizedBox(width: 15),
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
