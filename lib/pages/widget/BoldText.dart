import 'package:flutter/material.dart';

// 1. Create a reusable BoldText widget
class BoldText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;

  const BoldText({Key? key, required this.text, this.fontSize, this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: fontSize ?? 16,
        color: color ?? Colors.black,
      ),
    );
  }
}
