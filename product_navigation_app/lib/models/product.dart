import 'package:flutter/material.dart';

class Product {
  final String name;
  final String description;
  final int price;
  final Color color;
  final int rating; // Number of filled stars out of 3

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.color,
    required this.rating,
  });
}

// Dummy data based on the image_74f4b1.jpg specification
final List<Product> dummyProducts = [
  Product(
    name: 'Pixel',
    description: 'Pixel is the most featureful phone ever',
    price: 800,
    color: Colors.blue[700]!,
    rating: 1,
  ),
  Product(
    name: 'Laptop',
    description: 'Laptop is most productive development tool',
    price: 2000,
    color: Colors.green[500]!,
    rating: 0,
  ),
  Product(
    name: 'Tablet',
    description: 'Tablet is the most useful device ever for meeting',
    price: 1500,
    color: Colors.yellow[700]!,
    rating: 3,
  ),
  Product(
    name: 'Pendrive',
    description:
        'iPhone is the stylist phone ever', // Kept verbatim from the prompt slide text
    price: 100,
    color: Colors.deepOrange[400]!,
    rating: 0,
  ),
  Product(
    name: 'Floppy Drive',
    description: 'Floppy Drive is a classic storage device',
    price: 20,
    color: Colors.teal[400]!,
    rating: 0,
  ),
];
