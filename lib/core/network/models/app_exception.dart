class AppException implements Exception {
  final String message;
  final int statusCode;
  final String? details;

  AppException({required this.message, required this.statusCode, this.details});

  @override
  String toString() => 'AppException: $message (Status: $statusCode)';
}
