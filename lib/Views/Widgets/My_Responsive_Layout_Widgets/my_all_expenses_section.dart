import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_header.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_items_list_view.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_background_container.dart';

class MyCustomALLExpensesSection extends StatelessWidget {
  const MyCustomALLExpensesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyCustomBackgroundContainer(
      chiLd: Column(
        children: [
          MyCustomALLExpensesHeader(),
          SizedBox(height: 16),
          MyCustomALLExpensesItemsListView(),
        ],
      ),
    );
  }
}
