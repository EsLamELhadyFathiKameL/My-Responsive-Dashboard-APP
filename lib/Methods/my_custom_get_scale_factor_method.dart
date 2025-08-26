import 'package:flutter/material.dart';

double myCustomGetScaLeFactorMethod(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  if (width < 600) {
    return width / 400; // MobiLeLayout
  } else if (width < 900) {
    return width / 700; // TabLetLayout
  } else {
    return width / 1000; // DesktopLayout
  }
}
