import 'package:ecommerce_bloc/core/utils/enums/category.dart';
import 'package:ecommerce_bloc/core/utils/models/rating.dart';
import 'package:flutter/Material.dart';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
part 'product.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final String desc;
  @HiveField(4)
  final String imageUrl;
  @HiveField(5)
  final Rating rating;
  @HiveField(6)
  final Category category;

  Product({
    this.id,
    required this.title,
    required this.price,
    required this.desc,
    required this.imageUrl,
    required this.rating,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'] ?? '',
      price: (json['price']).toDouble(),
      desc: json['description'] ?? '',
      imageUrl: json['image'] ?? '',
      rating: Rating.fromJson(json['rating']),
      category: _parseCategory(json['category'] ?? ""),
    );
  }

  static Category _parseCategory(String? category) {
    switch (category) {
      case "men's clothing":
        return Category.men;
      case "women's clothing":
        return Category.women;
      case "jewelery":
        return Category.jewelery;
      case "electronics":
        return Category.electronics;
      default:
        return Category
            .electronics; // Changed from Category.all to Category.electronics
    }
  }

  static String getCategoryLabel(Category category) {
    switch (category) {
      case Category.men:
        return "His Style";
      case Category.women:
        return "Her Vibe";
      case Category.jewelery:
        return "Bling Zone";
      case Category.electronics:
        return "Gadgets";
    }
  }

  // static Icon getCategoryIcon(Category category) {
  //   switch (category) {
  //     case Category.all:
  //       return Icon(Icons.all_inclusive_outlined);
  //     case Category.men:
  //       return Icon(Icons.male);
  //     case Category.women:
  //       return Icon(Icons.female_outlined);
  //     case Category.jewelery:
  //       return Icon(Icons.diamond_outlined);
  //     case Category.electronics:
  //       return Icon(Icons.device_hub_outlined);
  //   }
  // }
}
