import 'package:assignment_4_screen/app/config/strings/strings_exports.dart';
import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:assignment_4_screen/features/mixer_plan/presentation/widgets/feature_item.dart';
import 'package:assignment_4_screen/features/mixer_plan/presentation/widgets/feature_item_sec.dart';
import 'package:flutter/material.dart';

/// Mixer plan features section widget following clean architecture principles
/// 
/// PURPOSE: Displays dynamic features list with overlapping label based on plan selection
/// WHY CREATED: To show plan features with visual emphasis and dynamic content
/// WHAT IT CALLS:
///   - AppStrings: For feature text content and label text
///   - AppColors: For dynamic theming (cardPurple, cardOrange, featureText, background)
///   - AppDimensions: For consistent spacing
///   - FeatureItem: For basic plan features
///   - FeatureItemSec: For VIP plan features
///   - Stack, Positioned: For overlapping label layout
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer with dynamic content
class FeaturesSection extends StatelessWidget {
  /// Currently selected plan index (0 for Basic, 1 for VIP)
  /// 
  /// PURPOSE: Determines which features to display and label styling
  /// WHY: To provide dynamic content based on user's plan selection
  /// WHAT IT AFFECTS: Feature items, label colors, content
  final int selectedIndex;
  
  const FeaturesSection({
    super.key,
    required this.selectedIndex,
  });

  /// Builds the mixer plan features section UI
  /// 
  /// PURPOSE: Creates dynamic features list with overlapping label
  /// WHY: To showcase plan benefits with visual emphasis
  /// WHAT IT CALLS: Padding, Stack, Container, Positioned, Column for layout and dynamic content
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Features container with dynamic content
          Container(
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: selectedIndex == 0
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        // Basic plan features
                        FeatureItem(text: AppStrings.unlimitedLikes),
                        FeatureItem(text: AppStrings.seeWhoLiked),
                        FeatureItem(
                          text: AppStrings.findPeopleWideRange,
                        ),
                        FeatureItem(text: AppStrings.accessToEvents),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        // VIP plan features (includes additional VIP features)
                        FeatureItemSec(text: AppStrings.unlimitedLikes),
                        FeatureItemSec(text: AppStrings.seeWhoLiked),
                        FeatureItemSec(
                          text: AppStrings.findPeopleWideRange,
                        ),
                        FeatureItemSec(text: AppStrings.accessToEvents),
                        FeatureItemSec(
                          text: AppStrings.vipSeatingFood,
                        ),
                      ],
                    ),
            ),
          ),
          // Overlapping label with dynamic styling
          Positioned(
            top: -12,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: selectedIndex == 0
                        ? AppColors.cardPurple
                        : AppColors.cardOrange,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  AppStrings.includedWithVip,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.featureText,
                    fontWeight: FontWeight.w600,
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
