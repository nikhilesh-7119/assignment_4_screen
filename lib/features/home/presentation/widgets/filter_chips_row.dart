import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

/// Filter chips row widget following clean architecture principles
/// 
/// PURPOSE: Displays horizontal scrollable filter chips for user selection
/// WHY CREATED: To provide filter options in a clean, scrollable interface
/// WHAT IT CALLS:
///   - AppStrings: For filter text labels (filters, age, height, habit)
///   - AppColors: For consistent theming (filterBackground, surface, primary, textSecondary)
///   - AppDimensions: For consistent sizing and spacing
///   - SvgPicture: For filter and dropdown icons
///   - GoogleFonts: For consistent typography
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer
class FilterChipsRow extends StatelessWidget {
  const FilterChipsRow({super.key});

  /// Builds the filter chips row UI
  /// 
  /// PURPOSE: Creates horizontal scrollable row of filter chips
  /// WHY: To allow users to select filter options
  /// WHAT IT CALLS: SingleChildScrollView, Row, _buildFilterChip helper method
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Active filter chip with icon
          _buildFilterChip(
            icon: 'assets/homepage/icons/Vector.svg',
            text: AppStrings.filters,
            isActive: true,
          ),
          // Inactive filter chips
          _buildFilterChip(
            text: AppStrings.age,
            isActive: false,
          ),
          _buildFilterChip(
            text: AppStrings.height,
            isActive: false,
          ),
          _buildFilterChip(
            text: AppStrings.habit,
            isActive: false,
          ),
        ],
      ),
    );
  }

  /// Builds individual filter chip widget
  /// 
  /// PURPOSE: Creates a reusable filter chip with conditional styling
  /// WHY: To maintain consistency across all filter chips with active/inactive states
  /// WHAT IT CALLS: Container, Text, SvgPicture, conditional rendering based on isActive
  Widget _buildFilterChip({
    String? icon,
    required String text,
    required bool isActive,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppDimensions.spacingMedium,
        bottom: AppDimensions.spacingMedium,
        left: AppDimensions.paddingMedium,
        right: AppDimensions.paddingSmall,
      ),
      child: Container(
        decoration: BoxDecoration(
          // Different colors for active/inactive states
          color: isActive ? AppColors.filterBackground : AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppDimensions.spacingMedium,
            horizontal: AppDimensions.paddingMedium,
          ),
          child: Row(
            children: [
              // Show icon only for active filter chip
              if (icon != null) ...[
                SvgPicture.asset(
                  icon,
                  width: AppDimensions.iconMedium,
                  height: 13,
                  color: AppColors.primary,
                ),
                SizedBox(width: AppDimensions.spacingXSmall),
              ],
              // Filter chip text with conditional styling
              Text(
                text,
                style: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
              // Show dropdown icon only for inactive chips
              if (!isActive) ...[
                SizedBox(width: AppDimensions.spacingSmall),
                Center(
                  child: SvgPicture.asset(
                    'assets/homepage/icons/Icon.svg',
                    width: AppDimensions.iconSmall,
                    height: 6,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
