import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';
import '../../data/mock/profile_mock.dart';

class WorkInfo extends StatelessWidget {
  const WorkInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.primary.withValues(alpha: .75)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.only(top: 8.w, bottom: 19.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 19.w),
            child: BasicText(
              titleText: 'profile.workSummary',
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),
          SizedBox(height: 11.w),
          Row(
            children: [
              const Expanded(
                child: _Metric(
                  value: ProfileMock.totalVisits,
                  label: 'profile.totalVisits',
                ),
              ),
              Container(width: 1, height: 60.w, color: colors.outline),
              const Expanded(
                child: _Metric(
                  value: ProfileMock.completedTasks,
                  label: 'profile.completedTasks',
                ),
              ),
              Container(width: 1, height: 60.w, color: colors.outline),
              const Expanded(
                child: _Metric(
                  value: ProfileMock.visitsThisMonth,
                  label: 'profile.thisMonth',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 34.sp,
              height: 1.05,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),
          SizedBox(height: 4.w),
          BasicText(
            titleText: label,
            fontSize: 17.sp,
            color: colors.onSurface,
            textAlign: TextAlign.center,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}
