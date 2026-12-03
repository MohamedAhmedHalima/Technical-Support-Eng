import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_radius.dart';

class TaskSearchField extends StatelessWidget {
  const TaskSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.large.r),
      borderSide: BorderSide(
        color: colors.primary.withValues(alpha: .6),
        width: 1.2,
      ),
    );
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 50.h,
            child: TextField(
              onChanged: onChanged,
              style: TextStyle(fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: 'Search ticket, clinic, device...',
                hintStyle: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 13.sp,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 24.r,
                  color: colors.primary,
                ),
                filled: true,
                fillColor: colors.surface,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                border: border,
                enabledBorder: border,
                focusedBorder: border,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Container(
          height: 50.h,
          width: 54.w,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.large.r),
            border: Border.all(
              color: colors.primary.withValues(alpha: .6),
              width: 1.2,
            ),
          ),
          child: Icon(
            Icons.filter_list_rounded,
            size: 24.r,
            color: colors.primary,
          ),
        ),
      ],
    );
  }
}
