import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/shared/widgets/basic_text.dart';

class TaskFilter extends StatelessWidget {
  const TaskFilter({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  final String selectedFilter;
  final ValueChanged<String> onSelected;

  static const _filters = [
    ('newTask', 'tasks.filters.new'),
    ('active', 'tasks.filters.active'),
    ('waiting', 'tasks.filters.waiting'),
    ('completed', 'tasks.filters.completed'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 46.h,
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.large.r),
        border: Border.all(
          color: colors.primary.withValues(alpha: .55),
          width: 1.2,
        ),
      ),
      child: Row(
        children: _filters.map((filter) {
          final selected = selectedFilter == filter.$1;
          return Expanded(
            child: InkWell(
              onTap: () => onSelected(filter.$1),
              borderRadius: BorderRadius.circular((AppRadius.small).r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? colors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.large.r),
                  boxShadow: selected
                      ? [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 5.r)]
                      : null,
                ),
                child: BasicText(
                  titleText: filter.$2,
                  fontSize: 12.sp,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: selected ? colors.onPrimary : colors.onSurface,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
