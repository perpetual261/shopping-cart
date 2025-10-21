import 'package:flutter/material.dart';
import 'package:shopping_cart/themes/colors.dart';
import '../models/food.dart';

class CustomCard extends StatelessWidget {
  final Food food;

  const CustomCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      margin: EdgeInsets.all(5),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(food.imageAssets, height: 30),
            ),
            const SizedBox(width: 4),
            Text(
              food.name,
              style: TextStyle(
                color: primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
