// e_commerce/Core/network/api_exceptions.dart

// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:e_commerce/Core/network/api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    // محاولة استخراج رسالة الخطأ من بيانات الاستجابة
    if (statusCode != null && data is Map<String, dynamic>) {
      if (data.containsKey('message') && data['message'] != null) {
        // 🛑 التصحيح: تحويل الرسالة إلى String تحسباً لأي نوع بيانات غير متوقع
        final message = data['message'];
        final errorMessage = message is String ? message : message.toString();
        
        return ApiError(message: errorMessage, statusCode: statusCode);
      }
      if (data.containsKey('error') && data['error'] != null) {
        final errorMsg = data['error'];
        final errorMessage = errorMsg is String ? errorMsg : errorMsg.toString();
        return ApiError(message: errorMessage, statusCode: statusCode);
      }
    }

    print('Error Status Code: $statusCode');
    print('Error Data: $data');

    // معالجة أنواع أخطاء Dio
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiError(message: "Connection timeout. Please check your internet connection");
      case DioExceptionType.badResponse:
        return ApiError(message: "Server error or bad request. Status: $statusCode", statusCode: statusCode);
      case DioExceptionType.cancel:
        return ApiError(message: "Request cancelled by client.");
      default:
        return ApiError(message: "An unexpected network error occurred.");
    }
  }
}