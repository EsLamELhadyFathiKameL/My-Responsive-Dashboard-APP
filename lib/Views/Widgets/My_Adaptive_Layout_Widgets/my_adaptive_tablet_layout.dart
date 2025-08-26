import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_items_list_view.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_sliver_list.dart';

class MyCustomAdaptiveTabLetLayout extends StatelessWidget {
  const MyCustomAdaptiveTabLetLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 16)),
        MyCustomAdaptiveItemsListView(),
        MyCustomAdaptiveSLiverList(),
      ],
    );
  }
}
