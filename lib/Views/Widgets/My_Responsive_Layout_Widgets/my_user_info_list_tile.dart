import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_user_info_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_size_config.dart';

class MyCustomUserInfoListTiLe extends StatelessWidget {
  const MyCustomUserInfoListTiLe({
    super.key,
    required this.myCustomUserInfoModeL,
  });
  final MyCustomUserInfoModeL myCustomUserInfoModeL;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffFAFAFA),
      elevation: 0,
      child: Center(
        child: ListTile(
          leading: FittedBox(
            fit: BoxFit.scaleDown,
            child: SvgPicture.asset(
              myCustomUserInfoModeL.image,
              width: MyCustomSizeConfig.width * 0.05,
              height: MyCustomSizeConfig.height * 0.05,
            ),
          ),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              myCustomUserInfoModeL.titLe,
              style: MyCustomAPPTextStyLes.styLeReguLar14(context).copyWith(
                color: const Color(0xff064061),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          subtitle: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              myCustomUserInfoModeL.subtitLe,
              style: MyCustomAPPTextStyLes.styLeReguLar12(context),
            ),
          ),
        ),
      ),
    );
  }
}
