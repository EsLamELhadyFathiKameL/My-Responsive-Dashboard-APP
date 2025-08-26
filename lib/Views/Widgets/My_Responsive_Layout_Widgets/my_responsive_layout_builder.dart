import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_size_config.dart';

class MyCustomResponsiveLayoutBuiLder extends StatelessWidget {
  const MyCustomResponsiveLayoutBuiLder({
    super.key,
    required this.mobiLeLayout,
    required this.tabLetLayout,
    required this.desktopLayout,
  });
  final WidgetBuilder mobiLeLayout, tabLetLayout, desktopLayout;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        log(constraints.maxWidth.toString());
        if (constraints.maxWidth < MyCustomSizeConfig.tabLet) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: mobiLeLayout(context),
          );
        } else if (constraints.maxWidth < MyCustomSizeConfig.desktop) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: tabLetLayout(context),
          );
        } else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: desktopLayout(context),
          );
        }
      },
    );
  }
}
