import 'package:flutter/material.dart';
import 'package:plant_app/pages/Colors.dart';
import 'package:plant_app/pages/widget/LightText.dart';

class Textinput extends StatelessWidget {
  const Textinput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        label: LightText(
          text: "Search",
          color: MainColor.withOpacity(0.5),
          fontSize: 18,
        ),
        hintStyle: TextStyle(
          color: MainColor.withOpacity(0.5),
          fontWeight: FontWeight.w300,
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
      ),
    );
  }
}
