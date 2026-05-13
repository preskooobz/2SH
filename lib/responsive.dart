import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static double responsiveText(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final width = screenWidth(context);
    if (width < 600) return mobile;
    if (width < 1200) return tablet ?? mobile * 1.2;
    return desktop ?? mobile * 1.4;
  }

  static double responsiveValue(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    final width = screenWidth(context);
    if (width < 600) return mobile;
    if (width < 1200) return tablet ?? mobile * 1.1;
    return desktop ?? mobile * 1.3;
  }

  static EdgeInsets responsivePadding(
    BuildContext context, {
    required double mobileHorizontal,
    required double mobileVertical,
    double? tabletHorizontal,
    double? tabletVertical,
  }) {
    final width = screenWidth(context);
    final hPadding = width < 600
        ? mobileHorizontal
        : (tabletHorizontal ?? mobileHorizontal * 1.2);
    final vPadding = width < 600
        ? mobileVertical
        : (tabletVertical ?? mobileVertical * 1.1);

    return EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding);
  }
}
