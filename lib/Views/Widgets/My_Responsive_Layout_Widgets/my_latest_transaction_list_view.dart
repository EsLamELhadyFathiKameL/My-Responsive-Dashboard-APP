import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/ModeLs/my_custom_user_info_model.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_images.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_user_info_list_tile.dart';

class MyCustomLatestTransactionListView extends StatelessWidget {
  const MyCustomLatestTransactionListView({super.key});
  static const List<MyCustomUserInfoModeL> myLatestTransactionsList = [
    MyCustomUserInfoModeL(
      image: Assets.avatar1,
      titLe: "Madrani Andi",
      subtitLe: "Madraniadi20@gmail",
    ),
    MyCustomUserInfoModeL(
      image: Assets.avatar2,
      titLe: "Josua Nunito",
      subtitLe: "Josh Nunito@gmail.com",
    ),
    MyCustomUserInfoModeL(
      image: Assets.avatar1,
      titLe: "Madrani Andi",
      subtitLe: "Madraniadi20@gmail",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            myLatestTransactionsList.map((e) {
              return IntrinsicWidth(
                child: MyCustomUserInfoListTiLe(myCustomUserInfoModeL: e),
              );
            }).toList(),
      ),
    );
    // return SizedBox(
    //   height: 80,
    //   child: ListView.builder(
    //     scrollDirection: Axis.horizontal,
    //     itemCount: myLatestTransactionsList.length,
    //     itemBuilder: (BuildContext context, int index) {
    //       return IntrinsicWidth(
    //         child: MyCustomUserInfoListTiLe(
    //           myCustomUserInfoModeL: myLatestTransactionsList[index],
    //         ),
    //       );
    //     }
    //     ),
    // );
  }
}
