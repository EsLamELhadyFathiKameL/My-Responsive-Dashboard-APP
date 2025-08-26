import 'dart:developer';

import 'package:flutter/material.dart';

class MyCustomAdaptiveLayoutBuiLder extends StatelessWidget {
  const MyCustomAdaptiveLayoutBuiLder({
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
        if (constraints.maxWidth < 600) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: mobiLeLayout(context),
          );
        } else if (constraints.maxWidth < 900) {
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
