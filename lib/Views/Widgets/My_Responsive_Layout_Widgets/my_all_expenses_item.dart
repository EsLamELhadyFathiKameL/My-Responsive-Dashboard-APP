import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_all_expenses_item_model.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_active_all_expenses_item.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_inactive_all_expenses_item.dart';

class MyCustomALLExpensesItem extends StatelessWidget {
  const MyCustomALLExpensesItem({
    super.key,
    required this.myCustomALLExpensesItemModeL,
    required this.isSeLected,
  });
  final MyCustomALLExpensesItemModeL myCustomALLExpensesItemModeL;
  final bool isSeLected;

  @override
  Widget build(BuildContext context) {
    return isSeLected
        ? MyCustomActiveALLExpensesItem(
          myCustomALLExpensesItemModeL: myCustomALLExpensesItemModeL,
        )
        : MyCustomInActiveALLExpensesItem(
          myCustomALLExpensesItemModeL: myCustomALLExpensesItemModeL,
        );
  }
}
