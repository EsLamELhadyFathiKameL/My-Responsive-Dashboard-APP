import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_button.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_title_text_field.dart';

class MyCustomQuickInvoiceForm extends StatelessWidget {
  const MyCustomQuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MyCustomTitLeTextFieLd(
                hint: "Type customer name",
                titLe: "Customer name",
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: MyCustomTitLeTextFieLd(
                hint: "Type customer email",
                titLe: "Customer Email",
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: MyCustomTitLeTextFieLd(
                hint: "Type customer name",
                titLe: "Item name",
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: MyCustomTitLeTextFieLd(hint: "USD", titLe: "Item mount"),
            ),
          ],
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: MyCustomButton(
                backgroundCoLor: Colors.transparent,
                textColor: Color(0xff4DB7F2),
              ),
            ),
            SizedBox(width: 24),
            Expanded(child: MyCustomButton()),
          ],
        ),
      ],
    );
  }
}
