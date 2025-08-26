import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_item.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_item2.dart';

class MyCustomAdaptiveDesktopItem extends StatelessWidget {
  const MyCustomAdaptiveDesktopItem({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Expanded(flex: 2, child: MyCustomAdaptiveItem()),
        SizedBox(height: 16),
        Expanded(child: MyCustomAdaptiveItem2()),
      ],
    );
  }
}
