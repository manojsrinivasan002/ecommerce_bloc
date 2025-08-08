import 'package:dio/dio.dart';
import 'package:ecommerce_bloc/core/constants/api_constant.dart';
import 'package:ecommerce_bloc/core/network/models/api_response.dart';
import 'package:ecommerce_bloc/core/network/models/app_exception.dart';
import 'package:ecommerce_bloc/core/network/models/error_handler.dart';
import 'package:flutter/foundation.dart';

import 'models/either.dart';

class NetworkService {
  late final Dio _dio;

  static final NetworkService _instance = NetworkService._internal();
  factory NetworkService() => _instance;

  NetworkService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: ApiConstants.defaultHeaders,
      ),
    );

    // logging in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: true,
        ),
      );
    }
  }

  // GET method
  Future<Either<AppException, ApiResponse>> get(
    String endPoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endPoint,
        queryParameters: queryParameters,
      );
      return Right(
        ApiResponse(
          statusCode: response.statusCode ?? 200,
          data: response.data,
          message: response.statusMessage,
        ),
      );
    } catch (e) {
      return Left(ErrorHandler.handleError(e, endPoint));
    }
  }
}
