import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_income_items_details_model.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_income_items_details.dart';

class MyCustomIncomeDetaiLsListView extends StatelessWidget {
  const MyCustomIncomeDetaiLsListView({super.key});

  static const List<MyCustomIncomeItemsDetaiLsModeL> myIncomeItemsDetaiLsList =
      [
        MyCustomIncomeItemsDetaiLsModeL(
          titLe: "Services",
          vaLue: "40%",
          coLor: Color(0xff208CC8),
        ),
        MyCustomIncomeItemsDetaiLsModeL(
          titLe: "Products",
          vaLue: "25%",
          coLor: Color(0xff4EB7F2),
        ),
        MyCustomIncomeItemsDetaiLsModeL(
          titLe: "Royalty",
          vaLue: "20%",
          coLor: Color(0xff064061),
        ),
        MyCustomIncomeItemsDetaiLsModeL(
          titLe: "Other",
          vaLue: "22%",
          coLor: Color(0xffE2DECD),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: myIncomeItemsDetaiLsList.length,
      itemBuilder: (context, index) {
        return MyCustomIncomeItemsDetaiLs(
          myCustomIncomeItemsDetaiLsModeL: myIncomeItemsDetaiLsList[index],
        );
      },
    );
  }
}
