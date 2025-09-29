import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_dimensions.dart';
import 'package:assignment_4_screen/app/config/theme/app_theme.dart';
import 'package:assignment_4_screen/features/mixer/presentation/widgets/widgets_exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Mixer page following clean architecture principles
/// 
/// PURPOSE: Main page that orchestrates all mixer-related widgets
/// WHY CREATED: To provide a centralized entry point for the mixer feature
/// WHAT IT CALLS:
///   - MixerAppBar: For app bar with navigation actions
///   - FilterChipsRow: For horizontal scrollable filter options
///   - AvatarStack: For overlapping avatar display
///   - MainContentSection: For main text content and button
///   - BottomNavigationRow: For bottom navigation icons
///   - AppTheme: For system UI overlay styling
///   - AppColors: For consistent theming
///   - AppDimensions: For consistent spacing
/// 
/// ARCHITECTURE: Acts as the main orchestrator in the presentation layer
class MixerPage extends StatelessWidget {
  const MixerPage({super.key});

  /// Builds the mixer page UI
  /// 
  /// PURPOSE: Creates the main scaffold with all mixer widgets
  /// WHY: To provide a complete mixer screen experience
  /// WHAT IT CALLS: SystemChrome for UI overlay, Scaffold for layout
  @override
  Widget build(BuildContext context) {
    // Set system UI overlay style for consistent status bar appearance
    SystemChrome.setSystemUIOverlayStyle(AppTheme.systemUiOverlayStyle);

    return Scaffold(
      backgroundColor: AppColors.background,
      // App bar with title and navigation actions
      appBar: const MixerAppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Horizontal scrollable filter chips
          const FilterChipsRow(),
          Column(
            children: [
              // Overlapping avatar display
              const AvatarStack(),
              SizedBox(height: AppDimensions.paddingLarge),
              // Main text content and button
              const MainContentSection(),
            ],
          ),
          // Bottom navigation icons
          const BottomNavigationRow(),
        ],
      ),
    );
  }
}
