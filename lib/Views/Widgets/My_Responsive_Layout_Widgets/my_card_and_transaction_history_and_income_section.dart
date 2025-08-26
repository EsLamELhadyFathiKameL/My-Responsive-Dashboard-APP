import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card_and_transaction_history_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_section.dart';

class MyCustomCardANDTransactionHistoryANDIncomeSection
    extends StatelessWidget {
  const MyCustomCardANDTransactionHistoryANDIncomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(child: MyCustomCardANDTransactionHistorySection()),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverFillRemaining(
          hasScrollBody: true,
          child: MyCustomIncomeSection(),
        ),
      ],
    );
  }
}
