import 'package:flutter/material.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final double oldPrice;
  final String category;
  final Color color;
  final double rating;
  final int reviews;
  final bool isFavourite;
  final String description;
  final List<String> sizes;
  final List<Color> colors;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.category,
    required this.color,
    required this.rating,
    required this.reviews,
    this.isFavourite = false,
    required this.description,
    required this.sizes,
    required this.colors,
  });
}

class MockData {
  static List<ProductModel> products = [
    ProductModel(
      id: '1',
      name: 'Baby Suit',
      price: 24.99,
      oldPrice: 35.00,
      category: 'Baby Girl',
      color: const Color(0xFF7FB3D3),
      rating: 4.5,
      reviews: 128,
      isFavourite: true,
      description:
          'Adorable baby suit made from 100% organic cotton. Perfect for everyday wear, featuring soft fabric and easy snap buttons for quick changes.',
      sizes: ['NB', '3M', '6M', '9M', '12M'],
      colors: [
        const Color(0xFF7FB3D3),
        const Color(0xFFFF9AA2),
        const Color(0xFFB5EAD7),
      ],
    ),
    ProductModel(
      id: '2',
      name: 'Baby Romper',
      price: 19.99,
      oldPrice: 28.00,
      category: 'Baby Girl',
      color: const Color(0xFFFF9AA2),
      rating: 4.8,
      reviews: 95,
      isFavourite: false,
      description:
          'Cute and comfortable romper for your little one. Machine washable and made from breathable fabric. Perfect for spring and summer.',
      sizes: ['NB', '3M', '6M', '9M'],
      colors: [
        const Color(0xFFFF9AA2),
        const Color(0xFFFFDAC1),
        const Color(0xFFE2F0CB),
      ],
    ),
    ProductModel(
      id: '3',
      name: 'Baby Dungaree',
      price: 29.99,
      oldPrice: 42.00,
      category: 'Baby Boy',
      color: const Color(0xFF6FB86F),
      rating: 4.6,
      reviews: 74,
      isFavourite: true,
      description:
          'Stylish baby dungaree perfect for your little adventurer. Features adjustable straps and multiple pockets. Made from durable denim material.',
      sizes: ['3M', '6M', '9M', '12M', '18M'],
      colors: [
        const Color(0xFF6FB86F),
        const Color(0xFF7FB3D3),
        const Color(0xFF2D2D2D),
      ],
    ),
    ProductModel(
      id: '4',
      name: 'Baby Onesie',
      price: 14.99,
      oldPrice: 20.00,
      category: 'Baby Boy',
      color: const Color(0xFFB5EAD7),
      rating: 4.3,
      reviews: 211,
      isFavourite: false,
      description:
          'Classic baby onesie that every parent needs. Soft, stretchy fabric keeps your baby comfortable all day long. Easy snap closure at the bottom.',
      sizes: ['NB', '3M', '6M'],
      colors: [
        const Color(0xFFB5EAD7),
        const Color(0xFFFFF8C5),
        const Color(0xFFFFDAC1),
      ],
    ),
    ProductModel(
      id: '5',
      name: 'Baby Dress',
      price: 34.99,
      oldPrice: 48.00,
      category: 'Baby Girl',
      color: const Color(0xFFFFDAC1),
      rating: 4.9,
      reviews: 56,
      isFavourite: true,
      description:
          'Elegant baby dress for special occasions. Features delicate lace trim and a bow detail. Comes with matching bloomers.',
      sizes: ['3M', '6M', '9M', '12M'],
      colors: [
        const Color(0xFFFFDAC1),
        const Color(0xFFFF9AA2),
        const Color(0xFFF8C8D4),
      ],
    ),
    ProductModel(
      id: '6',
      name: 'Baby Hoodie',
      price: 27.99,
      oldPrice: 38.00,
      category: 'Baby Boy',
      color: const Color(0xFF9B8EC4),
      rating: 4.4,
      reviews: 88,
      isFavourite: false,
      description:
          'Cozy baby hoodie for cooler days. Super soft fleece lining keeps your baby warm and comfortable. Easy pull-over style with kangaroo pocket.',
      sizes: ['6M', '9M', '12M', '18M'],
      colors: [
        const Color(0xFF9B8EC4),
        const Color(0xFF7FB3D3),
        const Color(0xFF666666),
      ],
    ),
  ];

  static List<CategoryModel> categories = [
    CategoryModel(id: '1', name: 'Baby Girl', color: const Color(0xFFF8C8D4), icon: '👧'),
    CategoryModel(id: '2', name: 'Baby Boy', color: const Color(0xFFC8E0F8), icon: '👦'),
    CategoryModel(id: '3', name: 'Baby Suit', color: const Color(0xFFE2F0CB), icon: '👔'),
    CategoryModel(id: '4', name: 'Rompers', color: const Color(0xFFFFE4B5), icon: '👶'),
    CategoryModel(id: '5', name: 'Dresses', color: const Color(0xFFFFD1DC), icon: '👗'),
    CategoryModel(id: '6', name: 'Accessories', color: const Color(0xFFE8D5F5), icon: '🎀'),
  ];

  static List<CartItemModel> cartItems = [
    CartItemModel(product: products[0], quantity: 1, selectedSize: '6M'),
    CartItemModel(product: products[2], quantity: 2, selectedSize: '3M'),
  ];
}

class CategoryModel {
  final String id;
  final String name;
  final Color color;
  final String icon;

  CategoryModel({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
  });
}

class CartItemModel {
  final ProductModel product;
  int quantity;
  final String selectedSize;

  CartItemModel({
    required this.product,
    required this.quantity,
    required this.selectedSize,
  });
}
