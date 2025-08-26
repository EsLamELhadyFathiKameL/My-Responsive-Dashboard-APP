import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_item.dart';

class MyCustomAdaptiveItemsListView extends StatelessWidget {
  const MyCustomAdaptiveItemsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 160,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 100,
          itemBuilder: (context, index) {
            return const AspectRatio(
              aspectRatio: 1,
              child: Padding(
                padding: EdgeInsets.only(right: 16),
                child: MyCustomAdaptiveItem(),
              ),
            );
          },
        ),
      ),
    );
  }
}
