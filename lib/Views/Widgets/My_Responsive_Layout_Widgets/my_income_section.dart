import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_background_container.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_chart.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_details.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_header.dart';

class MyCustomIncomeSection extends StatelessWidget {
  const MyCustomIncomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyCustomBackgroundContainer(
      chiLd: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: MyCustomIncomeHeader()),
          SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(child: MyCustomIncomeChart()),
          MyCustomIncomeDetaiLs(),
        ],
      ),
    );
  }
}
