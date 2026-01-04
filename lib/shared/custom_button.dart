import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? ontap;

  const CustomButton({super.key, required this.text, this.ontap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonColor = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onPrimary;

    return Container(
      decoration: BoxDecoration(
        color: buttonColor,      
        borderRadius: BorderRadius.circular(16.sp),
      ),
      width: double.infinity,
      height: 55.h,
      child: MaterialButton(
        onPressed: ontap,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15.sp,
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}