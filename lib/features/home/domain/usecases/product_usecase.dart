import 'package:ecommerce_bloc/core/network/models/api_response.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/network/models/either.dart';
import 'package:ecommerce_bloc/features/home/domain/repo%20ab/product_repo_ab.dart';

class ProductUseCase {
  final ProductRepoAb repoAb;

  ProductUseCase(this.repoAb);

  Future<Either<AppException, ApiResponse>> call(String endPoint) {
    return repoAb.getProducts(endPoint);
  }
}
