// ignore_for_file: deprecated_member_use

import 'package:e_commerce/Features/Auth/View/login_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);

    // 💡 الألوان من الثيم
    final primaryTextColor = theme.textTheme.headlineLarge!.color;
    final buttonColor = theme.colorScheme.onBackground;
    final buttonTextColor = theme.colorScheme.onPrimary;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              right: 0,
              height: screenHeight * 0.85,
              child: Image.asset('assets/images/splash.png', fit: BoxFit.cover),
            ),

            Positioned(
              top: 40.h,
              left: 20.w,
              right: 20.w,
              child: Text(
                'splashText'.tr(),
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: primaryTextColor,
                  fontSize: 54,
                  height: 1.1,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 55.h,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginView(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.sp),
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'splashButton'.tr(),
                                style: TextStyle(
                                  fontSize: 18,
                                  color: buttonTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Gap(10),
                              Icon(
                                Icons.arrow_forward,
                                color: buttonTextColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const Gap(30),     
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
