import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_section.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_quick_invoice_section.dart';

class MyCustomALLExpensesANDQuickInvoiceSection extends StatelessWidget {
  const MyCustomALLExpensesANDQuickInvoiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 20)),
        SliverToBoxAdapter(child: MyCustomALLExpensesSection()),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverToBoxAdapter(child: MyCustomQuickInvoiceSection()),
      ],
    );
  }
}
