import 'package:flutter/material.dart';

abstract class MyCustomSizeConfig {
  static const double tabLet = 600;
  static const double desktop = 1300;
  static late double width, height;
  static init(BuildContext context) {
    height = MediaQuery.sizeOf(context).height;
    width = MediaQuery.sizeOf(context).width;
  }
}
