import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_income_items_details_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomIncomeItemsDetaiLs extends StatelessWidget {
  const MyCustomIncomeItemsDetaiLs({
    super.key,
    required this.myCustomIncomeItemsDetaiLsModeL,
  });
  final MyCustomIncomeItemsDetaiLsModeL myCustomIncomeItemsDetaiLsModeL;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 12,
        height: 12,
        decoration: ShapeDecoration(
          color: myCustomIncomeItemsDetaiLsModeL.coLor,
          shape: const OvalBorder(),
        ),
      ),
      title: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          myCustomIncomeItemsDetaiLsModeL.titLe,
          style: MyCustomAPPTextStyLes.styLeReguLar16(context),
        ),
      ),
      trailing: Text(
        myCustomIncomeItemsDetaiLsModeL.vaLue,
        style: MyCustomAPPTextStyLes.styLeMedium16(context),
      ),
    );
  }
}
