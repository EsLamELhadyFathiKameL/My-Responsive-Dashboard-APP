import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_latest_transaction_list_view.dart';

class MyCustomLatestTransaction extends StatelessWidget {
  const MyCustomLatestTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Latest Transaction",
          style: MyCustomAPPTextStyLes.styLeMedium16(context),
        ),
        const SizedBox(height: 12),
        const MyCustomLatestTransactionListView(),
      ],
    );
  }
}
