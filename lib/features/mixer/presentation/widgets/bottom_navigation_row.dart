import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// Mixer bottom navigation row widget following clean architecture principles
/// 
/// PURPOSE: Displays horizontal navigation icons for mixer screen
/// WHY CREATED: To provide bottom navigation with multiple app sections for mixer feature
/// WHAT IT CALLS:
///   - AppColors: For consistent theming (filterBackground, primary)
///   - AppDimensions: For consistent sizing (paddingSmall, paddingLarge, icon sizes)
///   - SvgPicture: For navigation icons (radar, events, blind-mix, profile)
///   - Image.asset: For special navigation image
///   - CircleAvatar: For radar icon background
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for mixer feature
class BottomNavigationRow extends StatelessWidget {
  const BottomNavigationRow({super.key});

  /// Builds the mixer bottom navigation row UI
  /// 
  /// PURPOSE: Creates horizontal row of navigation icons for mixer screen
  /// WHY: To provide easy access to different app sections in mixer context
  /// WHAT IT CALLS: Padding, Row, CircleAvatar, SvgPicture, Image.asset for navigation
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingSmall, vertical: AppDimensions.paddingLarge),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Radar icon with circular background for mixer screen
          CircleAvatar(
            backgroundColor: AppColors.filterBackground,
            child: SvgPicture.asset(
              'assets/homepage/icons/radar-2.svg',
              width: AppDimensions.iconLarge,
              height: AppDimensions.iconLarge,
              color: AppColors.primary,
            ),
          ),
          // Special navigation image for mixer feature
          Image.asset(
            'assets/homepage/images/2nd.png',
            width: AppDimensions.iconXLarge,
            height: AppDimensions.iconXLarge,
            color: Colors.black,
          ),
          // Events icon for mixer navigation
          SvgPicture.asset(
            'assets/homepage/icons/Events.svg',
            width: AppDimensions.iconXXLarge,
            height: AppDimensions.iconXXLarge,
          ),
          // Blind Mix icon for mixer navigation
          SvgPicture.asset(
            'assets/homepage/icons/Blind-Mix.svg',
            width: AppDimensions.iconXXLarge,
            height: AppDimensions.iconXXLarge,
          ),
          // Profile icon for mixer navigation
          SvgPicture.asset(
            'assets/homepage/icons/Profile.svg',
            width: AppDimensions.iconXXLarge,
            height: AppDimensions.iconXXLarge,
          ),
        ],
      ),
    );
  }
}
