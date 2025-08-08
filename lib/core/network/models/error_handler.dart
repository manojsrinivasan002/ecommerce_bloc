import 'package:dio/dio.dart';

import 'app_exception.dart';

class ErrorHandler {
  static AppException handleError(dynamic error, String endpoint) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return AppException(
            message:
                'Connection timeout. Please check your internet connection.',
            statusCode: 0,
            details: 'Timeout at $endpoint',
          );

        case DioExceptionType.connectionError:
          return AppException(
            message: 'No internet connection. Please check your network.',
            statusCode: 0,
            details: 'Connection error at $endpoint',
          );

        case DioExceptionType.badResponse:
          return _handleBadResponse(error, endpoint);

        default:
          return AppException(
            message: 'An unexpected error occurred.',
            statusCode: 0,
            details: error.message,
          );
      }
    }
    return AppException(
      message: 'An unexpected error occurred.',
      statusCode: 0,
      details: error.toString(),
    );
  }

  static AppException _handleBadResponse(DioException error, String endpoint) {
    final statusCode = error.response?.statusCode ?? 0;
    String message = 'Something went wrong. Please try again.';

    switch (statusCode) {
      case 400:
        message = 'Bad request. Please check your input.';
        break;
      case 401:
        message = 'Unauthorized access.';
        break;
      case 403:
        message = 'Access forbidden.';
        break;
      case 404:
        message = 'Product not found.';
        break;
      case 429:
        message = 'Too many requests. Please try again later.';
        break;
      case >= 500:
        message = 'Server error. Please try again later.';
        break;
    }
    return AppException(
      message: message,
      statusCode: statusCode,
      details: error.response?.data?.toString(),
    );
  }
}
