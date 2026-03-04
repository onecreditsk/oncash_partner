import 'package:oncash_partner/utils/common_import.dart';

class AppColors {
  // static const Color primaryColor = Color(0XFF819067);
  static const Color primaryColor = Color(0XFF49426E);
  static const Color screenBg = Color(0XFFFEFCF1);
  static const Color lightRed = Color(0XFFF72F2F);
  static const Color errorRed = Color(0XFFffc7c7);
  static const Color red = Colors.red;
  static const Color leafGreen = Color(0XFF1DC824);
  static const Color lightGreyColor = Color(0XFF707172);
  static const Color blueColor = Color(0XFF3963B3);
  static const Color shadowColor = Color(0XFFFFFFFF);
  static const Color greyColor = Color(0XFF6A6A6A);
  static const Color whiteColor = Colors.white;
  static const Color blackColor = Colors.black;
  static const Color yellowColor = Colors.yellow;
  static const Color secondaryColor = Color(0XFF322E53);
  static const Color teritaryGreenColor = Color(0XFFDFB6B2);
  static const Color darkGreenColor = Color(0XFF0A400C);
  static const Color textGrey = Color(0XFF3A3A3A);
  static const Color brownColor = Color(0XFFB87E42);
  static const Color dividerGreenColor = Color(0XFFBBD8A3);
  static const Color containerBgGreenColor = Color(0XFFF9FFED);
  static const Color iconBlueColor = Color(0XFF6ACAD9);
  static const Color lightBrownColor = Color(0XFFFFE1C3);
  static const Color greenVariant1Color = Color(0XFF3A961A);
  static const Color splashColor = Color(0XFF695ba7);
  static const Color sandalColor = Color(0XFFFBE5D8);
  static const Color tabBarColor = Color(0XFF854E6B);

}


class AppSizes {
  // ──────────────────────────────────────────────
  // Call this once in the root widget (e.g. in MyApp or after MaterialApp)
  // ──────────────────────────────────────────────
  static void init(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    _width = size.width;
    _height = size.height;
    _orientation = MediaQuery.orientationOf(context);
    _isTablet = _width > 700; // common breakpoint (can adjust: 600, 720, 840...)
  }

  static late double _width;
  static late double _height;
  static late Orientation _orientation;
  static late bool _isTablet;

  // ──────────────────────────────────────────────
  // Core getters (use these everywhere)
  // ──────────────────────────────────────────────
  static double get screenWidth => _width;
  static double get screenHeight => _height;
  static bool get isLandscape => _orientation == Orientation.landscape;
  static bool get isTablet => _isTablet;

  /// Usually the "longer" side — good for vertical content height reference
  static double get effectiveHeight =>
      isLandscape ? _width : _height;

  // ──────────────────────────────────────────────
  // Font sizes (percentage of width — very common pattern)
  // ──────────────────────────────────────────────
  static double get titleFont =>
      isTablet ? screenWidth * 0.03 : screenWidth * 0.04;

  static double get largeNumberFont =>
      isTablet ? screenWidth * 0.05 : screenWidth * 0.095;

  static double get buttonFont =>
      isTablet ? screenWidth * 0.025 : screenWidth * 0.036;

  static double get smallTextFont =>
      isTablet ? screenWidth * 0.02 : screenWidth * 0.03;

  // ──────────────────────────────────────────────
  // Heights & paddings (relative to effective height)
  // ──────────────────────────────────────────────
  static double get cardHeight =>
      isTablet ? effectiveHeight * 0.18 : effectiveHeight * 0.17;

  static double get buttonHeight =>
      isTablet ? effectiveHeight * 0.060 : effectiveHeight * 0.055;

  static double get smallSpacing => effectiveHeight * 0.01;
  static double get mediumSpacing => effectiveHeight * 0.02;

  // ──────────────────────────────────────────────
  // Pill / chip padding (you can make dynamic too)
  // ──────────────────────────────────────────────
  static EdgeInsets get pillPadding => EdgeInsets.symmetric(
    vertical: 16.0,
    horizontal: isTablet ? 10.0 : 9.0,
  );

