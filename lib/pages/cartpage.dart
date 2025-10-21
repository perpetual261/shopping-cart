import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food.dart';
import '../models/shop.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Shop>(
      builder: (context, value, child) => Scaffold(
        body: ListView.builder(
          itemCount: value.cart.length,
          itemBuilder: (context, index) {
            // final Food food = value.cart[index];
            // final String food = food.name;
            // final double food = food.price;

            return ListTile();
          },
        ),
      ),
    );
  }
}
