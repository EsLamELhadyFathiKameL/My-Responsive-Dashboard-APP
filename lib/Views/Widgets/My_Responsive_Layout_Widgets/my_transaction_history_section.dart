import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_transaction_history_header.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_transaction_history_items_list_view.dart';

class MyCustomTransactionHistorySection extends StatelessWidget {
  const MyCustomTransactionHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const MyCustomTransactionHistoryHeader(),
        const SizedBox(height: 10),
        Text(
          "13 April 2022",
          style: MyCustomAPPTextStyLes.styLeReguLar14(
            context,
          ).copyWith(color: const Color(0xffAAAAAA)),
        ),
        const SizedBox(height: 4),
        const MyCustomTransactionHistoryItemsListView(),
      ],
    );
  }
}
