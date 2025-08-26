import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_drawer_item.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Adaptive_Layout_Widgets/my_adaptive_drawer_items_list_view.dart';

class MyCustomAdaptiveDrawer extends StatelessWidget {
  const MyCustomAdaptiveDrawer({super.key});
  final List<MyCustomAdaptiveDrawerItem> myDrawerItemsList = const [
    MyCustomAdaptiveDrawerItem(icon: Icons.home, titLe: "D A S H B O A R D"),
    MyCustomAdaptiveDrawerItem(icon: Icons.settings, titLe: "S E T T I N G S"),
    MyCustomAdaptiveDrawerItem(icon: Icons.info, titLe: "A B O U T"),
    MyCustomAdaptiveDrawerItem(icon: Icons.logout, titLe: "L O G O U T"),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xffDBDBDB),
      child: Column(
        children: [
          const DrawerHeader(
            child: Icon(FontAwesomeIcons.solidHeart, size: 65),
          ),
          const SizedBox(height: 16),
          MyCustomAdaptiveDrawerItemsListView(
            myDrawerItemsList: myDrawerItemsList,
          ),
        ],
      ),
    );
  }
}
