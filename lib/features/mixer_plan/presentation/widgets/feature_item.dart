import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan feature item widget following clean architecture principles
/// 
/// PURPOSE: Displays individual feature item with checkmark for basic plan features
/// WHY CREATED: To show plan features with consistent styling and purple checkmark
/// WHAT IT CALLS:
///   - AppColors: For consistent theming (featurePurple, allTheAbove)
///   - GoogleFonts: For consistent typography (manrope font)
///   - Icon: For checkmark display
///   - Text: For feature description
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for basic plan features
class FeatureItem extends StatelessWidget {
  /// Feature text to display
  /// 
  /// PURPOSE: Contains the feature description text
  /// WHY: To display specific feature information
  /// WHAT IT AFFECTS: Text content display
  final String text;
  
  const FeatureItem({required this.text, super.key});

  /// Builds the mixer plan feature item UI
  /// 
  /// PURPOSE: Creates individual feature item with purple checkmark
  /// WHY: To display basic plan features with consistent styling
  /// WHAT IT CALLS: Padding, Row, Icon, Text for layout and styling
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // Purple checkmark for basic plan features
          Icon(Icons.check, color: AppColors.featurePurple, size: 18),
          const SizedBox(width: 8),
          // Feature description text
          Text(
            text,
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: AppColors.allTheAbove,
            ),
          ),
        ],
      ),
    );
  }
}
