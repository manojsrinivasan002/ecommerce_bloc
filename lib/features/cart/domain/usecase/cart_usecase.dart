import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/features/cart/domain/repo/repo_ab.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';

class CartUsecase {
  final AddCartItemUsecase addCartItem;
  final ReadCartUsecase readCart;
  final UpdateCartItemUsecase updateCartItem;
  final DeleteCartItemUsecase deleteCartItem;
  final ClearCartUsecase clearCart;

  CartUsecase({
    required this.addCartItem,
    required this.readCart,
    required this.updateCartItem,
    required this.deleteCartItem,
    required this.clearCart,
  });
}

class AddCartItemUsecase {
  final RepoAb repoAb;

  AddCartItemUsecase(this.repoAb);

  Future<void> call(Product product) {
    return repoAb.addCartItem(product);
  }
}

class ReadCartUsecase {
  final RepoAb repoAb;

  ReadCartUsecase(this.repoAb);

  Future<List<CartEntity>> call() {
    return repoAb.readCart();
  }
}

class ClearCartUsecase {
  final RepoAb repoAb;

  ClearCartUsecase(this.repoAb);

  Future<void> call() {
    return repoAb.clearCart();
  }
}

class UpdateCartItemUsecase {
  final RepoAb repoAb;

  UpdateCartItemUsecase(this.repoAb);

  Future<void> call(CartEntity cart) {
    return repoAb.updateCartItem(cart);
  }
}

class DeleteCartItemUsecase {
  final RepoAb repoAb;

  DeleteCartItemUsecase(this.repoAb);

  Future<void> call(CartEntity cart) {
    return repoAb.deleteCartItem(cart);
  }
}
