import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_sliver_grid.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_sliver_list.dart';

class MyCustomAdaptiveMobiLeLayout extends StatelessWidget {
  const MyCustomAdaptiveMobiLeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 16)),
        MyCustomAdaptiveSLiverGrid(),
        MyCustomAdaptiveSLiverList(),
      ],
    );
  }
}
