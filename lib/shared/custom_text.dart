// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color? textColor;
  final double size;
  final FontWeight? weight;
  final int? maxLines;
  final TextOverflow? overflow;

  const CustomText({
    super.key,
    required this.text,
    this.textColor,
    required this.size,
    this.weight,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resolvedColor = textColor ?? theme.colorScheme.onBackground;

    return Text(
      text,
      style: TextStyle(
        fontSize: size.sp,
        color: resolvedColor,
        fontWeight: weight,
      ),
    );
  }
}
