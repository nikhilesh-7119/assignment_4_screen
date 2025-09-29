class AppDimensions {
  // Private constructor to prevent instantiation
  AppDimensions._();

  // Avatar Dimensions
  static const double avatarDiameter = 97;
  static const double avatarOverlap = 28;
  static double get avatarStep => avatarDiameter - avatarOverlap;
  static double get avatarTotalWidth => avatarDiameter + avatarStep * 2;

  // Border Radius
  static const double borderRadiusSmall = 15;
  static const double borderRadiusMedium = 20;

  // Padding
  static const double paddingSmall = 8;
  static const double paddingMedium = 16;
  static const double paddingLarge = 20;
  static const double paddingXLarge = 36;

  // Icon Sizes
  static const double iconSmall = 3;
  static const double iconMedium = 15;
  static const double iconLarge = 24;
  static const double iconXLarge = 32;
  static const double iconXXLarge = 44;

  // Spacing
  static const double spacingXSmall = 3;
  static const double spacingSmall = 5;
  static const double spacingMedium = 9;
  static const double spacingLarge = 18;
  static const double spacingXLarge = 20;

  // Shadow
  static const double shadowBlur = 8;
  static const double shadowOffset = 3;

  // Legacy constants for backward compatibility
  static const double diameter = avatarDiameter;
  static const double overlap = avatarOverlap;
  static double get step => avatarStep;
  static double get totalWidth => avatarTotalWidth;
}
