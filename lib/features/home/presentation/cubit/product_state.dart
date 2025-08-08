import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:equatable/equatable.dart';

sealed class ProductState extends Equatable {
  const ProductState();
  @override
  List<Object?> get props => [];
}

final class ProductInitialState extends ProductState {
  const ProductInitialState();
}

final class ProductLoadingState extends ProductState {
  const ProductLoadingState();
}

final class ProductLoadedState extends ProductState {
  final List<Product> products;
  const ProductLoadedState({required this.products});
  @override
  List<Object?> get props => [products];
}

final class ProductErrorState extends ProductState {
  final AppException appException;
  const ProductErrorState({required this.appException});
  @override
  List<Object?> get props => [appException];

  String get errorMessage => appException.message;
  int get statusCode => appException.statusCode;
  String? get errorDetails => appException.details;
}
