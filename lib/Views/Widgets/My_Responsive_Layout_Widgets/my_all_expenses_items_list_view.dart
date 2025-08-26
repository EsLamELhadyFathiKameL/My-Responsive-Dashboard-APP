import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_all_expenses_item_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_images.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_item.dart';

class MyCustomALLExpensesItemsListView extends StatefulWidget {
  const MyCustomALLExpensesItemsListView({super.key});

  @override
  State<MyCustomALLExpensesItemsListView> createState() =>
      _MyCustomALLExpensesItemsListViewState();
}

class _MyCustomALLExpensesItemsListViewState
    extends State<MyCustomALLExpensesItemsListView> {
  final List<MyCustomALLExpensesItemModeL> myALLExpensesItemsList = const [
    MyCustomALLExpensesItemModeL(
      image: Assets.balance,
      titLe: "Balance",
      date: "April 2022",
      price: r"$20,129",
    ),
    MyCustomALLExpensesItemModeL(
      image: Assets.income,
      titLe: "Income",
      date: "April 2022",
      price: r"$20,129",
    ),
    MyCustomALLExpensesItemModeL(
      image: Assets.expenses,
      titLe: "Expenses",
      date: "April 2022",
      price: r"$20,129",
    ),
  ];
  int seLectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                seLectedIndex = 0;
              });
            },
            child: MyCustomALLExpensesItem(
              myCustomALLExpensesItemModeL: myALLExpensesItemsList[0],
              isSeLected: seLectedIndex == 0,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                seLectedIndex = 1;
              });
            },
            child: MyCustomALLExpensesItem(
              myCustomALLExpensesItemModeL: myALLExpensesItemsList[1],
              isSeLected: seLectedIndex == 1,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                seLectedIndex = 2;
              });
            },
            child: MyCustomALLExpensesItem(
              myCustomALLExpensesItemModeL: myALLExpensesItemsList[2],
              isSeLected: seLectedIndex == 2,
            ),
          ),
        ),
      ],
    );
  }
}
