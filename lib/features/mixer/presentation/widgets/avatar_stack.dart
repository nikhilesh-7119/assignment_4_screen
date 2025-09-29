import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:assignment_4_screen/app/config/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Mixer avatar stack widget following clean architecture principles
/// 
/// PURPOSE: Displays overlapping user avatars with different background colors for mixer screen
/// WHY CREATED: To show multiple user profiles in an attractive overlapping layout for mixer feature
/// WHAT IT CALLS:
///   - AppColors: For avatar background colors (avatarPink, avatarOrange, avatarPurple)
///   - AppDimensions: For consistent sizing (avatarTotalWidth, avatarDiameter, avatarStep)
///   - AppTheme: For shadow effects (defaultShadow)
///   - Image.asset: For loading avatar images
///   - Stack, Positioned: For overlapping layout
///   - Transform.scale: For center avatar emphasis
/// 
/// ARCHITECTURE: Reusable widget in the presentation layer for mixer feature
class AvatarStack extends StatelessWidget {
  const AvatarStack({super.key});

  /// Builds the mixer avatar stack UI
  /// 
  /// PURPOSE: Creates overlapping avatar display with three positioned avatars for mixer screen
  /// WHY: To create an engaging visual representation of multiple users in mixer context
  /// WHAT IT CALLS: SizedBox, Stack, Positioned, Transform.scale, _avatar helper method
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppDimensions.avatarTotalWidth,
      height: AppDimensions.avatarDiameter,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Left avatar with pink background
          Positioned(
            left: 0,
            top: 0,
            child: _avatar(
              'assets/homepage/images/avatarleft.png',
              bg: AppColors.avatarPink,
            ),
          ),
          // Right avatar with orange background
          Positioned(
            left: AppDimensions.avatarStep * 2,
            top: 0,
            child: _avatar(
              'assets/homepage/images/avatarright.png',
              bg: AppColors.avatarOrange,
            ),
          ),
          // Center avatar with purple background and emphasis
          Positioned(
            left: AppDimensions.avatarStep,
            top: -4,
            child: Transform.scale(
              scale: 1.06,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: AppTheme.defaultShadow,
                ),
                child: _avatar(
                  'assets/homepage/images/avatarcenter.png',
                  bg: AppColors.avatarPurple,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds individual avatar widget for mixer screen
  /// 
  /// PURPOSE: Creates a circular avatar with background color and image for mixer feature
  /// WHY: To maintain consistency across all avatars with customizable backgrounds for mixer context
  /// WHAT IT CALLS: Container, ClipOval, Image.asset for circular image display
  Widget _avatar(String asset, {Color? bg}) {
    return Container(
      width: AppDimensions.avatarDiameter,
      height: AppDimensions.avatarDiameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg ?? Colors.grey.shade200,
      ),
      child: ClipOval(
        child: Image.asset(
          asset,
          width: AppDimensions.avatarDiameter,
          height: AppDimensions.avatarDiameter,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
