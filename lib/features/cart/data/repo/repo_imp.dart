import 'package:ecommerce_bloc/features/cart/data/datasource/cart_datasource.dart';
import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/features/cart/domain/repo/repo_ab.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';

class RepoImp extends RepoAb {
  final CartDatasource cartDatasource;

  RepoImp(this.cartDatasource);

  @override
  Future<void> addCartItem(Product product) {
    final addToCart = CartModel.fromProduct(product);
    return cartDatasource.addCartItem(addToCart);
  }

  @override
  Future<void> deleteCartItem(CartEntity cart) {
    final deleteFromCart = CartModel.fromEntity(cart);
    return cartDatasource.deleteCartItem(cart.id!);
  }

  @override
  Future<List<CartEntity>> readCart() {
    return cartDatasource.readCart();
  }

  @override
  Future<void> updateCartItem(CartEntity cart) {
    final updateCartItem = CartModel.fromEntity(cart);
    return cartDatasource.updateCartItem(updateCartItem);
  }

  @override
  Future<void> clearCart() {
    return cartDatasource.clearCart();
  }
}
