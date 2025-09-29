import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer plan feature item secondary widget following clean architecture principles
/// 
/// PURPOSE: Displays individual feature item with checkmark for VIP plan features
/// WHY CREATED: To show VIP plan features with consistent styling and orange checkmark
/// WHAT IT CALLS:
///   - AppColors: For consistent theming (featureOrange, allTheAbove)
///   - GoogleFonts: For consistent typography (manrope font)
///   - Icon: For checkmark display
///   - Text: For feature description
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for VIP plan features
class FeatureItemSec extends StatelessWidget {
  /// Feature text to display
  /// 
  /// PURPOSE: Contains the feature description text
  /// WHY: To display specific VIP feature information
  /// WHAT IT AFFECTS: Text content display
  final String text;
  
  const FeatureItemSec({required this.text, super.key});

  /// Builds the mixer plan VIP feature item UI
  /// 
  /// PURPOSE: Creates individual VIP feature item with orange checkmark
  /// WHY: To display VIP plan features with consistent styling
  /// WHAT IT CALLS: Padding, Row, Icon, Text for layout and styling
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // Orange checkmark for VIP plan features
          Icon(Icons.check, color: AppColors.featureOrange, size: 18),
          const SizedBox(width: 8),
          // VIP feature description text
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
