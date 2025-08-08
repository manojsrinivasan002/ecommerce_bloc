class ApiResponse {
  final int statusCode;
  final String? message;
  final dynamic data;

  const ApiResponse({
    required this.statusCode,
    this.message,
    required this.data,
  });

  bool get isSuccess => statusCode >= 200 && statusCode < 300;
}
