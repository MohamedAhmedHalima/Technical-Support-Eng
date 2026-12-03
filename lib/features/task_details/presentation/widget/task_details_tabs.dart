import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskDetailsTabs extends StatefulWidget {
  const TaskDetailsTabs({super.key});

  @override
  State<TaskDetailsTabs> createState() => _TaskDetailsTabsState();
}

class _TaskDetailsTabsState extends State<TaskDetailsTabs> {
  static const _tabKeys = [
    'tasks.details.tabs.information',
    'tasks.details.tabs.customer',
    'tasks.details.tabs.device',
    'tasks.details.tabs.troubleshooting',
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(children: [
      Container(
        height: 38.h,
        padding: EdgeInsets.all(3.r),
        decoration: BoxDecoration(
          color: colors.primaryContainer.withValues(alpha: .58),
          borderRadius: BorderRadius.circular(AppRadius.large.r),
        ),
        child: Row(
          children: List.generate(
            _tabKeys.length,
            (index) => Expanded(
              child: _DetailTab(
                titleKey: _tabKeys[index],
                selected: _selectedIndex == index,
                onTap: () => setState(() => _selectedIndex = index),
              ),
            ),
          ),
        ),
      ),
      SizedBox(height: 12.h),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: switch (_selectedIndex) {
          0 => const _InformationTab(key: ValueKey(0)),
          1 => const _CustomerTab(key: ValueKey(1)),
          2 => const _DeviceTab(key: ValueKey(2)),
          _ => const _TroubleshootingTab(key: ValueKey(3)),
        },
      ),
    ]);
  }
}

class _DetailTab extends StatelessWidget {
  const _DetailTab({
    required this.titleKey,
    required this.selected,
    required this.onTap,
  });

  final String titleKey;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.medium.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.medium.r),
        ),
        child: BasicText(
          titleText: titleKey,
          type: AppTextType.caption,
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          color: selected ? colors.onPrimary : colors.onSurface,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _DetailsTabBody extends StatelessWidget {
  const _DetailsTabBody({super.key, required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => BasicContainerCircularBorder(
        radius: AppRadius.large,
        horizontalPadding: 16,
        verticalPadding: 10,
        child: Column(children: children),
      );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value, this.icon);
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.symmetric(vertical: 3.h),
        child: Row(children: [
          Icon(icon, size: 18.r, color: Theme.of(context).colorScheme.primary),
          SizedBox(width: 10.w),
          Expanded(child: BasicText(titleText: label, type: AppTextType.caption, fontSize: 18.sp, fontWeight: FontWeight.w700)),
          Expanded(child: BasicText(titleText: value, type: AppTextType.caption, fontSize: 18.sp, textAlign: TextAlign.end)),
        ]),
      );
}

class _InformationTab extends StatelessWidget {
  const _InformationTab({super.key});
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.serviceType', 'tasks.details.correctiveMaintenance', Icons.build_outlined),
        Divider(),
        _InfoRow('tasks.details.priority', 'tasks.details.high', Icons.flag_outlined),
        Divider(),
        _InfoRow('tasks.details.createdDate', 'tasks.details.createdDateValue', Icons.calendar_today_outlined),
        Divider(),
        _InfoRow('tasks.details.sla', 'tasks.details.slaValue', Icons.schedule_outlined),
      ]);
}

class _CustomerTab extends StatelessWidget {
  const _CustomerTab({super.key});
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.contactPerson', 'tasks.details.contactValue', Icons.person_outline),
        Divider(),
        _InfoRow('tasks.details.phone', 'tasks.details.phoneValue', Icons.phone_outlined),
        Divider(),
        _InfoRow('tasks.details.address', 'tasks.details.addressValue', Icons.location_on_outlined),
        Divider(),
        _InfoRow('tasks.details.openLocation', 'tasks.details.branch', Icons.near_me_outlined),
      ]);
}

class _DeviceTab extends StatelessWidget {
  const _DeviceTab({super.key});
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.model', 'tasks.details.modelValue', Icons.memory_outlined),
        Divider(),
        _InfoRow('tasks.details.serialNumber', 'tasks.details.serialValue', Icons.qr_code_2_outlined),
        Divider(),
        _InfoRow('tasks.details.warranty', 'tasks.details.warrantyValue', Icons.verified_user_outlined),
        Divider(),
        _InfoRow('tasks.details.pulseCount', 'tasks.details.pulseCountValue', Icons.speed_outlined),
      ]);
}

class _TroubleshootingTab extends StatelessWidget {
  const _TroubleshootingTab({super.key});
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.stepOne', 'tasks.details.stepOneValue', Icons.looks_one_outlined),
        Divider(),
        _InfoRow('tasks.details.stepTwo', 'tasks.details.stepTwoValue', Icons.looks_two_outlined),
      ]);
}
