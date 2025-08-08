import 'package:ecommerce_bloc/core/network/models/api_response.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/network/models/either.dart';

abstract class ProductRepoAb {
  Future<Either<AppException, ApiResponse>> getProducts(String endPoint);
}
