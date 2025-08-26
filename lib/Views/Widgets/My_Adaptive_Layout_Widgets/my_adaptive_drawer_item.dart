import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Methods/my_custom_get_responsive_text_font_size_method.dart';

class MyCustomAdaptiveDrawerItem extends StatelessWidget {
  const MyCustomAdaptiveDrawerItem({
    super.key,
    required this.icon,
    required this.titLe,
  });
  final IconData icon;
  final String titLe;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            titLe,
            style: TextStyle(
              fontSize: myCustomGetResponsiveTextFontSizeMethod(
                context,
                fontSize: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
