// ignore_for_file: use_rethrow_when_possible

import 'package:e_commerce/Core/network/api_error.dart';
import 'package:e_commerce/Core/network/api_service.dart';
import 'package:e_commerce/Features/Auth/data/storage_helper.dart';
import 'package:e_commerce/Features/Auth/data/user_model.dart';

class AuthRepo {
  final ApiService apiService = ApiService();

  Future<UserModel> login(String username, String password) async {
    try {
      final response = await apiService.post('/auth/login', {
        'username': username,
        'password': password,
      });

      final user = UserModel.fromJson(response);

      // ✅ حفظ البيانات بشكل آمن
      if (user.accessToken.isNotEmpty) {
        await SecureStorageHelper.saveAuthData(
          accessToken: user.accessToken,
          refreshToken: user.refreshToken,
          userId: user.id,
        );
      }

      return user;
    } on ApiError catch (e) {
      throw e;
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
