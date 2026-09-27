import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../shared/widgets/basic_text.dart';

class MainAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String ? title ;
  const MainAppBar({super.key,this.title  ,});

  @override
  Size get preferredSize => Size.fromHeight(52.h);

  @override
  State<MainAppBar> createState() => _MainAppBarState();
}

class _MainAppBarState extends State<MainAppBar> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // final isDark = theme.brightness == Brightness.dark;

    return AppBar(
      toolbarHeight: 52.h,
      title: BasicText(
        titleText: widget.title??"",
        type: AppTextType.button,
        fontWeight: FontWeight.w700,
      ),
      leadingWidth: 88.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: AppSpacing.md.w),
        child: Center(
          child: Container(
            width: 32.r,
            height: 32.r,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(Icons.support_agent_outlined, color: colors.onPrimary, size: 19.r),
          ),
        ),
      ),
      actions: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none_outlined, size: 23.r),
              tooltip: 'الإشعارات',
            ),
            PositionedDirectional(
              top: 14.h,
              end: 10.w,
              child: Container(
                width: 7.r,
                height: 7.r,
                decoration: BoxDecoration(
                  color: colors.error,
                  shape: BoxShape.circle,
                  border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(end: AppSpacing.md.w),
          child: Center(
            child: CircleAvatar(
              radius: 15.r,
              backgroundColor: colors.primaryContainer,
              child: BasicText(
                titleText: 'AA',
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: colors.outline.withValues(alpha: .55)),
      ),
    );
  }
}
