import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleVisitTimeline extends StatelessWidget {
  const ScheduleVisitTimeline({super.key, required this.visits});

  final List<Map<String, String>> visits;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var index = 0; index < visits.length; index++)
        _TimelineItem(
          visit: visits[index],
          isFirst: index == 0,
          isLast: index == visits.length - 1,
        ),
    ],
  );
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.visit,
    required this.isFirst,
    required this.isLast,
  });

  final Map<String, String> visit;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Stack(
      children: [
        if (!isFirst || !isLast)
          PositionedDirectional(
            start: 75.w,
            top: isFirst ? 40.w : 0,
            bottom: isLast ? null : 0,
            height: isLast ? 40.w : null,
            width: 2.w,
            child: ColoredBox(color: colors.outline),
          ),
        PositionedDirectional(
          start: 67.w,
          top: 31.w,
          child: Container(
            width: 18.w,
            height: 18.w,
            decoration: BoxDecoration(
              color: colors.primary,
              shape: BoxShape.circle,
              border: Border.all(
                color: theme.scaffoldBackgroundColor,
                width: 2.5.w,
              ),
            ),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 56.w,
              child: Padding(
                padding: EdgeInsets.only(top: 26.w),
                child: Text(
                  visit['time']!.replaceFirst(' ', '\n'),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 21.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.13,
                  ),
                ),
              ),
            ),
            SizedBox(width: 39.w),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 20.w),
                child: _VisitCard(visit: visit),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _VisitCard extends StatelessWidget {
  const _VisitCard({required this.visit});

  final Map<String, String> visit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isArabic = context.locale.languageCode == 'ar';
    final device = visit['device']!;
    final (statusKey, statusIcon) = switch (visit['status']) {
      'Preventive Maintenance' => (
        'schedule.preventiveMaintenance',
        Icons.build_outlined,
      ),
      'Inspection in Progress' => (
        'schedule.inspectionInProgress',
        Icons.pending_outlined,
      ),
      _ => ('schedule.visitScheduled', Icons.calendar_month_outlined),
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22.w, 15.w, 15.w, 17.w),
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          colors.secondary.withValues(alpha: .68),
          Theme.of(context).scaffoldBackgroundColor,
        ),
        borderRadius: BorderRadius.circular(19.r),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_hospital_outlined,
                size: 42.r,
                color: colors.onSurface,
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  (isArabic ? visit['clinicAr'] : null) ?? visit['clinic']!,
                  style: TextStyle(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                    height: 1.15,
                  ),
                ),
              ),
              SizedBox(width: 5.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 17.r,
                color: colors.primary,
              ),
            ],
          ),
          SizedBox(height: 15.w),
          Row(
            children: [
              Icon(
                device.startsWith('Candela')
                    ? Icons.medical_services_outlined
                    : Icons.monitor_heart_outlined,
                size: 42.r,
                color: colors.onSurface,
              ),
              Container(
                width: 1.5.w,
                height: 34.w,
                margin: EdgeInsetsDirectional.only(start: 21.w, end: 19.w),
                color: colors.outline,
              ),
              Expanded(
                child: Text(
                  device,
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: colors.onSurface,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 9.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.w),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(statusIcon, size: 23.r, color: colors.primary),
                SizedBox(width: 10.w),
                Flexible(
                  child: Text(
                    statusKey.tr(),
                    style: TextStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w700,
                      color: colors.onPrimaryContainer,
                      height: 1.2,
                    ),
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
