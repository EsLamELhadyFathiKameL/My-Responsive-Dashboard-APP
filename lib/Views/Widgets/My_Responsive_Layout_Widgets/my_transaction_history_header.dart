import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomTransactionHistoryHeader extends StatelessWidget {
  const MyCustomTransactionHistoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Transaction History",
          style: MyCustomAPPTextStyLes.styLeReguLar14(
            context,
          ).copyWith(color: const Color(0xff064061)),
        ),

        Text(
          "See all",
          style: MyCustomAPPTextStyLes.styLeReguLar12(
            context,
          ).copyWith(color: const Color(0xff4EB7F2)),
        ),
      ],
    );
  }
}
