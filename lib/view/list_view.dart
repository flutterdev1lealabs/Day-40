import 'package:flutter/material.dart';
import 'package:day40/controller/product_controller.dart';

class ProductListView extends StatelessWidget {
  final ProductController _controller = ProductController();

  ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Updated AppBar with a coffee-themed color
      appBar: AppBar(
        title: const Text("Brew & Beans Menu", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      // Adding a light background color to the whole body
      backgroundColor: Colors.grey[100],
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0), // Space around the list
        itemCount: _controller.products.length,
        itemBuilder: (context, index) {
          final item = _controller.products[index];
          
          return Card(
            // Adding elevation and rounded corners for a modern look
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              // Leading icon representing a coffee cup
              leading: CircleAvatar(
                backgroundColor: Colors.brown[100],
                child: Icon(Icons.coffee, color: Colors.brown[800]),
              ),
              title: Text(
                item.name, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
              ),
              subtitle: Text(
                "\$${item.price.toStringAsFixed(2)}",
                style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.w600)
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: 18, color: Colors.brown[300]),
              onTap: () => _controller.navigateToDetail(context, item),
            ),
          );
        },
      ),
    );
  }
}