import 'package:e_commerce/Core/constants/theme_data.dart';
import 'package:e_commerce/Features/Auth/AuthCubit/login_cubit.dart';
import 'package:e_commerce/Features/Auth/data/auth_repo.dart';
import 'package:e_commerce/Features/Cart/CartCubit/cart_cubit.dart';
import 'package:e_commerce/Features/Cart/data/cart_repo.dart';
import 'package:e_commerce/Features/Home/HomeCubit/CategoryCubit/category_cubit.dart';
import 'package:e_commerce/Features/Home/HomeCubit/ProductCubit/product_cubit.dart';
import 'package:e_commerce/Features/Home/data/product_repo.dart';
import 'package:e_commerce/Features/Start/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:easy_localization/easy_localization.dart';

void main() async {
  // 2. Ensure bindings are initialized and then initialize EasyLocalization
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    // 3. Wrap the whole application with EasyLocalization
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductsCubit>(
          create: (context) => ProductsCubit(ProductRepo())..getAllProducts(),
        ),
        BlocProvider<CategoriesCubit>(
          create: (context) => CategoriesCubit(ProductRepo())..getCategories(),
        ),
        BlocProvider(create: (context) => LoginCubit(AuthRepo())),
        BlocProvider(create: (context) => CartCubit(CartRepo())..getCarts()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          title: 'appTitle'.tr(),
          theme: AppThemeData.lightTheme,
          darkTheme: AppThemeData.darkTheme,
          themeMode: ThemeMode.system,
          debugShowCheckedModeBanner: false,
          home: const SplashView(),
        ),
      ),
    );
  }
}