// ignore_for_file: deprecated_member_use

import 'package:e_commerce/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.price,
    required this.quantity,
    required this.total,
    this.onDelete,
    this.onItemUpdated,
  });

  final String thumbnail, title;
  final String price, quantity, total;
  final VoidCallback? onDelete;
  final VoidCallback? onItemUpdated;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.colorScheme.surface;

    final primaryTextColor = theme.colorScheme.onSurface;

    return Material(
      color: cardColor,
      elevation: theme.cardTheme.elevation ?? 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    thumbnail,
                    height: 90.h,
                    width: 90.w,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          color: theme.colorScheme.primary,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Icon(
                        Icons.shopping_bag,
                        size: 40.sp,
                        color: primaryTextColor.withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
                Gap(15.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: CustomText(
                          text: title,
                          textColor: primaryTextColor,
                          size: 15.sp,
                          weight: FontWeight.bold,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Gap(4.h),
                      CustomText(
                        text: 'Price : $price \$',
                        textColor: primaryTextColor.withOpacity(0.6),
                        size: 13.sp,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Gap(4.h),
                      CustomText(
                        text: 'Qty: $quantity',
                        textColor: primaryTextColor,
                        size: 14.sp,
                        weight: FontWeight.w600,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        onDelete?.call();
                        onItemUpdated?.call();
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                        size: 24.sp,
                      ),
                    ),
                    Spacer(),
                    CustomText(
                      text: '$total \$',
                      textColor: theme.colorScheme.primary,
                      size: 16.sp,
                      weight: FontWeight.w800,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
