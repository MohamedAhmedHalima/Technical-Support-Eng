import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/shared/widgets/basic_text.dart';

import 'task_filter.dart';

class TaskSearchField extends StatelessWidget {
  const TaskSearchField({
    super.key,
    required this.onChanged,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final ValueChanged<String> onChanged;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final fill = colors.primaryContainer.withValues(alpha: .35);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.large.r),
      borderSide: BorderSide(
        color: colors.primary.withValues(alpha: .6),
        width: 1.2,
      ),
    );
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 57.w,
            child: TextField(
              onChanged: onChanged,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurface,
                fontSize: 20.sp,
                height: 1.2,
              ),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: context.tr('tasks.searchHint'),
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontSize: 20.sp,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 30.r,
                  color: colors.primary,
                ),
                filled: true,
                fillColor: fill,
                contentPadding: EdgeInsets.symmetric(vertical: 8.w),
                border: border,
                enabledBorder: border,
                focusedBorder: border.copyWith(
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 15.w),
        Container(
          height: 57.w,
          width: 62.w,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(AppRadius.large.r),
            border: Border.all(
              color: colors.primary.withValues(alpha: .6),
              width: 1.2,
            ),
          ),
          child: PopupMenuButton<String>(
            tooltip: context.tr('tasks.filterTooltip'),
            initialValue: selectedFilter,
            onSelected: onFilterSelected,
            icon: Icon(
              Icons.filter_alt_outlined,
              size: 30.r,
              color: colors.primary,
            ),
            itemBuilder: (context) => [
              for (final (value, label) in TaskFilter.options)
                PopupMenuItem(
                  value: value,
                  child: BasicText(titleText: label),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
