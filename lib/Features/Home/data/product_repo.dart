// ignore_for_file: avoid_print

import 'package:e_commerce/Core/network/api_error.dart';
import 'package:e_commerce/Core/network/api_service.dart';
import 'package:e_commerce/Features/Home/data/category_model.dart';
import 'package:e_commerce/Features/Home/data/product_model.dart';

class ProductRepo {
  ApiService apiService = ApiService();

  Future<List<ProductModel>> getAllProduct() async {
    try {
      final responseData = await apiService.get('/products');
      return (responseData['products'] as List<dynamic>)
          .map(
            (product) => ProductModel.fromJson(product as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      print('Error getting all products: $e');
      throw ApiError(message: e.toString());
    }
  }

  Future<List<ProductModel>> search(String q) async {
    try {
      final responseData = await apiService.get(
        '/products/search',
        param: {"q": q},
      );
      return (responseData['products'] as List<dynamic>)
          .map(
            (product) => ProductModel.fromJson(product as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      print('Error searching products: $e');
      throw ApiError(message: e.toString());
    }
  }

  Future<List<CategoryModel>> getCategory() async {
    try {
      final response = await apiService.get('/products/categories');

      final List<dynamic> jsonList = response as List<dynamic>;

      final List<CategoryModel> categories = jsonList.map((json) {
        return CategoryModel.fromJson(json as Map<String, dynamic>);
      }).toList();

      return categories;
    } catch (e) {
      print('Error getting categories: $e');
      throw ApiError(message: e.toString());
    }
  }

  Future<List<ProductModel>> getProductByCategory(String categorySlug) async {
    try {
      final endpoint = '/products/category/$categorySlug';
      final responseData = await apiService.get(endpoint);

      return (responseData['products'] as List<dynamic>)
          .map(
            (product) => ProductModel.fromJson(product as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      print('Error getting products by category "$categorySlug": $e');
      throw ApiError(message: e.toString());
    }
  }
}
