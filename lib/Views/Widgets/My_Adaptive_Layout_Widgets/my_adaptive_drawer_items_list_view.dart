import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_drawer_item.dart';

class MyCustomAdaptiveDrawerItemsListView extends StatelessWidget {
  const MyCustomAdaptiveDrawerItemsListView({
    super.key,
    required this.myDrawerItemsList,
  });

  final List<MyCustomAdaptiveDrawerItem> myDrawerItemsList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: myDrawerItemsList.length,
      itemBuilder: (context, index) {
        return myDrawerItemsList[index];
      },
    );
  }
}
