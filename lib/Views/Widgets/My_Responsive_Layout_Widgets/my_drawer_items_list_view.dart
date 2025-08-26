import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_drawer_item_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_images.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_drawer_item.dart';

class MyCustomDrawerItemsListView extends StatefulWidget {
  const MyCustomDrawerItemsListView({super.key});

  @override
  State<MyCustomDrawerItemsListView> createState() =>
      _MyCustomDrawerItemsListViewState();
}

class _MyCustomDrawerItemsListViewState
    extends State<MyCustomDrawerItemsListView> {
  final List<MyCustomDrawerItemModeL> myDrawerItemsList = const [
    MyCustomDrawerItemModeL(image: Assets.dashboard, titLe: "My Dashboard"),
    MyCustomDrawerItemModeL(
      image: Assets.myTransaction,
      titLe: "My Transaction",
    ),
    MyCustomDrawerItemModeL(
      image: Assets.walletAccount,
      titLe: "Wallet Account",
    ),
    MyCustomDrawerItemModeL(
      image: Assets.myInvestments,
      titLe: "My Investments",
    ),
  ];

  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: myDrawerItemsList.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (activeIndex != index) {
              setState(() {
                activeIndex = index;
              });
            }
          },
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: MyCustomDrawerItem(
              myCustomDrawerItemModeL: myDrawerItemsList[index],
              isActive: activeIndex == index,
            ),
          ),
        );
      },
    );
  }
}
