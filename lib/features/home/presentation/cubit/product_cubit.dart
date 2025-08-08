import 'package:bloc/bloc.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/utils/enums/category.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/home/domain/usecases/product_usecase.dart';
import 'package:ecommerce_bloc/features/home/presentation/cubit/product_state.dart';
import 'package:ecommerce_bloc/features/home/presentation/widgets/product_tile.dart';
import 'package:flutter/cupertino.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductUseCase productUseCase;
  ProductCubit(this.productUseCase) : super(const ProductInitialState());

  Future<void> fetchProducts(String endPoint) async {
    emit(ProductLoadingState());
    try {
      final result = await productUseCase.call(endPoint);
      result.fold(
        (exception) => emit(ProductErrorState(appException: exception)),
        (apiResponse) {
          final List<Product> products = _parseProductsFromApiResponse(
            apiResponse,
          );
          if (products.isEmpty) {
            emit(ProductLoadedState(products: []));
          } else {
            emit(ProductLoadedState(products: products));
          }
        },
      );
    } catch (e) {
      emit(
        ProductErrorState(
          appException: AppException(message: e.toString(), statusCode: 0),
        ),
      );
    }
  }

  List<Product> _parseProductsFromApiResponse(apiResponse) {
    try {
      final List<dynamic> data = apiResponse.data as List<dynamic>;
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      debugPrint("Error parsing products: $e");
      return [];
    }
  }

  Map<Category, List<Product>> groupProductsByCategory(List<Product> products) {
    final Map<Category, List<Product>> groupedProducts = {};
    for (final product in products) {
      if (groupedProducts.containsKey(product.category)) {
        groupedProducts[product.category]!.add(product);
      } else {
        groupedProducts[product.category] = [product];
      }
    }
    return groupedProducts;
  }

  // List<Product> fetchFilteredProducts(
  //   List<Product> products,
  //   Category category,
  // ) {
  //   if (category == Category.all) {
  //     return products;
  //   }
  //   return products.where((product) => product.category == category).toList();
  // }
}
