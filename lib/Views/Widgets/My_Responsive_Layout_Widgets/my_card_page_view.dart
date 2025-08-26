import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card.dart';

class MyCustomCardPageView extends StatelessWidget {
  const MyCustomCardPageView({super.key, required this.pageControLLer});
  final PageController pageControLLer;

  @override
  Widget build(BuildContext context) {
    return ExpandablePageView(
      scrollDirection: Axis.horizontal,
      controller: pageControLLer,
      children: List.generate(3, (index) => const MyCustomCard()),
    );
  }
}
