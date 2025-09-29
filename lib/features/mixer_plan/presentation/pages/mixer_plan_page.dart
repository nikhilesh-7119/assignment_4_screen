import 'package:assignment_4_screen/app/config/theme/app_colors.dart';
import 'package:assignment_4_screen/features/mixer_plan/presentation/widgets/widgets_exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Mixer plan page following clean architecture principles
/// 
/// PURPOSE: Main page that orchestrates all mixer plan-related widgets with state management
/// WHY CREATED: To provide a centralized entry point for the mixer plan feature with dynamic UI
/// WHAT IT CALLS:
///   - MixerPlanAppBar: For app bar with dynamic styling based on selection
///   - HeaderSection: For "Level Up Your Mixer Experience" text
///   - PlanSelectionSection: For "Select a plan" text
///   - PlanCardsRow: For plan selection cards with callback
///   - FeaturesSection: For features list with dynamic content
///   - BottomActionSection: For continue button and terms
///   - AppColors: For dynamic status bar colors
///   - SystemChrome: For dynamic system UI overlay
/// 
/// ARCHITECTURE: Stateful widget acting as the main orchestrator in the presentation layer
class MixerPlanPage extends StatefulWidget {
  const MixerPlanPage({super.key});

  @override
  State<MixerPlanPage> createState() => _MixerPlanPageState();
}

class _MixerPlanPageState extends State<MixerPlanPage> {
  /// Selected plan index (0 for Basic, 1 for VIP)
  /// 
  /// PURPOSE: Tracks which plan is currently selected
  /// WHY: To enable dynamic UI changes based on user selection
  /// WHAT IT AFFECTS: Status bar color, app bar gradient, card borders, feature content
  int selectedIndex = 0;

  /// Builds the mixer plan page UI with dynamic styling
  /// 
  /// PURPOSE: Creates the main scaffold with all mixer plan widgets and dynamic styling
  /// WHY: To provide a complete mixer plan screen experience with state-driven UI
  /// WHAT IT CALLS: SystemChrome for dynamic UI overlay, Scaffold for layout, all mixer plan widgets
  @override
  Widget build(BuildContext context) {
    // Set dynamic system UI overlay style based on selected plan
    SystemChrome.setSystemUIOverlayStyle(
      selectedIndex == 0
          ? const SystemUiOverlayStyle(
              statusBarColor: AppColors.statusBarPurple,
              statusBarBrightness: Brightness.light,
              statusBarIconBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: AppColors.statusBarOrange,
              statusBarBrightness: Brightness.light,
              statusBarIconBrightness: Brightness.dark,
            ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      // Dynamic app bar with gradient based on selection
      appBar: MixerPlanAppBar(selectedIndex: selectedIndex),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section with main title
          const HeaderSection(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Plan selection instruction
              const PlanSelectionSection(),
              // Plan cards with selection callback
              PlanCardsRow(
                selectedIndex: selectedIndex,
                onPlanSelected: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
              // Features section with dynamic content
              FeaturesSection(selectedIndex: selectedIndex),
            ],
          ),
          // Bottom action section with dynamic button
          BottomActionSection(selectedIndex: selectedIndex),
        ],
      ),
    );
  }
}
