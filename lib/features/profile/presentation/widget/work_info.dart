import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_text.dart';

class WorkInfo extends StatelessWidget {
  const WorkInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BasicText(titleText: 'أدائي', type: AppTextType.sectionTitle),
        SizedBox(height: 9.h),
        Column(
          children: [
            Row(children: [Expanded(child: _Metric(value: '24', label: 'تذكرة مكتملة')), SizedBox(width: 8.w), Expanded(child: _Metric(value: '18', label: 'زيارة مكتملة'))]),
            SizedBox(height: 5.h),
            Row(children: [Expanded(child: _Metric(value: '6', label: 'متابعات')), SizedBox(width: 8.w), Expanded(child: _Metric(value: '2h 18m', label: 'متوسط وقت الحل'))]),
          ],
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: EdgeInsets.symmetric(vertical: 16.h), child: Column(children: [Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.primary)), Text(label, style: Theme.of(context).textTheme.labelSmall)])));
}
