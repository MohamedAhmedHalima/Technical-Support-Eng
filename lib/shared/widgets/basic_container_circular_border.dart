import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/core/theme/app_spacing.dart';

class BasicContainerCircularBorder extends StatelessWidget {
  final double ?radius ;
  final double ?height ;
  final double ?width ;
  final double ?borderWidth ;
  final double ?horizontalPadding ;
  final double ?verticalPadding ;
  final Widget child;
  final Color ?borderColor;
  final Color ?color;
  const BasicContainerCircularBorder({
    this.horizontalPadding,
    this.verticalPadding,
    this.radius,
    this.height,
    this.width,
    this.borderWidth,
    this.borderColor,
    this.color,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular((radius ?? AppRadius.medium).r),
        border: Border.all(
          color: borderColor ?? AppColors.border,
          width: borderWidth ?? 1,
        ),
        color: color ?? Theme.of(context).colorScheme.surface,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: (horizontalPadding ?? AppSpacing.md).w,
          vertical: (verticalPadding ?? AppSpacing.md).h,
        ),
        child: child,
      ),
    );
  }
}
