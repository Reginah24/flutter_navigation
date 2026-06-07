import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[600],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () =>
              Navigator.pop(context), // Moves back to home list page
        ),
      ),
      body: Column(
        children: [
          // Large dynamic colored header banner block
          Container(
            width: double.infinity,
            height: 250,
            color: product.color,
            alignment: Alignment.center,
            child: Text(
              product.name.toLowerCase(),
              style: const TextStyle(color: Colors.white, fontSize: 54),
            ),
          ),
          const SizedBox(height: 30),
          // Product details area
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  product.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 15),
                Text(
                  'Price: ${product.price}',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 20),
                // 3-star rating section
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: List.generate(3, (starIndex) {
                    return Icon(
                      starIndex < product.rating
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.red,
                      size: 20,
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
