import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/storage/cache_helper.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../shared/widgets/basic_text.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({
    super.key,
    this.title,
    this.onSupport,
    this.onNotifications,
  });

  final String? title;
  final VoidCallback? onSupport;
  final VoidCallback? onNotifications;

  @override
  Size get preferredSize => Size.fromHeight(79.w);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isArabic = context.locale.languageCode == 'ar';
    final nextLocale = Locale(isArabic ? 'en' : 'ar');
    final supportIcon = Icon(
      Icons.support_agent_outlined,
      color: colors.onSurface,
      size: 32.r,
    );

    return AppBar(
      toolbarHeight: preferredSize.height,
      centerTitle: true,
      title: BasicText(
        titleText: title ?? '',
        type: AppTextType.button,
        fontSize: 25.sp,
        fontWeight: FontWeight.w700,
      ),
      leadingWidth: 88.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: AppSpacing.md.w),
        child: Center(
          child: onSupport == null
              ? supportIcon
              : IconButton(
                  onPressed: onSupport,
                  tooltip: 'profile.support'.tr(),
                  icon: supportIcon,
                ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            await CacheHelper.setLang(nextLocale.languageCode);
            if (context.mounted) await context.setLocale(nextLocale);
          },
          style: TextButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: EdgeInsets.zero,
          ),
          child: Tooltip(
            message: isArabic ? 'Switch to English' : 'التبديل إلى العربية',
            child: Text(isArabic ? 'EN' : 'ع'),
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: onNotifications,
              icon: Icon(Icons.notifications_none_outlined, size: 29.r),
              tooltip: 'profile.notifications'.tr(),
            ),
            PositionedDirectional(
              top: 14.h,
              end: 10.w,
              child: IgnorePointer(
                child: Container(
                  width: 7.r,
                  height: 7.r,
                  decoration: BoxDecoration(
                    color: colors.error,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(end: AppSpacing.md.w),
          child: Center(
            child: CircleAvatar(
              radius: 22.r,
              backgroundColor: colors.primaryContainer,
              child: BasicText(
                titleText: 'AA',
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: colors.outline.withValues(alpha: .55),
        ),
      ),
    );
  }
}
