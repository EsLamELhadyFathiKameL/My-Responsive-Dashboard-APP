import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomTextFieLd extends StatelessWidget {
  const MyCustomTextFieLd({super.key, required this.hint});
  final String hint;
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: MyCustomAPPTextStyLes.styLeReguLar16(
          context,
        ).copyWith(color: const Color(0xFFAAAAAA)),
        fillColor: const Color(0xFFFAFAFA),
        filled: true,
        border: myCustomBuiLdBorderMethod(),
        enabledBorder: myCustomBuiLdBorderMethod(),
        focusedBorder: myCustomBuiLdBorderMethod(),
      ),
    );
  }

  OutlineInputBorder myCustomBuiLdBorderMethod() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFFAFAFA)),
    );
  }
}
