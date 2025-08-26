import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomButton extends StatelessWidget {
  const MyCustomButton({super.key, this.backgroundCoLor, this.textColor});
  final Color? backgroundCoLor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundCoLor ?? const Color(0xff4DB7F2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          "Send Money",
          style: MyCustomAPPTextStyLes.styLeSemiBoLd18(
            context,
          ).copyWith(color: textColor),
        ),
      ),
    );
  }
}
