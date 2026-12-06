import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      padding: EdgeInsets.symmetric(vertical: 19.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(19.r),
        color: colors.primaryContainer.withValues(alpha: .55),
        border: Border.all(color: colors.primary.withValues(alpha: .45)),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final selected = selectedFilter == item.$1;
            return Expanded(
              child: Semantics(
                selected: selected,
                child: InkWell(
                  onTap: () => onSelected(item.$1),
                  child: Container(
                    decoration: BoxDecoration(
                      border: index == 0
                          ? null
                          : BorderDirectional(
                              start: BorderSide(
                                color: colors.primary.withValues(alpha: .24),
                              ),
                            ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _iconFor(item.$1),
                          size: 30.r,
                          color: colors.primary,
                        ),
                        SizedBox(height: 8.w),
                        BasicText(
                          titleText: '${counts[item.$1] ?? 0}',
                          fontSize: 32.sp,
                          style: const TextStyle(height: 1.1),
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                        SizedBox(height: 2.w),
                        BasicText(
                          titleText: item.$2,
                          fontSize: 19.sp,
                          style: const TextStyle(height: 1.2),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.visible,
                          fontWeight: FontWeight.w600,
                          color: colors.onSurface,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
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
