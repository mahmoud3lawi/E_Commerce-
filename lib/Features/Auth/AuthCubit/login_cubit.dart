// ignore_for_file: avoid_print

import 'package:bloc/bloc.dart';
import 'package:e_commerce/Core/network/api_error.dart';
import 'package:e_commerce/Features/Auth/AuthCubit/login_state.dart';
import 'package:e_commerce/Features/Auth/data/auth_repo.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo _authRepo;

  LoginCubit(this._authRepo) : super(LoginInitial());

  Future<void> login(String username, String password) async {
    // 1. إصدار حالة التحميل
    emit(LoginLoading());

    try {
      // 2. محاولة الاتصال بـ API
      final user = await _authRepo.login(username.trim(), password.trim());

      // 3. إصدار حالة النجاح مع بيانات المستخدم
      emit(LoginSuccess(user));
    } catch (e) {
      // 4. معالجة الأخطاء وإصدار حالة الخطأ
      String errorMessage = 'Failed to log in.';

      if (e is ApiError) {
        errorMessage = e.message;
      } else if (e.toString().contains('ApiError')) {
        // معالجة الأخطاء إذا تم إلقاؤها كـ Exception وليست كـ ApiError مباشرة
        errorMessage = e
            .toString()
            .replaceFirst(RegExp(r'ApiError\(message: '), '')
            .replaceAll(')', '');
      } else {
        // طباعة الخطأ العام للمطور
        print('General Error from Cubit: $e');
      }

      emit(LoginFailure(errorMessage));
    }
  }
}
