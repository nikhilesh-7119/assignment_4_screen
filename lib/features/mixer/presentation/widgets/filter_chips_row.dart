import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

/// Mixer filter chips row widget following clean architecture principles
/// 
/// PURPOSE: Displays horizontal scrollable filter chips for user selection in mixer screen
/// WHY CREATED: To provide filter options in a clean, scrollable interface for mixer feature
/// WHAT IT CALLS:
///   - AppStrings: For filter text labels (filters, age, height, habit)
///   - AppColors: For consistent theming (filterBackground, surface, primary, textSecondary)
///   - AppDimensions: For consistent sizing and spacing
///   - SvgPicture: For filter and dropdown icons
///   - GoogleFonts: For consistent typography
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for mixer feature
class FilterChipsRow extends StatelessWidget {
  const FilterChipsRow({super.key});

  /// Builds the mixer filter chips row UI
  /// 
  /// PURPOSE: Creates horizontal scrollable row of filter chips for mixer screen
  /// WHY: To allow users to select filter options in mixer context
  /// WHAT IT CALLS: SingleChildScrollView, Row, Container, _buildFilterChip helper method
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Active filter chip with icon and text for mixer screen
          Padding(
            padding: const EdgeInsets.only(
              top: 9.0,
              bottom: 9,
              left: 16,
              right: 8,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.filterBackground,
                borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.spacingMedium,
                  horizontal: AppDimensions.paddingMedium,
                ),
                child: Row(
                  children: [
                    // Filter icon for mixer screen
                    SvgPicture.asset(
                      'assets/homepage/icons/Vector.svg',
                      width: AppDimensions.iconMedium,
                      height: 13,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: AppDimensions.spacingXSmall),
                    // Filter text for mixer screen
                    Text(
                      AppStrings.filters,
                      style: GoogleFonts.manrope(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Individual filter chips for mixer screen
          _buildFilterChip(AppStrings.age),
          _buildFilterChip(AppStrings.height),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 9.0,
              horizontal: 8,
            ),
            child: _buildFilterChip(AppStrings.habit),
          ),
        ],
      ),
    );
  }

  /// Builds individual filter chip widget for mixer screen
  /// 
  /// PURPOSE: Creates a reusable filter chip with text and dropdown icon for mixer feature
  /// WHY: To maintain consistency across all filter chips in mixer context
  /// WHAT IT CALLS: Container, Text, SvgPicture for dropdown icon
  Widget _buildFilterChip(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 9.0,
        horizontal: 8,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.spacingMedium,
            horizontal: AppDimensions.paddingMedium,
          ),
          child: Row(
            children: [
              // Filter chip text for mixer screen
              Text(
                text,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(width: 5),
              // Dropdown icon for mixer filter chips
              Center(
                child: SvgPicture.asset(
                  'assets/homepage/icons/Icon.svg',
                  width: AppDimensions.iconSmall,
                  height: 6,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
