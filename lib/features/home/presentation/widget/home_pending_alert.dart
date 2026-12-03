import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_text.dart';

class HomePendingAlert extends StatelessWidget {
  const HomePendingAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiary.withValues(alpha: .25),
        borderRadius: BorderRadius.circular(AppRadius.large.r),
        border: BorderDirectional(start: BorderSide(color: Colors.orange.shade700, width: 2)),
      ),
      child: Row(children: [
        Icon(Icons.warning_amber_rounded, color: Colors.orange.shade700, size: 23.r),
        SizedBox(width: 12.w),
        Expanded(child: BasicText(titleText: 'home.pendingPart', type: AppTextType.body, fontSize: 18.sp, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}
