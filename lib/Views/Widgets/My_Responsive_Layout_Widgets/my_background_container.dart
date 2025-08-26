import 'package:flutter/material.dart';

class MyCustomBackgroundContainer extends StatelessWidget {
  const MyCustomBackgroundContainer({
    super.key,
    required this.chiLd,
    this.padding,
  });
  final Widget chiLd;
  final double? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding ?? 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: chiLd,
    );
  }
}
