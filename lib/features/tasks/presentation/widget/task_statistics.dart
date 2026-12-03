import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/shared/widgets/basic_text.dart';

class TaskStatistics extends StatelessWidget {
  const TaskStatistics({
    super.key,
    required this.counts,
    required this.selectedFilter,
    required this.onSelected,
  });

  final Map<String, int> counts;
  final String selectedFilter;
  final ValueChanged<String> onSelected;

  static const _items = [
    ('newTask', 'tasks.stats.new'),
    ('active', 'tasks.stats.active'),
    ('waiting', 'tasks.stats.waiting'),
    ('completed', 'tasks.stats.completed'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 100.h,
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: .55),
        borderRadius: BorderRadius.circular(AppRadius.medium.r),
        border: Border.all(color: colors.primary.withValues(alpha: .55), width: 1.2),
      ),
      child: Row(
        children: _items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final selected = selectedFilter == item.$1;
          return Expanded(
            child: InkWell(
              onTap: () => onSelected(item.$1),
              child: Container(
                decoration: BoxDecoration(
                  border: index == 0
                      ? null
                      : Border(left: BorderSide(color: colors.outline)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_iconFor(item.$1), size: 23.r, color: colors.primary),
                    SizedBox(height: 5.h),
                    BasicText(
                      titleText: '${counts[item.$1] ?? 0}',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: colors.onSurface,
                    ),
                    SizedBox(height: 2.h),
                    BasicText(
                      titleText: item.$2,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: colors.onSurface,
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  IconData _iconFor(String type) => switch (type) {
        'newTask' => Icons.article_outlined,
        'active' => Icons.play_circle_outline_rounded,
        'waiting' => Icons.schedule_rounded,
        _ => Icons.check_circle_outline_rounded,
      };
}
