import 'package:dartz/dartz_streaming.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_bloc/features/cart/domain/usecase/cart_usecase.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_state.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CartCubit extends Cubit<CartState> {
  final CartUsecase cartUsecase;
  List<CartEntity> cartItems = [];
  CartCubit(this.cartUsecase) : super(CartInitState()) {
    loadCart();
  }

  Future<void> loadCart() async {
    emit(CartLoadingState());
    try {
      final items = await cartUsecase.readCart();
      emit(CartLoadedState(items));
    } catch (e) {
      emit(CartErrorState('Failed to load cart: $e'));
    }
  }

  Future<void> updateItemFromCart(CartEntity cart) async {
    emit(CartLoadingState());
    try {
      await cartUsecase.updateCartItem(cart);
      await loadCart();
    } catch (e) {
      emit(CartErrorState('Failed to update item: $e'));
    }
  }

  Future<void> deleteItemFromCart(CartEntity cart) async {
    emit(CartLoadingState());
    try {
      await cartUsecase.deleteCartItem(cart);
      await loadCart();
    } catch (e) {
      emit(CartErrorState('Failed to delete item: $e'));
    }
  }

  Future<void> clearCart() async {
    emit(CartLoadingState());
    try {
      await cartUsecase.clearCart();
      await loadCart();
    } catch (e) {
      emit(CartErrorState('Failed to delete item: $e'));
    }
  }

  Future<void> increaseQuantity(CartEntity cart) async {
    try {
      if (cart.quantity >= 10) {
        Fluttertoast.showToast(msg: "You can't add more than 10 quantity");
        return;
      }
      final updatedQuantity = cart.copyWith(quantity: cart.quantity + 1);
      await cartUsecase.updateCartItem(updatedQuantity);
      await loadCart();
    } catch (e) {
      emit(CartErrorState('Failed to update quantity: $e'));
    }
  }

  Future<void> decreaseQuantity(CartEntity cart) async {
    try {
      if (cart.quantity > 1) {
        final updatedQuantity = cart.copyWith(quantity: cart.quantity - 1);
        await cartUsecase.updateCartItem(updatedQuantity);
        await loadCart();
      } else {
        await cartUsecase.deleteCartItem(cart);
        await loadCart();
      }
    } catch (e) {
      emit(CartErrorState('Failed to update the quantity: $e'));
    }
  }

  bool isItemInCart(int? productId) {
    if (state is CartLoadedState) {
      return (state as CartLoadedState).cartItems.any(
        (item) => item.id == productId,
      );
    }
    return false;
  }

  Future<void> toggleItemInCart(Product product) async {
    try {
      if (isItemInCart(product.id)) {
        if (state is CartLoadedState) {
          final cartItems = (state as CartLoadedState).cartItems;
          final cartItem = cartItems.firstWhere(
            (item) => item.id == product.id,
          );
          await cartUsecase.deleteCartItem(cartItem);
          await loadCart();
        }
      } else {
        await cartUsecase.addCartItem(product);
        await loadCart();
      }
    } catch (e) {
      emit(CartErrorState('Failed to toggle item: $e'));
    }
  }

  double getCartTotal() {
    double total = 0.0;
    if (state is CartLoadedState) {
      for (var item in (state as CartLoadedState).cartItems) {
        total += item.price * item.quantity;
      }
    }
    return total;
  }
}
