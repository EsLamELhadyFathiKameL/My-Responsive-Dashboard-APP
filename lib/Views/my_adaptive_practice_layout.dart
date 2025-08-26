import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_drawer.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_layout_body.dart';

class MyAdaptivePracticeLayout extends StatefulWidget {
  const MyAdaptivePracticeLayout({super.key});

  @override
  State<MyAdaptivePracticeLayout> createState() =>
      _MyAdaptivePracticeLayoutState();
}

class _MyAdaptivePracticeLayoutState extends State<MyAdaptivePracticeLayout> {
  GlobalKey<ScaffoldState> scaffoLdKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoLdKey,
      drawer: const MyCustomAdaptiveDrawer(),
      backgroundColor: const Color(0xffDBDBDB),
      appBar:
          MediaQuery.of(context).size.width < 900
              ? AppBar(
                backgroundColor: Colors.black,
                leading: GestureDetector(
                  onTap: () => scaffoLdKey.currentState!.openDrawer(),
                  child: const Icon(Icons.menu, color: Colors.white),
                ),
              )
              : null,
      body: const MyCustomAdaptiveLayoutBody(),
    );
  }
}
