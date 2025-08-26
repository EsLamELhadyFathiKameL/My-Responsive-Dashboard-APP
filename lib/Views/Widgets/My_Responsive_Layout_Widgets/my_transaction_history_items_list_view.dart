import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_transaction_history_model.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_transaction_history_item.dart';

class MyCustomTransactionHistoryItemsListView extends StatelessWidget {
  const MyCustomTransactionHistoryItemsListView({super.key});
  static const List<MyCustomTransactionHistoryModeL>
  myTransactionHistoryItemsList = [
    MyCustomTransactionHistoryModeL(
      titLe: "Withdraw",
      date: "13 Apr, 2022 ",
      amount: r"$20,129",
      isWithdrawaL: true,
    ),
    MyCustomTransactionHistoryModeL(
      titLe: "Deposit",
      date: "13 Apr, 2022",
      amount: r"$2,000",
      isWithdrawaL: false,
    ),
    MyCustomTransactionHistoryModeL(
      titLe: "Deposit",
      date: "13 Apr, 2022",
      amount: r"$20,129",
      isWithdrawaL: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: myTransactionHistoryItemsList.length,
      itemBuilder: (context, index) {
        return MyCustomTransactionHistoryItem(
          myCustomTransactionHistoryModeL: myTransactionHistoryItemsList[index],
        );
      },
    );
  }
}
