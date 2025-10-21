import 'package:flutter/material.dart';

import 'food.dart';

class Shop extends ChangeNotifier {
  final List<Food> _cart = [];

  List<Food> get foods => _foods;

  List<Food> get cart => _cart;

  final List<Food> _foods = [
    Food(
      id: '1',
      name: 'Fried Rice',
      imageAssets: 'assets/images/fried_rice.jpeg',
      description:
          'Golden rice stir-fried with vegetables,seasoning and sometimes liver or prawns. Perfectly savory and colorful, a favorite party special.',
      price: 1500,
    ),
    Food(
      id: '2',
      name: 'Native Rice',
      imageAssets: 'assets/images/native_rice.jpeg',
      description:
          'A Native rice for you and your taste bud excitingly garnished with all sort of proteins.',
      price: 2000,
    ),
    Food(
      id: '3',
      name: 'Spicy Rice',
      imageAssets: 'assets/images/native_rice2.jpeg',
      description:
          'Golden rice stir spicy , seasoned with local sea foods and spicy all the way',
      price: 1750,
    ),
    Food(
      id: '4',
      name: 'Ofada Rice',
      imageAssets: 'assets/images/ofada_rice.jpeg',
      description:
          'Locally grown Nigerian rice with a distinct earthly flavor, served with rich, spicy ayamase (ofada) sauce and assorted meat. A true delicacy.',
      price: 3000,
    ),
    Food(
      id: '5',
      name: 'Rice and Beans',
      imageAssets: 'assets/images/rice_and_beans.jpeg',
      description:
          'A wholesome mix of rice and brown beans, simmered to perfection and served with spicy ',
      price: 2500,
    ),
    Food(
      id: '6',
      name: 'Rice Combo',
      imageAssets: 'assets/images/rice_and_beans2.jpeg',
      description:
          'Steamed white rice paired with rich, spicy tomato stew made with peppers, onions, and aromatic spicies. Often served with chicken, beef, or fish',
      price: 2500,
    ),
    Food(
      id: '7',
      name: 'Rice and Stew',
      imageAssets: 'assets/images/rice_and_stew.webp',
      description:
          'Steamed white rice paired with rich, spicy tomato stew made with peppers, onions, and aromatic spicies. Often served with chicken, beef, or fish  ',
      price: 1200,
    ),
  ];

  void addToCart(Food foodItem, int quantity) {
    for (int i = 0; i < quantity; i++) {
      _cart.add(foodItem);
    }
    notifyListeners();
  }

  void removeFromCart(Food foods) {
    _cart.remove(foods);
    notifyListeners();
  }
}
