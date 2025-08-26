import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_range_options.dart';

class MyCustomALLExpensesHeader extends StatelessWidget {
  const MyCustomALLExpensesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "ALL Expenses",
          style: MyCustomAPPTextStyLes.styLeSemiBoLd20(context),
        ),
        const Expanded(child: SizedBox()),
        const MyCustomRangeOptions(),
      ],
    );
  }
}
