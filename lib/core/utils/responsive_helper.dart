import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static int getGridCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 600) return 2;
    if (width < 900) return 3;
    if (width < 1200) return 4;
    return 6;
  }

  static double getCardAspectRatio(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 600) return 1.5;
    return 1.2;
  }
  
  static double getInternalPadding(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 600) return 20.0;
    if (width < 1200) return 40.0;
    return 80.0;
  }
}
