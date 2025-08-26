import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dash_board_mobile_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_drawer.dart';

class MyCustomDashBoardTabLetLayout extends StatelessWidget {
  const MyCustomDashBoardTabLetLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: MyCustomDrawer()),
        SizedBox(width: 15),
        Expanded(
          flex: 3,
          child: Padding(
            padding: EdgeInsets.only(top: 20),
            child: MyCustomDashBoardMobiLeLayout(),
          ),
        ),
      ],
    );
  }
}
