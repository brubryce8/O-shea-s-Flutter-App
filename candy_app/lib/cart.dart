
import 'package:flutter/material.dart';
import 'product.dart';

class Cart {
  static final Cart _instance = Cart._internal();
  factory Cart() => _instance;

  Cart._internal();

  List<Product> _cartItems = [];

  List<Product> get cartItems => _cartItems;

  void addProduct(Product product) {
    _cartItems.add(product);
  }

  void removeProduct(Product product) {
    _cartItems.remove(product);
  }

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + item.price);
  }
}
