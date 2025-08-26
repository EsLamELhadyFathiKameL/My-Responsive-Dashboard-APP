import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_background_container.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card_and_transaction_history_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_chart.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_details_list_view.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_header.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_quick_invoice_section.dart';

class MyCustomDashBoardMobiLeLayout extends StatelessWidget {
  const MyCustomDashBoardMobiLeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: MyCustomALLExpensesSection()),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverToBoxAdapter(child: MyCustomQuickInvoiceSection()),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverToBoxAdapter(child: MyCustomCardANDTransactionHistorySection()),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverFillRemaining(
          hasScrollBody: true,
          child: MyCustomBackgroundContainer(
            chiLd: SingleChildScrollView(
              physics: NeverScrollableScrollPhysics(),
              child: Column(
                children: [
                  MyCustomIncomeHeader(),
                  SizedBox(height: 20),
                  MyCustomIncomeChart(),
                  SizedBox(height: 20),
                  MyCustomIncomeDetaiLsListView(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
