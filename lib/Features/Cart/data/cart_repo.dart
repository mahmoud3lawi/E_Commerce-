// ignore_for_file: non_constant_identifier_names

import 'package:e_commerce/Core/network/api_error.dart';
import 'package:e_commerce/Core/network/api_service.dart';
import 'package:e_commerce/Features/Cart/data/cart_model.dart';
import 'package:e_commerce/Features/Cart/data/cart_summary_model.dart';
import 'package:flutter/material.dart';

class CartRepo {
  final ApiService apiService = ApiService();

  Future<Map<String, dynamic>> getCartDetails() async {
    try {
      final Response = await apiService.get('/carts');

      if (Response == null ||
          Response['carts'] == null ||
          (Response['carts'] as List).isEmpty) {
        throw ApiError(
          message: 'Invalid response format or no carts available.',
        );
      }

      final Map<String, dynamic> firstCart = Response['carts'][0];

      if (firstCart['products'] == null) {
        throw ApiError(message: 'Selected cart is empty.');
      }

      // 3. استخراج قائمة المنتجات داخل العربة المحددة
      final List<dynamic> productsJson = firstCart['products'];
      final List<CartModel> cartItems = productsJson
          .map((product) => CartModel.fromJson(product))
          .toList();

      // 4. استخراج بيانات ملخص العربة (CartSummaryModel) من بيانات العربة الأولى
      final CartSummaryModel summary = CartSummaryModel.fromJson(firstCart);

      return {'items': cartItems, 'summary': summary};
    } catch (e) {
      debugPrint('Error getting cart: $e');
      throw ApiError(message: e.toString());
    }
  }
}
