import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';

abstract class RepoAb {
  Future<void> addCartItem(Product product);

  Future<List<CartEntity>> readCart();

  Future<void> updateCartItem(CartEntity cart);

  Future<void> deleteCartItem(CartEntity cart);

  Future<void> clearCart();
}
