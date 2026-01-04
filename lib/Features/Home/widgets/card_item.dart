// ignore_for_file: deprecated_member_use

import 'package:e_commerce/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rate,
  });
  final String image, title, price, rate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final cardColor = theme.colorScheme.surface;

    final primaryTextColor = theme.colorScheme.onSurface;

    return Material(
      color: cardColor,
      elevation: theme.cardTheme.elevation ?? 4,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12.sp),
        child: Padding(
          padding: const EdgeInsets.all(7.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 150.h,    
                  width: double.infinity,
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          color:
                              theme.colorScheme.primary,    
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 50,
                        color: primaryTextColor.withOpacity(
                          0.5,
                        ),    
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(8),

              CustomText(
                text: title,
                textColor: primaryTextColor,
                size: 14,
                weight: FontWeight.w600,
              ),
              const Gap(5),

              Row(
                children: [
                  Icon(Icons.star_rounded, color: Colors.yellow, size: 18),
                  const Gap(4),
                  CustomText(
                    text: rate,
                    textColor: primaryTextColor,
                    size: 14,
                    weight: FontWeight.bold,
                  ),
                ],
              ),

              const Spacer(),
              CustomText(
                text: '$price \$',
                textColor: theme.colorScheme.primary,
                size: 16,
                weight: FontWeight.w800,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
