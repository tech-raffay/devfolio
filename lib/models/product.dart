import 'package:flutter/material.dart';

/// A model class represents one product in the catalog.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.shortDescription,
    required this.description,
    required this.imagePath,
    required this.accentColor,
    required this.rating,
    required this.specifications,
  });

  /// Converts one dynamic Map into a strongly typed Product object.
  factory Product.fromMap(Map<String, Object> map) {
    return Product(
      id: map['id']! as String,
      name: map['name']! as String,
      category: map['category']! as String,
      price: map['price']! as double,
      shortDescription: map['shortDescription']! as String,
      description: map['description']! as String,
      imagePath: map['imagePath']! as String,
      accentColor: Color(map['color']! as int),
      rating: map['rating']! as double,
      specifications: Map<String, String>.from(map['specifications']! as Map),
    );
  }

  final String id;
  final String name;
  final String category;
  final double price;
  final String shortDescription;
  final String description;
  final String imagePath;
  final Color accentColor;
  final double rating;
  final Map<String, String> specifications;

  String get formattedPrice => 'Rs. ${price.toStringAsFixed(0)}';
}
