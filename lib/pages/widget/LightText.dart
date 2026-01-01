import 'package:flutter/material.dart';

class LightText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;

  const LightText({Key? key, required this.text, this.fontSize, this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w300, // light text
        fontSize: fontSize ?? 16,
        color: color ?? Colors.black,
      ),
    );
  }
}
