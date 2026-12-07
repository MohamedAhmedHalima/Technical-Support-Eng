import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/theme/theme.dart';
import 'package:environment/features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:environment/shared/widgets/langs_bottom_sheet.dart';

import '../data/mock/profile_mock.dart';
import 'widget/eng_info.dart';
import 'widget/work_info.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static Future<void> showNotifications(BuildContext context) =>
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('profile.notifications'.tr()),
          content: Text('profile.notificationsUnavailable'.tr()),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: EdgeInsets.fromLTRB(23.w, 3.w, 23.w, 32.w),
      children: [
        const EngInfo(),
        SizedBox(height: 18.w),
        const WorkInfo(),
        SizedBox(height: 15.w),
        BasicText(
          titleText: 'profile.account',
          fontSize: 23.sp,
          fontWeight: FontWeight.w800,
          color: colors.primary,
        ),
        SizedBox(height: 12.w),
        _AccountRow(
          icon: Icons.person_outline,
          label: 'profile.personalInformation',
          onTap: () => _showPersonalInformation(context),
        ),
        SizedBox(height: 8.w),
        _AccountRow(
          icon: Icons.tune_outlined,
          label: 'profile.workPreferences',
          onTap: () => _showPreferences(context),
        ),
        SizedBox(height: 8.w),
        _AccountRow(
          icon: Icons.notifications_none_outlined,
          label: 'profile.notifications',
          onTap: () => showNotifications(context),
        ),
        SizedBox(height: 8.w),
        _AccountRow(
          icon: Icons.language_outlined,
          label: 'profile.language',
          onTap: () => _selectLanguage(context),
        ),
        SizedBox(height: 19.w),
        _AccountRow(
          icon: Icons.logout_outlined,
          label: 'profile.signOut',
          destructive: true,
          onTap: () => _signOut(context),
        ),
      ],
    );
  }

  Future<void> _showPersonalInformation(BuildContext context) =>
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('profile.personalInformation'.tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('profile.name'.tr()),
              const Text(ProfileMock.employeeId),
              const Text(ProfileMock.mobile),
              const Text(ProfileMock.email),
              Text('profile.location'.tr()),
            ],
          ),
        ),
      );

  Future<void> _showPreferences(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();
    return showDialog<void>(
      context: context,
      builder: (context) => BlocBuilder<ThemeCubit, ThemeMode>(
        bloc: themeCubit,
        builder: (context, mode) => AlertDialog(
          title: Text('profile.workPreferences'.tr()),
          content: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('profile.darkMode'.tr()),
            value: mode == ThemeMode.dark,
            onChanged: (_) => themeCubit.toggleTheme(),
          ),
        ),
      ),
    );
  }

  Future<void> _selectLanguage(BuildContext context) async {
    final locale = await showModalBottomSheet<Locale>(
      context: context,
      builder: (context) => const LangsBottomSheet(),
    );
    if (locale == null || !context.mounted || locale == context.locale) return;
    await CacheHelper.setLang(locale.languageCode);
    if (context.mounted) await context.setLocale(locale);
  }

  Future<void> _signOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('profile.signOut'.tr()),
        content: Text('profile.signOutConfirmation'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('profile.cancel'.tr()),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('profile.signOut'.tr()),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      context.read<UserAuthStatusBloc>().add(LogOUt());
    }
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = destructive ? colors.error : colors.primary;
    return Material(
      color: destructive
          ? Color.alphaBlend(
              colors.error.withValues(alpha: .045),
              colors.surface,
            )
          : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: BorderSide(
          color: destructive ? accent : accent.withValues(alpha: .75),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: 50.w),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 8.w),
            child: Row(
              children: [
                Icon(icon, size: 31.r, color: accent),
                SizedBox(width: 25.w),
                Expanded(
                  child: BasicText(
                    titleText: label,
                    fontSize: 20.sp,
                    color: destructive ? accent : colors.onSurface,
                    fontWeight: destructive ? FontWeight.w600 : FontWeight.w500,
                    overflow: TextOverflow.visible,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16.r,
                  color: accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
