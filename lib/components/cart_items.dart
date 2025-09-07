import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String name;
  final String image;
  final double price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    this.image = 'assets/1.png',
    required this.price,
    this.quantity = 1,
  });
}

ValueNotifier<List<CartItem>> cartItemsNotifier = ValueNotifier([]);
