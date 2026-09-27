import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class  TaskFilters extends StatelessWidget {
  const  TaskFilters({required this.filters, required this.selectedIndex, required this.onChanged});
  final List<String> filters;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BasicContainerCircularBorder(
      color: colors.secondaryContainer,
      borderColor: Colors.transparent,
      horizontalPadding: 2,
      verticalPadding: 2,
      radius: AppRadius.medium,
      child: Row(
        children: List.generate(filters.length, (index) {
          final selected = index == selectedIndex;
          return Expanded(
            child: InkWell(
              onTap: () => onChanged(index),
              borderRadius: BorderRadius.circular(AppRadius.medium.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(vertical: 8.h),
                decoration: BoxDecoration(
                  color: selected ? Theme.of(context).cardTheme.color : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.medium.r),
                  boxShadow: selected ? [BoxShadow(color: colors.onSurface.withValues(alpha: .05), blurRadius: 4)] : null,
                ),
                child: BasicText(
                  titleText: filters[index],
                  type: AppTextType.caption,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? colors.primary : colors.onSurface,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
