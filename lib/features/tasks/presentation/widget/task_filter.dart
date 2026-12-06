import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/shared/widgets/basic_text.dart';

class TaskFilter extends StatelessWidget {
  const TaskFilter({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  final String selectedFilter;
  final ValueChanged<String> onSelected;

  static const options = [
    ('newTask', 'tasks.filters.new'),
    ('active', 'tasks.filters.active'),
    ('waiting', 'tasks.filters.waiting'),
    ('completed', 'tasks.filters.completed'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      constraints: BoxConstraints(minHeight: 57.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: .35),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: colors.primary.withValues(alpha: .55),
          width: 1.2,
        ),
      ),
      child: Row(
        children: options.map((filter) {
          final selected = selectedFilter == filter.$1;
          return Expanded(
            child: InkWell(
              onTap: () => onSelected(filter.$1),
              borderRadius: BorderRadius.circular(20.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 2.w),
                decoration: BoxDecoration(
                  color: selected ? colors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .05),
                            blurRadius: 5.r,
                          ),
                        ]
                      : null,
                ),
                child: BasicText(
                  titleText: filter.$2,
                  fontSize: 19.sp,
                  style: const TextStyle(height: 1.2),
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: selected ? colors.onPrimary : colors.onSurface,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
