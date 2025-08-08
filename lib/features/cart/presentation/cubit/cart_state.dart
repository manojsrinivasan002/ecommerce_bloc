import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:equatable/equatable.dart';

class CartState extends Equatable {
  const CartState();
  @override
  List<Object?> get props => [];
}

class CartInitState extends CartState {}

class CartLoadingState extends CartState {}

class CartLoadedState extends CartState {
  final List<CartEntity> cartItems;
  const CartLoadedState(this.cartItems);
  @override
  List<Object?> get props => [cartItems];
}

class CartErrorState extends CartState {
  final String errorMessage;
  const CartErrorState(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
