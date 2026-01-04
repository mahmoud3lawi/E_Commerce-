// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum ValidationType { email, password, none }

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.isPassword,
    required this.controller,
    this.validationType = ValidationType.none,
  });

  final String hint;
  final bool isPassword;
  final TextEditingController controller;
  final ValidationType validationType;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  bool _isValid = false;
  bool _isValidated = false;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  String? _validateInput(String? value) {
    String? errorMessage;

    if (value == null || value.isEmpty) {
      errorMessage = "faildEmpty".tr();
    } else {
      switch (widget.validationType) {
        case ValidationType.email:
          final emailRegExp = RegExp(r'^[\w-\.]');
          if (!emailRegExp.hasMatch(value)) {
            errorMessage = 'userError'.tr();
          }
          break;

        case ValidationType.password:
          if (value.length < 8) {
            errorMessage = 'passError'.tr();
          }
          break;

        case ValidationType.none:
          break;
      }
    }

    return errorMessage;
  }

  void _onInputChanged(String value) {
    final errorMessage = _validateInput(value);

    setState(() {
      _isValid = errorMessage == null;
      _isValidated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final surfaceColor = theme.colorScheme.surface;
    final primaryTextColor = theme.colorScheme.onSurface;
    final errorColor = theme.colorScheme.error;

    Color dynamicBorderColor = (_isValidated && _isValid)
        ? primaryColor   
        : primaryTextColor.withOpacity(0.4);   

    const double borderWidth = 3.0;
    const double errorBorderWidth = 2.0;

    return TextFormField(
      cursorColor: primaryColor,
      controller: widget.controller,
      obscureText: _obscureText,
      autovalidateMode: AutovalidateMode.onUserInteraction,

      validator: _validateInput,

      onChanged: _onInputChanged,

      style: TextStyle(color: primaryTextColor),

      decoration: InputDecoration(
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                child: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: primaryTextColor.withOpacity(0.6),
                ),
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: dynamicBorderColor, width: borderWidth),
          borderRadius: BorderRadius.circular(16.sp),
        ),

        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryColor, width: borderWidth),
          borderRadius: BorderRadius.circular(16.sp),
        ),

        hintText: widget.hint,
        fillColor: surfaceColor,
        filled: true,
        hintStyle: TextStyle(color: theme.hintColor),

        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: errorColor, width: errorBorderWidth),
          borderRadius: BorderRadius.circular(16.sp),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: errorColor, width: errorBorderWidth),
          borderRadius: BorderRadius.circular(16.sp),
        ),
      ),
    );
  }
}
