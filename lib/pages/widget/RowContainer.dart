import 'package:flutter/material.dart';
import 'package:plant_app/pages/Colors.dart';
import 'package:plant_app/pages/widget/BoldText.dart';

class Rowcontainer extends StatelessWidget {
  final String title;
  final String buttonText;

  const Rowcontainer({Key? key, required this.title, required this.buttonText})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            BoldText(text: title, fontSize: 20),
            Spacer(),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 30,
                width: 70,
                color: MainColor,
                child: Center(
                  child: BoldText(
                    text: buttonText,
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
