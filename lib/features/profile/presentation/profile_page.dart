import 'package:environment/features/profile/presentation/widget/work_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_typography.dart';
import 'package:environment/shared/widgets/basic_text.dart';

import 'widget/eng_info.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ListView(
      padding: EdgeInsets.all(20.r),
      children: [
        EngInfo(colors: colors,),
        SizedBox(height: 22.h),
        WorkInfo(),
        SizedBox(height: 22.h),
        const BasicText(titleText: 'إعدادات التطبيق', type: AppTextType.sectionTitle),
        SizedBox(height: 9.h),
      ],
    );
  }
}


