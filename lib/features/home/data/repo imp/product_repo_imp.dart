import 'package:ecommerce_bloc/core/network/models/api_response.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/network/models/either.dart';
import 'package:ecommerce_bloc/features/home/data/datasource/product_ds.dart';
import 'package:ecommerce_bloc/features/home/domain/repo%20ab/product_repo_ab.dart';

class ProductRepoImp extends ProductRepoAb {
  final ProductDs productDs;

  ProductRepoImp(this.productDs);
  @override
  Future<Either<AppException, ApiResponse>> getProducts(String endPoint) {
    return productDs.getProducts(endPoint);
  }
}
