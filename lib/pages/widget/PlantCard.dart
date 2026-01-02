import 'package:flutter/material.dart';
import 'package:plant_app/pages/Colors.dart';
import 'package:plant_app/pages/widget/BoldText.dart';
import 'package:plant_app/pages/widget/LightText.dart';
import 'package:plant_app/models/plant_model.dart';

class Plantcard extends StatelessWidget {
  final PlantModel plant;

  const Plantcard({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 10),
            color: MainColor.withOpacity(0.2),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(plant.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // TEXT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      BoldText(text: plant.name),
                      const Spacer(),
                      LightText(
                        text: plant.price,
                        color: MainColor.withOpacity(0.8),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  LightText(
                    text: plant.country,
                    color: MainColor.withOpacity(0.3),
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
