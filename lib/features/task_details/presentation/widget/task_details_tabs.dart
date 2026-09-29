import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/basic_container_circular_border.dart';
import '../../../../shared/widgets/basic_text.dart';

class TaskDetailsTabs extends StatelessWidget {
  const TaskDetailsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DefaultTabController(
      length: 4,
      child: Column(children: [
        Container(
          decoration: BoxDecoration(color: colors.secondaryContainer, borderRadius: BorderRadius.circular(AppRadius.medium.r)),
          child: TabBar(
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(AppRadius.medium.r)),
            labelPadding: EdgeInsets.zero,
            tabs: const [
              _DetailTab('tasks.details.tabs.information'),
              _DetailTab('tasks.details.tabs.customer'),
              _DetailTab('tasks.details.tabs.device'),
              _DetailTab('tasks.details.tabs.troubleshooting'),
            ],
          ),
        ),
        SizedBox(
          height: 224.h,
          child: TabBarView(children: const [
            _InformationTab(),
            _CustomerTab(),
            _DeviceTab(),
            _TroubleshootingTab(),
          ]),
        ),
      ]),
    );
  }
}

class _DetailTab extends StatelessWidget {
  const _DetailTab(this.titleKey);
  final String titleKey;
  @override
  Widget build(BuildContext context) => Tab(child: BasicText(titleText: titleKey, type: AppTextType.caption, fontSize: 13.sp, fontWeight: FontWeight.w700, textAlign: TextAlign.center));
}

class _DetailsTabBody extends StatelessWidget {
  const _DetailsTabBody({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(top: 14.h),
        child: BasicContainerCircularBorder(horizontalPadding: 16, verticalPadding: 12, child: Column(children: children)),
      );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Row(children: [
          Expanded(child: BasicText(titleText: label, type: AppTextType.caption, color: Theme.of(context).colorScheme.onSurfaceVariant)),
          Expanded(child: BasicText(titleText: value, type: AppTextType.caption, fontWeight: FontWeight.w700, textAlign: TextAlign.end)),
        ]),
      );
}

class _InformationTab extends StatelessWidget {
  const _InformationTab();
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.ticketNumber', 'tasks.details.ticketValue'),
       Divider(),
        _InfoRow('tasks.details.currentStatus', 'tasks.details.visitScheduled'),
    Divider(),
        _InfoRow('tasks.details.serviceType', 'tasks.details.correctiveMaintenance'),
    Divider(),
        _InfoRow('tasks.details.preferredVisit', 'tasks.details.visitDate'),
      ]);
}

class _CustomerTab extends StatelessWidget {
  const _CustomerTab();
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.clinicBranch', 'tasks.details.clinicBranchValue'),
    Divider(),
        _InfoRow('tasks.details.contactPerson', 'tasks.details.contactValue'),
    Divider(),
        _InfoRow('tasks.details.phone', 'tasks.details.phoneValue'),
    Divider(),
        _InfoRow('tasks.details.address', 'tasks.details.addressValue'),
      ]);
}

class _DeviceTab extends StatelessWidget {
  const _DeviceTab();
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.deviceLabel', 'tasks.details.device'),
    Divider(),
        _InfoRow('tasks.details.model', 'tasks.details.modelValue'),
    Divider(),
        _InfoRow('tasks.details.serialNumber', 'tasks.details.serialValue'),
    Divider(),
        _InfoRow('tasks.details.warranty', 'tasks.details.warrantyValue'),
      ]);
}

class _TroubleshootingTab extends StatelessWidget {
  const _TroubleshootingTab();
  @override
  Widget build(BuildContext context) => const _DetailsTabBody(children: [
        _InfoRow('tasks.details.stepOne', 'tasks.details.stepOneValue'),
    Divider(),
        _InfoRow('tasks.details.stepTwo', 'tasks.details.stepTwoValue'),
      ]);
}
