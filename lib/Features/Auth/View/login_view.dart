// ignore_for_file: avoid_print, deprecated_member_use, use_build_context_synchronously

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:e_commerce/Features/Auth/AuthCubit/login_cubit.dart';
import 'package:e_commerce/Features/Auth/AuthCubit/login_state.dart';
import 'package:e_commerce/Features/Auth/data/storage_helper.dart';
import 'package:e_commerce/Features/Home/View/home_view.dart';
import 'package:e_commerce/shared/custom_button.dart';
import 'package:e_commerce/shared/custom_text.dart';
import 'package:e_commerce/Features/Auth/widgets/custom_text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController userNameController;
  late final TextEditingController passController;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    passController = TextEditingController();

    _checkLoggedIn();
  }

  Future<void> _checkLoggedIn() async {
    final isLoggedIn = await SecureStorageHelper.isLoggedIn();

    if (isLoggedIn && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeView()),
      );
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    passController.dispose();
    super.dispose();
  }

  void _onLoginPressed(LoginCubit cubit) {
    if (!_formKey.currentState!.validate()) return;

    cubit.login(userNameController.text.trim(), passController.text.trim());
  }

  Future<void> _blocListener(BuildContext context, LoginState state) async {
    const delay = Duration(milliseconds: 1500);

    if (state is LoginSuccess) {
      AnimatedSnackBar.material(
        '${'logSuc'.tr()} ${state.user.email}',
        type: AnimatedSnackBarType.success,
        duration: delay,
      ).show(context);

      await Future.delayed(delay);

      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeView()),
        );
      }
    }

    if (state is LoginFailure) {
      AnimatedSnackBar.material(
        'Error: ${state.message}',
        type: AnimatedSnackBarType.error,
        duration: const Duration(seconds: 3),
      ).show(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    final textColor = Theme.of(context).colorScheme.onBackground;

    return BlocListener<LoginCubit, LoginState>(
      listener: _blocListener,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'logTxt1'.tr(),
                        textColor: textColor,
                        size: 30,
                        weight: FontWeight.w700,
                      ),
                       CustomText(
                        text: 'logTxt2'.tr(),
                        textColor: Colors.grey,
                        size: 15,
                      ),

                      const Gap(50),

                      CustomText(
                        text: 'userName'.tr(),
                        textColor: textColor,
                        size: 15,
                      ),
                      const Gap(5),
                      CustomTextField(
                        hint: 'hint1'.tr(),
                        isPassword: false,
                        controller: userNameController,
                        validationType: ValidationType.email,
                      ),

                      const Gap(30),

                      CustomText(
                        text: 'pass'.tr(),
                        textColor: textColor,
                        size: 15,
                      ),
                      const Gap(5),
                      CustomTextField(
                        hint: 'hint2'.tr(),
                        isPassword: true,
                        controller: passController,
                        validationType: ValidationType.password,
                      ),

                      const Gap(60),

                      BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, state) {
                          final isLoading = state is LoginLoading;
                          return CustomButton(
                            text: isLoading ? 'loading'.tr() : 'logButton'.tr(),
                            ontap: isLoading
                                ? null
                                : () => _onLoginPressed(cubit),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
