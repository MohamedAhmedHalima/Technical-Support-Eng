import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import '../../data/mock/profile_mock.dart';

class EngInfo extends StatelessWidget {
  const EngInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 21.w),
      decoration: BoxDecoration(
        color: colors.secondary,
        border: Border.all(color: colors.primary.withValues(alpha: .75)),
        borderRadius: BorderRadius.circular(17.r),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 52.w,
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            child: Text(
              ProfileMock.initials,
              style: TextStyle(fontSize: 40.sp, fontWeight: FontWeight.w700),
            ),
          ),
          Container(
            width: 1,
            height: 126.w,
            color: colors.primary,
            margin: EdgeInsetsDirectional.only(start: 17.w, end: 21.w),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BasicText(
                  titleText: 'profile.name',
                  fontSize: 29.sp,
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                  overflow: TextOverflow.visible,
                ),
                BasicText(
                  titleText: 'profile.role',
                  fontSize: 20.sp,
                  color: colors.onSurface,
                  overflow: TextOverflow.visible,
                ),
                Text(
                  ProfileMock.employeeId,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(fontSize: 18.sp, color: colors.onSurface),
                ),
                SizedBox(height: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 5.w,
                  ),
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 12.r,
                        height: 12.r,
                        decoration: const BoxDecoration(
                          color: Color(0xFF27BC4D),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Flexible(
                        child: BasicText(
                          titleText: 'profile.available',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
