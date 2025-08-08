import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:hive/hive.dart';

class CartDatasource {
  final _myBox = Hive.box("cart_database");

  // create cart
  Future<void> addCartItem(CartModel cart) async {
    await _myBox.put(cart.id, cart);
  }

  // read cart
  Future<List<CartEntity>> readCart() async {
    return _myBox.values
        .cast<CartModel>()
        .map((model) => model.toEntity())
        .toList();
  }

  // update cart
  Future<void> updateCartItem(CartModel cart) async {
    await _myBox.put(cart.id, cart);
  }

  // delete cart
  Future<void> deleteCartItem(int key) async {
    await _myBox.delete(key);
  }

  // clear cart
  Future<void> clearCart() async {
    await _myBox.clear();
  }
}
