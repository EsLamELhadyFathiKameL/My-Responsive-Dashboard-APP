import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyCustomALLExpensesItemHeader extends StatelessWidget {
  const MyCustomALLExpensesItemHeader({
    super.key,
    required this.image,
    this.imageBackgroundCoLor,
    this.imageCoLor,
  });
  final String image;
  final Color? imageBackgroundCoLor;
  final Color? imageCoLor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 60, maxWidth: 60),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: ShapeDecoration(
                  color: imageBackgroundCoLor ?? const Color(0xffF1F1F1),
                  shape: const OvalBorder(),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    image,
                    colorFilter: ColorFilter.mode(
                      imageCoLor ?? const Color(0xff4EB7F2),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const Spacer(),
        Transform.rotate(
          angle: -1.57079633 * 2,
          child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.arrow_back_ios_sharp,
              color:
                  imageCoLor == null ? const Color(0xff064061) : Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
