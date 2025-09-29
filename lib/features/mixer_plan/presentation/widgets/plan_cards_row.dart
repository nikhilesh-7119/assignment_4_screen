import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Plan cards row widget following clean architecture principles
/// 
/// PURPOSE: Displays two plan selection cards (Basic and VIP) with dynamic styling
/// WHY CREATED: To provide plan selection interface with visual feedback
/// WHAT IT CALLS:
///   - AppStrings: For plan names, prices, and descriptions
///   - AppColors: For dynamic theming (cardPurple, cardOrange, mixerFont, featureOrange, allTheAbove)
///   - AppDimensions: For consistent sizing and spacing
///   - GoogleFonts: For consistent typography
///   - Image.asset: For plan icons
///   - GestureDetector: For tap interactions
///   - onPlanSelected callback: To notify parent of selection changes
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer with callback pattern
class PlanCardsRow extends StatelessWidget {
  /// Currently selected plan index (0 for Basic, 1 for VIP)
  /// 
  /// PURPOSE: Determines which card shows as selected
  /// WHY: To provide visual feedback for user's current selection
  /// WHAT IT AFFECTS: Border colors, visual emphasis
  final int selectedIndex;
  
  /// Callback function triggered when a plan is selected
  /// 
  /// PURPOSE: Notifies parent widget of plan selection changes
  /// WHY: To enable state management and UI updates
  /// WHAT IT CALLS: Parent widget's state update logic
  final Function(int) onPlanSelected;
  
  const PlanCardsRow({
    super.key,
    required this.selectedIndex,
    required this.onPlanSelected,
  });

  /// Builds the plan cards row UI
  /// 
  /// PURPOSE: Creates two plan selection cards with dynamic styling
  /// WHY: To allow users to select between Basic and VIP plans
  /// WHAT IT CALLS: Padding, Row, Expanded, GestureDetector, Container for layout and interactions
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 16,
      ),
      child: Row(
        children: [
          // Basic plan card
          Expanded(
            child: GestureDetector(
              onTap: () => onPlanSelected(0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
                  border: Border.all(
                    color: selectedIndex == 0
                        ? AppColors.cardPurple
                        : AppColors.surface,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Plan name and icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.mixer,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: AppColors.mixerFont,
                            ),
                          ),
                          SizedBox(width: 8),
                          Image.asset(
                            'assets/plannerpage/images/mixer.png',
                          ),
                        ],
                      ),
                      // Plan price
                      Text(
                        AppStrings.priceBasic,
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 30),
                      // Plan description
                      Text(
                        AppStrings.allOfTheAbove,
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.allTheAbove,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 15),
          // VIP plan card
          Expanded(
            child: GestureDetector(
              onTap: () => onPlanSelected(1),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
                  border: Border.all(
                    color: selectedIndex == 1
                        ? AppColors.cardOrange
                        : AppColors.surface,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Plan name and icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.mixerVip,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: AppColors.mixerFont,
                            ),
                          ),
                          SizedBox(width: 8),
                          Image.asset(
                            'assets/plannerpage/images/mixer2.png',
                          ),
                        ],
                      ),
                      // Plan price
                      Text(
                        AppStrings.priceVip,
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.featureOrange,
                        ),
                      ),
                      SizedBox(height: 8),
                      // Plan descriptions
                      Text(
                        AppStrings.mixerVipSeating,
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.allTheAbove,
                        ),
                      ),
                      Text(
                        AppStrings.foodBeverages,
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.allTheAbove,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
