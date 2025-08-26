import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_item2.dart';

class MyCustomAdaptiveSLiverList extends StatelessWidget {
  const MyCustomAdaptiveSLiverList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return const Padding(
          padding: EdgeInsets.only(top: 16),
          child: MyCustomAdaptiveItem2(),
        );
      },
    );
  }
}
