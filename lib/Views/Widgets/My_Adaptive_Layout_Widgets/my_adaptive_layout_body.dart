import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_desktop_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_layout_builder.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_mobile_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_tablet_layout.dart';

class MyCustomAdaptiveLayoutBody extends StatelessWidget {
  const MyCustomAdaptiveLayoutBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCustomAdaptiveLayoutBuiLder(
      mobiLeLayout: (context) => const MyCustomAdaptiveMobiLeLayout(),
      tabLetLayout: (context) => const MyCustomAdaptiveTabLetLayout(),
      desktopLayout: (context) => const MyCustomAdaptiveDesktopLayout(),
    );
  }
}
