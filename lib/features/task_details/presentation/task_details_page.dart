import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/basic_elevated_button.dart';
import '../../../shared/widgets/basic_text.dart';
import 'widget/task_details_header.dart';
import 'widget/task_details_tabs.dart';
import 'widget/task_next_action_card.dart';
import 'widget/task_problem_card.dart';
import 'widget/task_quick_actions.dart';

class TaskDetailsPage extends StatelessWidget {
  const TaskDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: BasicText(
          titleText: 'tasks.details.title',
          type: AppTextType.button,
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
        ),
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_outlined)),
              PositionedDirectional(
                top: 12.h,
                end: 9.w,
                child: Container(
                  width: 13.r,
                  height: 13.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.error, shape: BoxShape.circle),
                  child: BasicText(titleText: '3', fontSize: 7.sp, fontWeight: FontWeight.w700, color: colors.onError),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(end: AppSpacing.md.w),
            child: CircleAvatar(
              radius: 14.r,
              backgroundColor: colors.primaryContainer,
              child: BasicText(
                titleText: 'AA',
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 20.h),
        children: [
          const TaskDetailsHeader(),
          SizedBox(height: 14.h),
          const TaskNextActionCard(),
          SizedBox(height: 20.h),
          BasicText(
            titleText: 'tasks.details.customerProblem',
            type: AppTextType.body,
            fontSize: 14.sp,
          ),
          SizedBox(height: 10.h),
          const TaskProblemCard(),
          SizedBox(height: 14.h),
          const TaskDetailsTabs(),
          SizedBox(height: 14.h),
          const TaskQuickActions(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          border: Border(top: BorderSide(color: colors.outline)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 14.h),
            child: BasicElevatedButton(
              onTap: () {},
              buttonText: 'tasks.details.startTrip',
              icons: Icons.arrow_forward_ios,
              iconSize: 18.r,
              height: 40.h,
              fontSize: 18.sp,
            ),
          ),
        ),
      ),
    );
  }
}
