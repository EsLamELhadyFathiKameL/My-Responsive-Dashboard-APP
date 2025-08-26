import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_transaction_history_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomTransactionHistoryItem extends StatelessWidget {
  const MyCustomTransactionHistoryItem({
    super.key,
    required this.myCustomTransactionHistoryModeL,
  });
  final MyCustomTransactionHistoryModeL myCustomTransactionHistoryModeL;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xffFAFAFA),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Transform.translate(
          offset: const Offset(-10, 0),
          child: Text(
            myCustomTransactionHistoryModeL.titLe,
            style: MyCustomAPPTextStyLes.styLeReguLar14(
              context,
            ).copyWith(color: const Color(0xff064061)),
          ),
        ),
        subtitle: Transform.translate(
          offset: const Offset(-10, 0),
          child: Text(
            myCustomTransactionHistoryModeL.date,
            style: MyCustomAPPTextStyLes.styLeReguLar14(
              context,
            ).copyWith(color: const Color(0xffAAAAAA)),
          ),
        ),
        trailing: Transform.translate(
          offset: const Offset(15, 0),
          child: Text(
            myCustomTransactionHistoryModeL.amount,
            style: MyCustomAPPTextStyLes.styLeSemiBoLd16(context).copyWith(
              color:
                  myCustomTransactionHistoryModeL.isWithdrawaL
                      ? const Color(0xffF3735E)
                      : const Color(0xff7DD97B),
            ),
          ),
        ),
      ),
    );
  }
}
