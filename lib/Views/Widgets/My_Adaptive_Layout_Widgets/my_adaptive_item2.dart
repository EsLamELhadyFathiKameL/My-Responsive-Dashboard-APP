import 'package:flutter/material.dart';

class MyCustomAdaptiveItem2 extends StatelessWidget {
  const MyCustomAdaptiveItem2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xffECECEC),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
