import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Methods/my_custom_get_scale_factor_method.dart';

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
