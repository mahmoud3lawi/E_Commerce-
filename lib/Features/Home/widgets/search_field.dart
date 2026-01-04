// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onChanged;
  final void Function(String) onSearch; 
  final bool isClearVisible;
  final VoidCallback onClear;

  const SearchField({
    super.key,
    required this.controller,
    required this.onSearch,
    required this.onChanged,
    required this.isClearVisible,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final surfaceColor = theme.colorScheme.surface;

    return Material(
      elevation: 4, 
      borderRadius: BorderRadius.circular(16),
      shadowColor: theme.shadowColor.withOpacity(0.5), 
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSearch,
        style: TextStyle(color: theme.colorScheme.onSurface), 
        decoration: InputDecoration(
          hintText: 'search'.tr(),
          hintStyle: TextStyle(fontSize: 15, color: theme.hintColor), 
          
          prefixIcon: Icon(
            Icons.search, 
            color: theme.hintColor, 
          ),
          
          suffixIcon: isClearVisible
              ? IconButton(
                  icon: Icon(Icons.clear, color: theme.hintColor), 
                  onPressed: onClear,
                )
              : null,
          
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.sp),
            borderSide: BorderSide(color: theme.hintColor.withOpacity(0.2)), 
          ),
          
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.sp),
            borderSide: BorderSide(color: primaryColor, width: 2.0), 
          ),
          
          fillColor: surfaceColor, 
          filled: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15), 
        ),
      ),
    );
  }
}