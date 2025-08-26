import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dot_indicator.dart';

class MyCustomDotIndicatorsList extends StatelessWidget {
  const MyCustomDotIndicatorsList({super.key, required this.currentPageIndex});
  final int currentPageIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.only(right: 6),
          child: MyCustomDotIndicator(isActive: index == currentPageIndex),
        ),
      ),
    );
  }
}
