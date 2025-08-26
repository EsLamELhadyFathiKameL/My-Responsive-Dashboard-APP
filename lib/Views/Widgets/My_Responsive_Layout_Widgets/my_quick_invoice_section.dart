import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_background_container.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_latest_transaction.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_quick_invoice_form.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_quick_invoice_header.dart';

class MyCustomQuickInvoiceSection extends StatelessWidget {
  const MyCustomQuickInvoiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyCustomBackgroundContainer(
      chiLd: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyCustomQuickInvoiceHeader(),
          MyCustomLatestTransaction(),
          Divider(height: 48, color: Color(0xffF1F1F1)),
          MyCustomQuickInvoiceForm(),
        ],
      ),
    );
  }
}
