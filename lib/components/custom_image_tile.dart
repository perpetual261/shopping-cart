import 'package:flutter/material.dart';
import 'package:shopping_cart/themes/colors.dart';
import '../models/food.dart';

class CustomImageTile extends StatelessWidget {
  final Food food;
  final IconButton iconButton;
  final void Function()? onPressed;
  final void Function()? onTap;

  const CustomImageTile({
    super.key,
    required this.iconButton,
    this.onPressed,
    required this.food,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 300,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                food.imageAssets,
                height: 400,
                width: 500,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 3,
              right: 5,
              child: CircleAvatar(
                backgroundColor: Colors.yellow,
                child: IconButton(
                  onPressed: onPressed,
                  icon: iconButton,
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
            Positioned(
              bottom: 3,
              right: 5,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.yellow,
                ),
                child: Text(
                  food.name,
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
