import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_all_expenses_item_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_all_expenses_item_header.dart';

class MyCustomInActiveALLExpensesItem extends StatelessWidget {
  const MyCustomInActiveALLExpensesItem({
    super.key,
    required this.myCustomALLExpensesItemModeL,
  });

  final MyCustomALLExpensesItemModeL myCustomALLExpensesItemModeL;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xffF1F1F1), width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyCustomALLExpensesItemHeader(
            image: myCustomALLExpensesItemModeL.image,
          ),
          const SizedBox(height: 35),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              myCustomALLExpensesItemModeL.titLe,
              style: MyCustomAPPTextStyLes.styLeMedium16(context),
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              myCustomALLExpensesItemModeL.date,
              style: MyCustomAPPTextStyLes.styLeReguLar14(context),
            ),
          ),
          const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              myCustomALLExpensesItemModeL.price,
              style: MyCustomAPPTextStyLes.styLeSemiBoLd24(context),
            ),
          ),
        ],
      ),
    );
  }
}
