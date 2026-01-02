import 'package:flutter/material.dart';
import 'package:plant_app/data/plant_data_list.dart';
import 'package:plant_app/pages/Colors.dart';
import 'package:plant_app/pages/widget/BoldText.dart';
import 'package:plant_app/pages/widget/PlantCard.dart';
import 'package:plant_app/pages/widget/RowContainer.dart';
import 'package:plant_app/pages/widget/TextInput.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SingleChildScrollView(
          child: Column(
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
                    padding: const EdgeInsets.only(
                      top: 70,
                      left: 20,
                      right: 20,
                    ),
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
              SizedBox(
                height: 300,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: plants.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 20,
                        ),
                        child: Plantcard(plant: plants[index]),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Rowcontainer(title: "Feature Plant", buttonText: "More"),
              ),

              SizedBox(
                height: 300,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: plants.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 20,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10, left: 10),
                          child: Plantcard(plant: plants[index]),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
