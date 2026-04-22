import 'package:flutter/material.dart';
import 'package:day40/model/product_model.dart';
import 'package:day40/view/detail_view.dart';


class ProductController {
  // 1. Our "Database" of products (The Model objects)
  final List<Product> products = [
    Product(name: "Espresso", description: "Strong and bold shot.", price: 3.50),
    Product(name: "Latte", description: "Smooth milk and coffee.", price: 4.50),
    Product(name: "Mocha", description: "Chocolate and espresso blend.", price: 5.00),
  ];

  // 2. Navigation Logic: Handles moving from List to Detail
  void navigateToDetail(BuildContext context, Product product) {
    // We pass the context and the specific Model object to the next route
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailView(product: product),
      ),
    );
  }
}