import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_images.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';

class MyCustomCard extends StatelessWidget {
  const MyCustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 420 / 225,
      child: Container(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage(Assets.cardBackground),
            fit: BoxFit.fill,
          ),
          color: const Color(0xff4EB7F2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                minTileHeight: 0,
                title: Text(
                  "Name card",
                  style: MyCustomAPPTextStyLes.styLeReguLar12(
                    context,
                  ).copyWith(color: Colors.white),
                ),
                subtitle: Text(
                  "Syah Bandi",
                  style: MyCustomAPPTextStyLes.styLeReguLar14(
                    context,
                  ).copyWith(color: Colors.white),
                ),
                trailing: SvgPicture.asset(Assets.gallery),
              ),
              const Expanded(child: SizedBox()),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Text(
                    "0918 8124 0042 8129",
                    style: MyCustomAPPTextStyLes.styLeSemiBoLd16(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                  Text(
                    "12/20 - 124",
                    style: MyCustomAPPTextStyLes.styLeReguLar12(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
