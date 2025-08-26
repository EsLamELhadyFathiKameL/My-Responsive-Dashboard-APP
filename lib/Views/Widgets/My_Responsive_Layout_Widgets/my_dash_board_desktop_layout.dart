import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_and_quick_invoice_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card_and_transaction_history_and_income_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_drawer.dart';

class MyCustomDashBoardDesktopLayout extends StatelessWidget {
  const MyCustomDashBoardDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: MyCustomDrawer()),
        SizedBox(width: 15),
        Expanded(flex: 2, child: MyCustomALLExpensesANDQuickInvoiceSection()),
        SizedBox(width: 15),
        Expanded(child: MyCustomCardANDTransactionHistoryANDIncomeSection()),
      ],
    );
  }
}
