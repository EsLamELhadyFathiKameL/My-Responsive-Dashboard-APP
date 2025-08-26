import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomIncomeHeader extends StatelessWidget {
  const MyCustomIncomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Income",
          style: MyCustomAPPTextStyLes.styLeBoLd16(
            context,
          ).copyWith(color: const Color(0xff064061)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xffF1F1F1), width: 1),
            ),
          ),
          child: Row(
            children: [
              Text(
                "MonthLy",
                style: MyCustomAPPTextStyLes.styLeReguLar14(
                  context,
                ).copyWith(color: const Color(0xff064061)),
              ),
              const SizedBox(width: 8),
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
        ),
      ],
    );
  }
}
