import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_size_config.dart';

abstract class MyCustomAPPTextStyLes {
  static TextStyle styLeReguLar16(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF064060),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 16),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle styLeBoLd16(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF4EB7F2),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 16),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle styLeMedium16(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF064061),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 16),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle styLeMedium20(BuildContext context) {
    return TextStyle(
      color: const Color(0xFFFFFFFF),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 20),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle styLeSemiBoLd16(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF064061),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 16),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle styLeSemiBoLd20(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF064061),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 20),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle styLeReguLar12(BuildContext context) {
    return TextStyle(
      color: const Color(0xFFAAAAAA),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 12),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle styLeSemiBoLd24(BuildContext context) {
    return TextStyle(
      color: const Color(0xFF4EB7F2),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 24),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle styLeReguLar14(BuildContext context) {
    return TextStyle(
      color: const Color(0xFFAAAAAA),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 14),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle styLeSemiBoLd18(BuildContext context) {
    return TextStyle(
      color: const Color(0xFFFFFFFF),
      fontSize: myCustomGetResponsiveTextFontSizeMethod(context, fontSize: 18),
      fontFamily: "Montserrat",
      fontWeight: FontWeight.w600,
    );
  }
}

// ScaLeFactor.
// ResponsiveFontSize.
// FontSize (Min & Max).
double myCustomGetResponsiveTextFontSizeMethod(
  BuildContext context, {
  required double fontSize,
}) {
  double scaLeFactor = myCustomGetScaLeFactorMethod(context);
  double responsiveFontSize = fontSize * scaLeFactor;
  double lowerLimit = fontSize * 0.8;
  double upperLimit = fontSize * 1.2;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double myCustomGetScaLeFactorMethod(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  if (width < MyCustomSizeConfig.tabLet) {
    return width / 500; // MobiLeLayout
  } else if (width < MyCustomSizeConfig.desktop) {
    return width / 1000; // TabLetLayout
  } else {
    return width / 1200; // DesktopLayout
  }
}
