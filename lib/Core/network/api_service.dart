// e_commerce/Core/network/api_service.dart

import 'package:dio/dio.dart';
import 'package:e_commerce/Core/network/api_exceptions.dart';
import 'package:e_commerce/Core/network/dio_client.dart';

class ApiService {
  final DioClient _dioClient = DioClient();


  /// GET
  Future<dynamic> get(String endPoint,{dynamic param}) async {
    try {
      final response = await _dioClient.dio.get(endPoint,queryParameters: param);
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// POST
  Future<dynamic> post(String endPoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.post(endPoint, data: body);
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// PUT || update
  Future<dynamic> put(String endPoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.put(endPoint, data: body);
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// DELETE
  Future<dynamic> delete(String endPoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.delete(endPoint, data: body);
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }
}