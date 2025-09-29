/// Mixer widgets exports for easy access to all mixer feature widgets
/// 
/// PURPOSE: Provides a single entry point for importing all mixer-related widgets
/// WHY CREATED: To follow clean architecture principles by centralizing widget exports
/// WHAT IT EXPORTS:
///   - mixer_app_bar.dart: App bar with navigation actions for mixer screen
///   - filter_chips_row.dart: Horizontal scrollable filter options for mixer
///   - avatar_stack.dart: Overlapping avatar display for mixer screen
///   - main_content_section.dart: Main text content and button for mixer
///   - bottom_navigation_row.dart: Bottom navigation icons for mixer
/// 
/// ARCHITECTURE: Export file following clean architecture by providing single entry point
/// USAGE: Import this file to access all mixer widgets: import 'widgets_exports.dart';

export 'mixer_app_bar.dart';
export 'filter_chips_row.dart';
export 'avatar_stack.dart';
export 'main_content_section.dart';
export 'bottom_navigation_row.dart';
