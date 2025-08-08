import 'package:ecommerce_bloc/core/network/models/api_response.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/network/models/either.dart';
import 'package:ecommerce_bloc/core/network/network_service.dart';

abstract class ProductDs {
  Future<Either<AppException, ApiResponse>> getProducts(String endPoint);
}

class ProductDsImpl extends ProductDs {
  final NetworkService _networkService;

  ProductDsImpl(this._networkService);

  @override
  Future<Either<AppException, ApiResponse>> getProducts(String endPoint) {
    return _networkService.get(endPoint);
  }
}