  // Optional: safe method if you forget to call init()
  static double safeTitleFont(BuildContext context) {
    init(context); // fallback
    return titleFont;
  }
  // Add these to your AppSizes class

  static double get avatarSize => isTablet
      ? screenWidth * 0.28
      : screenWidth * 0.35;

  static double get headerHeight => isLandscape
      ? effectiveHeight * 0.38
      : effectiveHeight * 0.30;

  static double get avatarOverlap => avatarSize / 2;

  static double get cameraButtonSize => avatarSize * 0.28;

  static double get avatarBorderWidth => avatarSize * 0.035;

  static double get nameFontSize => (screenWidth * 0.065).clamp(22.0, 34.0);

  static double get shopTitleFontSize => (screenWidth * 0.052).clamp(18.0, 26.0);

  static double get detailFontSize => (screenWidth * 0.042).clamp(14.0, 20.0);

  static double get ratingFontSize => (screenWidth * 0.085).clamp(28.0, 44.0);

  static double get detailIconSize => (screenWidth * 0.062).clamp(24.0, 36.0);

  static double get ratingIconSize => (screenWidth * 0.11).clamp(36.0, 56.0);

  static double get detailSpacing => screenWidth * 0.04;

  static double get cardPadding => (screenWidth * 0.05).clamp(16.0, 32.0);

  static double get verticalSpacing => effectiveHeight * 0.025;

  static double get largeVerticalSpacing => effectiveHeight * 0.04;

  static double get labelFixedWidth => (screenWidth * 0.30).clamp(120.0, 180.0);

  static double get contentWidth => screenWidth > 600
      ? 600.0
      : screenWidth * 0.95;

  static double get headerFontSize => (screenWidth * 0.07).clamp(24.0, 36.0);
  static double get subHeaderFontSize => (screenWidth * 0.045).clamp(14.0, 20.0);
  static double get sectionTitleFontSize => (screenWidth * 0.055).clamp(18.0, 26.0);
  static double get contactTitleFontSize => (screenWidth * 0.05).clamp(16.0, 22.0);
  static double get contactSubtitleFontSize => (screenWidth * 0.042).clamp(14.0, 18.0);
  static double get faqQuestionFontSize => (screenWidth * 0.045).clamp(15.0, 20.0);
  static double get faqAnswerFontSize => (screenWidth * 0.042).clamp(14.0, 18.0);

  static double get contactAvatarRadius => (screenWidth * 0.07).clamp(24.0, 36.0);
  static double get contactIconSize => (screenWidth * 0.08).clamp(28.0, 40.0);
  static double get arrowIconSize => (screenWidth * 0.045).clamp(16.0, 22.0);
  static double get mainHorizontalPadding => screenWidth * 0.05;
  static double get verticalSectionSpacing => isLandscape ? effectiveHeight * 0.03 : effectiveHeight * 0.04;
  static double get verticalItemSpacing => effectiveHeight * 0.015;
  static bool get isLargeScreen => screenWidth > 600;
  static double get pinSize => isLargeScreen ? 96.0 : 64.0;
  static double get pinOuterPadding => isLargeScreen ? 20.0 : 8.0;
  static double get pinTextSize => isLargeScreen ? 36.0 : 24.0;
  static double get buttonFontSize => isLargeScreen ? 22.0 : 20.0;
  static double get normalFontSize => isLargeScreen ? 18.0 : 16.0;
  static double get borderRadiusValue => isLargeScreen ? 20.0 : 16.0;
  static double get horizontalPadding => isLargeScreen ? 40.0 : 16.0;
  static double pinBoxSize = AppSizes.isLargeScreen ? 70.0 : 56.0;
  static double get pinTextFontSize => isLargeScreen ? 32.0 : 24.0;
  static double get titleFontSize => isLargeScreen ? 24.0 : 18.0;

}