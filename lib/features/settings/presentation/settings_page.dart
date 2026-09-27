import 'package:environment/core/storage/hive/hive_db_helper.dart';
import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';
import 'package:environment/shared/feedback/app_feedback_type.dart';
import 'package:environment/shared/feedback/app_snackbar.dart';
import 'package:environment/shared/widgets/app_bar.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../more/presentation/more_page.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: secondAppBar(title: 'الإعدادات', context: context),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
                child: BasicText(
                  titleText:
                      'تحتوي على بعض الإعدادات الخاصة بالتطبيق لتوفير راحة أكثر في الاستخدام.',
                  overflow: TextOverflow.visible,
                  fontSize: 11.sp,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 35.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      AppSnackBar.show(
                        context,
                        type: AppFeedbackType.info,
                        message: 'جارٍ العمل عليها...',
                      );
                    },
                    child: RowLeftIconText(
                      title: 'الدعم الفني',
                      icon: Icons.chat_bubble_outline,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  InkWell(
                    onTap: () async {
                      final confirmed = await showDeleteSavedDataDialog(context);
                      if (!confirmed) return;

                      await HiveDBHelper.clearAll();
                      if (!context.mounted) return;

                      AppSnackBar.show(
                        context,
                        type: AppFeedbackType.info,
                        message:
                        'تم حذف جميع البيانات المحفوظة',
                      );
                      setState(() {});
                    },
                    child: RowLeftIconText(
                      title: 'حذف الكاش',
                      icon: Icons.delete_outline,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  InkWell(
                    onTap: () async {
                      await HiveDBHelper.clearAll();
                      if (context.mounted) {
                        context.read<UserAuthStatusBloc>().add(LogOUt());
                      }
                    },
                    child: RowLeftIconText(
                      title: 'تسجيل الخروج',
                      icon: Icons.logout_outlined,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> showDeleteSavedDataDialog(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: BasicText(titleText: 'تأكيد الحذف', color: AppColors.red),
          content: BasicText(titleText: 'سوف يتم حذف جميع البيانات المحفوظة'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: BasicText(titleText: 'إلغاء'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: BasicText(titleText: 'حذف'),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}
