import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_drawer_item_model.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_active_drawer_item.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_inactive_drawer_item.dart';

class MyCustomDrawerItem extends StatelessWidget {
  const MyCustomDrawerItem({
    super.key,

    this.isActive = true,
    required this.myCustomDrawerItemModeL,
  });
  final MyCustomDrawerItemModeL myCustomDrawerItemModeL;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return isActive
        ? MyCustomActiveDrawerItem(
          myCustomDrawerItemModeL: myCustomDrawerItemModeL,
        )
        : MyCustomInActiveDrawerItem(
          myCustomDrawerItemModeL: myCustomDrawerItemModeL,
        );
  }
}
