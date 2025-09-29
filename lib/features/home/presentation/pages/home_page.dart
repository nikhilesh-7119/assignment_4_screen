import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/app/config/theme/app_theme.dart';
import 'package:assignment_4_screen/features/home/presentation/widgets/home_app_bar.dart';
import 'package:assignment_4_screen/features/home/presentation/widgets/filter_chips_row.dart';
import 'package:assignment_4_screen/features/home/presentation/widgets/avatar_stack.dart';
import 'package:assignment_4_screen/features/home/presentation/widgets/main_content_section.dart';
import 'package:assignment_4_screen/features/home/presentation/widgets/bottom_navigation_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Home page following clean architecture principles
/// 
/// PURPOSE: Main page that orchestrates all home-related widgets
/// WHY CREATED: To provide a centralized entry point for the home feature
/// WHAT IT CALLS: 
///   - HomeAppBar: For app bar with navigation actions
///   - FilterChipsRow: For horizontal scrollable filter options
///   - AvatarStack: For overlapping avatar display
///   - MainContentSection: For main text content and button
///   - BottomNavigationRow: For bottom navigation icons
/// 
/// ARCHITECTURE: Acts as the main orchestrator in the presentation layer
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  /// Builds the home page UI
  /// 
  /// PURPOSE: Creates the main scaffold with all home widgets
  /// WHY: To provide a complete home screen experience
  /// WHAT IT CALLS: SystemChrome for UI overlay, Scaffold for layout
  @override
  Widget build(BuildContext context) {
    // Set system UI overlay style for consistent status bar appearance
    SystemChrome.setSystemUIOverlayStyle(AppTheme.systemUiOverlayStyle);

    return Scaffold(
      backgroundColor: AppColors.background,
      // App bar with title and navigation actions
      appBar: const HomeAppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          // Horizontal scrollable filter chips
          FilterChipsRow(),
          Expanded(
            child: Column(
              children: [
                // Overlapping avatar display
                AvatarStack(),
                // Main text content and button
                MainContentSection(),
              ],
            ),
          ),
          // Bottom navigation icons
          BottomNavigationRow(),
        ],
      ),
    );
  }
}
