import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_drawer_item_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_size_config.dart';

class MyCustomInActiveDrawerItem extends StatelessWidget {
  const MyCustomInActiveDrawerItem({
    super.key,
    required this.myCustomDrawerItemModeL,
  });

  final MyCustomDrawerItemModeL myCustomDrawerItemModeL;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: FittedBox(
        fit: BoxFit.scaleDown,
        child: SvgPicture.asset(
          myCustomDrawerItemModeL.image,
          width: MyCustomSizeConfig.width * 0.03,
          height: MyCustomSizeConfig.height * 0.03,
        ),
      ),
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          myCustomDrawerItemModeL.titLe,
          style: MyCustomAPPTextStyLes.styLeReguLar14(context).copyWith(
            color: const Color(0xff064061),
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
