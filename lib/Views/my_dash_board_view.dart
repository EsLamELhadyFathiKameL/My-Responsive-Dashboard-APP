import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_size_config.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dash_board_desktop_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dash_board_mobile_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dash_board_tablet_layout.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_drawer.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_responsive_layout_builder.dart';

class MyDashBoardView extends StatefulWidget {
  const MyDashBoardView({super.key});

  @override
  State<MyDashBoardView> createState() => _MyDashBoardViewState();
}

class _MyDashBoardViewState extends State<MyDashBoardView> {
  GlobalKey<ScaffoldState> scaffoLdKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    MyCustomSizeConfig.init(context);
    return Scaffold(
      key: scaffoLdKey,
      drawer:
          MyCustomSizeConfig.width < MyCustomSizeConfig.tabLet
              ? const MyCustomDrawer()
              : null,
      backgroundColor: const Color(0xffF7F9FA),
      appBar:
          MyCustomSizeConfig.width < MyCustomSizeConfig.tabLet
              ? AppBar(
                title: Text(
                  "My Dash Board APP",
                  style: MyCustomAPPTextStyLes.styLeBoLd16(context),
                ),
                centerTitle: true,
                elevation: 0,
                backgroundColor: const Color(0xffFAFAFA),
                leading: IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    scaffoLdKey.currentState!.openDrawer();
                  },
                ),
              )
              : null,
      body: MyCustomResponsiveLayoutBuiLder(
        mobiLeLayout:
            (BuildContext context) => const MyCustomDashBoardMobiLeLayout(),

        tabLetLayout:
            (BuildContext context) => const MyCustomDashBoardTabLetLayout(),
        desktopLayout:
            (BuildContext context) => const MyCustomDashBoardDesktopLayout(),
      ),
    );
  }
}
