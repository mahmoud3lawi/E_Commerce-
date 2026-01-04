// e_commerce/Core/network/api_error.dart

class ApiError implements Exception {
  final String message;
  final int? statusCode;

  ApiError({required this.message, this.statusCode});

  @override
  String toString() {
    return 'ApiError(message: $message, statusCode: $statusCode)';
  }
}