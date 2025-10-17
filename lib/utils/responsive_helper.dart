class ResponsiveHelper {
  final double screenWidth;
  final double screenHeight;

  ResponsiveHelper({
    required this.screenWidth,
    required this.screenHeight,
  });

  double get widthScale => (screenWidth / 430).clamp(0.75, 1.15);
  double get heightScale => (screenHeight / 932).clamp(0.7, 1.2);

  // Font sizes
  double get titleFontSize => (16.0 * widthScale).clamp(10.0, 12.0);
  double get headingFontSize => (16.0 * widthScale).clamp(13.0, 15.0);
  double get bodyFontSize => (12.0 * widthScale).clamp(10.0, 12.0);
  double get inputFontSize => (14.0 * widthScale).clamp(11.0, 14.0);
  double get buttonFontSize => (15.0 * widthScale).clamp(12.0, 15.0);

  // Spacing
  double getVerticalSpacing(double base) {
    if (screenHeight < 640) return base * 0.5;
    if (screenHeight < 700) return base * 0.7;
    if (screenHeight < 800) return base * 0.85;
    return base * heightScale.clamp(0.9, 1.1);
  }

  double get horizontalPadding {
    if (screenWidth < 360) return 18.0;
    if (screenWidth > 500) return 32.0;
    return 24.0;
  }

  // Button dimensions
  double get buttonHeight => (50.0 * heightScale).clamp(46.0, 54.0);
  double get faceIdButtonSize => (50.0 * heightScale).clamp(46.0, 54.0);
  double get iconSize => (26.0 * widthScale).clamp(22.0, 30.0);
}