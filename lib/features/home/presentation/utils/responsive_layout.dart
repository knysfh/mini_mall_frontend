class ResponsiveLayout {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;

  // 小桌面/大平板
  static const double smallDesktopBreakpoint = 1200;

  // 13-15英寸
  static const double desktopBreakpoint = 1440;

  // 27英寸
  static const double largeDesktopBreakpoint = 1920;

  // 2400超大屏幕
  static const double extraLargeDesktopBreakpoint = 2400;

  static int getCrossAxisCount(double screenWidth) {
    if (screenWidth < mobileBreakpoint) {
      return 2;
    } else if (screenWidth < tabletBreakpoint) {
      return 3;
    } else if (screenWidth < smallDesktopBreakpoint) {
      return 4;
    } else if (screenWidth < desktopBreakpoint) {
      return 5;
    } else if (screenWidth < largeDesktopBreakpoint) {
      return 6;
    } else if (screenWidth < extraLargeDesktopBreakpoint) {
      return 7;
    } else {
      return 8;
    }
  }

  static const double maxContentWidth = 1280.0;
}
