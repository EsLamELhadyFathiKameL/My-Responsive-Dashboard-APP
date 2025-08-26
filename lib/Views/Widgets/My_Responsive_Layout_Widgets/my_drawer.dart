import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_drawer_item_model.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_user_info_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_images.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_drawer_items_list_view.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_inactive_drawer_item.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_user_info_list_tile.dart';

class MyCustomDrawer extends StatelessWidget {
  const MyCustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      color: Colors.white,
      child: const CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: MyCustomUserInfoListTiLe(
              myCustomUserInfoModeL: MyCustomUserInfoModeL(
                image: Assets.avatar1,
                titLe: "Lekan Okeowo",
                subtitLe: "demo@gmail.com",
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 8)),
          MyCustomDrawerItemsListView(),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(child: SizedBox(height: 10)),
                MyCustomInActiveDrawerItem(
                  myCustomDrawerItemModeL: MyCustomDrawerItemModeL(
                    image: Assets.settingSystem,
                    titLe: "Settings System",
                  ),
                ),
                MyCustomInActiveDrawerItem(
                  myCustomDrawerItemModeL: MyCustomDrawerItemModeL(
                    image: Assets.logoutAccount,
                    titLe: "Logout Account",
                  ),
                ),
                SizedBox(height: 25),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
