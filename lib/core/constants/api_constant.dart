class ApiConstants {
  // base url
  static const String baseUrl = 'https://fakestoreapi.com';

  // end-points
  static const String products = '/products';

  // dynamic end-points
  static String productById(int id) {
    return '/products/$id';
  }

  static String productsByCategory(String category) {
    return '/products/category/$category';
  }

  // timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
