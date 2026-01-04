// ignore_for_file: deprecated_member_use

import 'package:e_commerce/shared/custom_text.dart';
import 'package:flutter/material.dart';

class CartSummary extends StatelessWidget {
  final String label;
  final String value;
  final FontWeight? labelWeight; // وزن الخط للـ Label (إضافة جديدة)
  final FontWeight? valueWeight; // وزن الخط للقيمة (إضافة جديدة)
  final double labelSize; // حجم الخط للـ Label
  final double valueSize; // حجم الخط للقيمة

  const CartSummary({
    super.key,
    required this.label,
    required this.value,
    this.labelWeight,
    this.valueWeight,
    this.labelSize = 16, // قيمة افتراضية
    this.valueSize = 16, // قيمة افتراضية
  });

  @override
  Widget build(BuildContext context) {
    // 💡 الوصول إلى الثيم
    final theme = Theme.of(context);
    final primaryTextColor = theme.colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // النص التعريفي (Label)
          CustomText(
            text: label,
            // 💡 لون خافت يتغير مع الثيم
            textColor: primaryTextColor.withOpacity(0.7), 
            size: labelSize,
            weight: labelWeight ?? FontWeight.w500,
          ),
          
          // القيمة (Value)
          CustomText(
            text: value,
            // 💡 لون النص الأساسي
            textColor: primaryTextColor, 
            size: valueSize,
            weight: valueWeight ?? FontWeight.w600,
          ),
        ],
      ),
    );
  }
}