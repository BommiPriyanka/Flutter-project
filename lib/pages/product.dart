import 'package:flutter/material.dart';
import 'product_details_page.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {'name': 'Chicken Rice', 'price': 70, 'image': 'images/chicken.jpeg'},
      {'name': 'Beef Burger', 'price': 55, 'image': 'images/burger.jpeg'},
      {'name': 'Grilled Sandwich', 'price': 40, 'image': 'images/dosa.jpeg'},
      {"name": "Veg Pizza", 'price': 30, "image": "images/pizza.jpeg"},
      {"name": "Pasta Alfredo", 'price': 50, "image": "images/dosa.jpeg"},
      {"name": "Fresh Salad", 'price': 20, "image": "images/salad.jpeg"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Products'), backgroundColor: Colors.deepPurple),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(product['image'], height: 60, width: 60, fit: BoxFit.cover),
              ),
              title: Text(product['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('\$${product['price']}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsPage(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
