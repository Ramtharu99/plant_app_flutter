import 'package:flutter/material.dart';
import 'package:plant_app/pages/Colors.dart';
import 'package:plant_app/pages/widget/BoldText.dart';
import 'package:plant_app/pages/widget/LightText.dart';
import 'package:plant_app/pages/widget/RowContainer.dart';
import 'package:plant_app/pages/widget/TextInput.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                  child: Container(
                    height: 300,
                    width: double.infinity,
                    color: MainColor,
                  ),
                ),

                // Menu icon
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Image(
                    image: AssetImage("assets/icons/menu.png"),
                    height: 30,
                    width: 30,
                  ),
                ),

                // Greeting and logo row
                Padding(
                  padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
                  child: Row(
                    children: [
                      BoldText(
                        text: "Hi Uishopy!",
                        fontSize: 20,
                        color: Colors.white,
                      ),
                      const Spacer(),
                      Image.asset("assets/images/logo.png"),
                    ],
                  ),
                ),
                Positioned(
                  top: 260,
                  left: 20,
                  right: 20,
                  child: Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: MainColor.withOpacity(0.2),
                          offset: const Offset(0, 5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(child: const Textinput()),
                        Container(
                          height: 50,
                          width: 50,
                          margin: const EdgeInsets.only(right: 10),
                          child: Image.asset("assets/icons/search.png"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: const Rowcontainer(
                title: "Recomended",
                buttonText: "More",
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 180,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 180,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 200,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/images/image_1.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const BoldText(text: "SAMANTHA"),
                                    const Spacer(),
                                    LightText(
                                      text: "\$400",
                                      color: MainColor.withOpacity(0.8),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                LightText(
                                  text: "RUSSIA",
                                  color: MainColor.withOpacity(0.3),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
