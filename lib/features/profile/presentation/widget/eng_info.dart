import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class EngInfo extends StatelessWidget {
  const EngInfo({super.key, this.colors});
  final colors;
  @override
  Widget build(BuildContext context, ) {
    return Column(
      children: [
        Center(child: CircleAvatar(radius: 39.r, backgroundColor: colors.primaryContainer, child: Icon(Icons.engineering_outlined, size: 38.r, color: colors.primary))),
        SizedBox(height: 10.h),
        const BasicText(titleText: 'أحمد القحطاني', type: AppTextType.sectionTitle, textAlign: TextAlign.center),
        SizedBox(height: 3.h),
        BasicText(titleText: 'مهندس صيانة أول', textAlign: TextAlign.center, color: colors.onSurfaceVariant),
        SizedBox(height: 22.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const BasicText(titleText: 'بيانات المهندس', type: AppTextType.sectionTitle),
          ],
        ),
        SizedBox(height: 9.h),
        BasicContainerCircularBorder(child: Column(children: const [
          _InfoRow(icon: Icons.badge_outlined, label: 'الرقم الوظيفي', value: 'ENG-0482'),
          Divider(),
          _InfoRow(icon: Icons.phone_outlined, label: 'الهاتف', value: '050 123 4567'),
          Divider(),
          _InfoRow(icon: Icons.mail_outline, label: 'البريد الإلكتروني', value: 'ahmed@support.sa'),
          Divider(),
          _InfoRow(icon: Icons.location_on_outlined, label: 'نطاق الخدمة', value: 'الرياض الوسطى والشمال'),
        ])),
      ],
    );
  }
}
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon; final String label, value;
  @override
  Widget build(BuildContext context) => ListTile(leading: Icon(icon, color: Theme.of(context).colorScheme.primary), title: Text(label), subtitle: Text(value));
}