import 'package:ecommerce_bloc/core/utils/models/rating.dart';
import 'package:hive/hive.dart';
part 'cart_entity.g.dart';

@HiveType(typeId: 5)
class CartEntity extends HiveObject {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final String imageUrl;
  @HiveField(4)
  final Rating rating;
  @HiveField(5)
  int quantity;
  @HiveField(6)
  final int discountPrice;

  CartEntity({
    this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
    required this.rating,
    this.discountPrice = 250,
  });

  CartEntity copyWith({
    int? id,
    String? title,
    double? price,
    String? imageUrl,
    int? quantity,
    Rating? rating,
    int? discountPrice,
  }) {
    return CartEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      quantity: quantity ?? this.quantity,
      rating: rating ?? this.rating,
      discountPrice: discountPrice ?? this.discountPrice,
    );
  }

  // double getCartTotal(List<CartEntity> cartItems) {
  //   double total = 0.0;
  //   for (var item in cartItems) {
  //     total = item.price * item.quantity;
  //   }
  //   return total;
  // }
}
