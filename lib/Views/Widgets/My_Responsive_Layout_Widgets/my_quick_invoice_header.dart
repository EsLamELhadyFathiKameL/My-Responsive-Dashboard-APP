import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomQuickInvoiceHeader extends StatelessWidget {
  const MyCustomQuickInvoiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "Quick Invoice",
          style: MyCustomAPPTextStyLes.styLeSemiBoLd20(context),
        ),
        const Spacer(),
        Container(
          height: 48,
          width: 48,
          decoration: const ShapeDecoration(
            color: Color(0xffFAFAFA),
            shape: OvalBorder(),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Color(0xff4EB7F2)),
          ),
        ),
      ],
    );
  }
}
