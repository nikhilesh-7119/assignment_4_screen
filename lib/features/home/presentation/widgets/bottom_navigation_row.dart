import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// Bottom navigation row widget following clean architecture principles
/// 
/// PURPOSE: Displays horizontal scrollable navigation icons
/// WHY CREATED: To provide bottom navigation with multiple app sections
/// WHAT IT CALLS:
///   - AppColors: For consistent theming (filterBackground, primary)
///   - AppDimensions: For consistent sizing (paddingSmall, paddingLarge, icon sizes)
///   - SvgPicture: For navigation icons (radar, events, blind-mix, profile)
///   - Image.asset: For special navigation image
///   - CircleAvatar: For radar icon background
///   - SingleChildScrollView: For horizontal scrolling
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer
class BottomNavigationRow extends StatelessWidget {
  const BottomNavigationRow({super.key});

  /// Builds the bottom navigation row UI
  /// 
  /// PURPOSE: Creates horizontal scrollable row of navigation icons
  /// WHY: To provide easy access to different app sections
  /// WHAT IT CALLS: Padding, SingleChildScrollView, Row, CircleAvatar, SvgPicture, Image.asset
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingSmall,
        vertical: AppDimensions.paddingLarge,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Radar icon with circular background
            CircleAvatar(
              backgroundColor: AppColors.filterBackground,
              child: SvgPicture.asset(
                'assets/homepage/icons/radar-2.svg',
                width: AppDimensions.iconLarge,
                height: AppDimensions.iconLarge,
                color: AppColors.primary,
              ),
            ),
            // Special navigation image
            Image.asset(
              'assets/homepage/images/2nd.png',
              width: AppDimensions.iconXLarge,
              height: AppDimensions.iconXLarge,
              color: Colors.black,
            ),
            // Events icon
            SvgPicture.asset(
              'assets/homepage/icons/Events.svg',
              width: AppDimensions.iconXXLarge,
              height: AppDimensions.iconXXLarge,
            ),
            // Blind Mix icon
            SvgPicture.asset(
              'assets/homepage/icons/Blind-Mix.svg',
              width: AppDimensions.iconXXLarge,
              height: AppDimensions.iconXXLarge,
            ),
            // Profile icon
            SvgPicture.asset(
              'assets/homepage/icons/Profile.svg',
              width: AppDimensions.iconXXLarge,
              height: AppDimensions.iconXXLarge,
            ),
          ],
        ),
      ),
    );
  }
}
