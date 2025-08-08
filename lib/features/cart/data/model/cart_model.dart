import 'package:ecommerce_bloc/core/utils/models/rating.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:hive/hive.dart';
part 'cart_model.g.dart';

@HiveType(typeId: 3)
class CartModel extends HiveObject {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final String imageUrl;
  @HiveField(4)
  final int quantity;
  @HiveField(5)
  final Rating rating;
  @HiveField(6)
  final int discountPrice;

  CartModel({
    this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
    required this.rating,
    this.discountPrice = 250,
  });

  factory CartModel.fromProduct(Product product) {
    return CartModel(
      id: product.id,
      title: product.title,
      price: product.price,
      imageUrl: product.imageUrl,
      rating: product.rating,
    );
  }

  factory CartModel.fromEntity(CartEntity entity) {
    return CartModel(
      id: entity.id,
      title: entity.title,
      price: entity.price,
      imageUrl: entity.imageUrl,
      rating: entity.rating,
      quantity: entity.quantity,
      discountPrice: entity.discountPrice,
    );
  }

  CartEntity toEntity() {
    return CartEntity(
      id: id,
      title: title,
      price: price,
      imageUrl: imageUrl,
      rating: rating,
      quantity: quantity,
      discountPrice: discountPrice,
    );
  }
}
