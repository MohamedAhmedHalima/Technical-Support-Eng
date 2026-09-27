import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

import 'package:environment/core/theme/app_colors.dart';


class DynamicLoadingContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const DynamicLoadingContainer({
    super.key,
    this.width,
    this.height,
    this.borderRadius = 12,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(seconds: 2),
      interval: const Duration(milliseconds: 500),
      color: Theme.of(context).brightness == Brightness.dark
          ? AppColors.textOnDarkSecondary
          : AppColors.backgroundLight,
      colorOpacity: 0.4,
      enabled: true,
      direction: const ShimmerDirection.fromLTRB(),
      child: Container(
        width: width??150.w,
        height: height??100.h,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.surfaceDark
              : AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
