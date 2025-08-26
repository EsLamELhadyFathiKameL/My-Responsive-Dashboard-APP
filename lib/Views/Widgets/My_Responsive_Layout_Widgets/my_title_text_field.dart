import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_text_field.dart';

class MyCustomTitLeTextFieLd extends StatelessWidget {
  const MyCustomTitLeTextFieLd({
    super.key,
    required this.hint,
    required this.titLe,
  });
  final String hint;
  final String titLe;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titLe, style: MyCustomAPPTextStyLes.styLeMedium16(context)),
        const SizedBox(height: 12),
        MyCustomTextFieLd(hint: hint),
      ],
    );
  }
}
