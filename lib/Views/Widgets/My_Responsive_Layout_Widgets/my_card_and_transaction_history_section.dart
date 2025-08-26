import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_background_container.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_transaction_history_section.dart';

class MyCustomCardANDTransactionHistorySection extends StatelessWidget {
  const MyCustomCardANDTransactionHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyCustomBackgroundContainer(
      chiLd: Column(
        children: [
          MyCustomCardSection(),
          Divider(height: 20, color: Color(0xffF1F1F1)),
          MyCustomTransactionHistorySection(),
        ],
      ),
    );
  }
}
