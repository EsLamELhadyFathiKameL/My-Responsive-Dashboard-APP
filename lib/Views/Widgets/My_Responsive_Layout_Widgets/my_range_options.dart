import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomRangeOptions extends StatelessWidget {
  const MyCustomRangeOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xffF1F1F1), width: 1),
        ),
      ),
      child: Row(
        children: [
          Text("MonthLy", style: MyCustomAPPTextStyLes.styLeMedium16(context)),
          const SizedBox(width: 15),
          Transform.rotate(
            angle: -1.57079633,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.arrow_back_ios_sharp,
                color: Color(0xff064061),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
