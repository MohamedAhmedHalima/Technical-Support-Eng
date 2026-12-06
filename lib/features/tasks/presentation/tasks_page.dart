import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/basic_text.dart';
import '../data/mock/task_mock.dart';
import 'widget/task_card.dart';
import 'widget/task_filter.dart';
import 'widget/task_search_field.dart';
import 'widget/task_statistics.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  String _selectedFilter = 'active';
  String _searchQuery = '';

  List<Map<String, String>> _filterTasks(List<Map<String, String>> source) {
    final query = _searchQuery.trim().toLowerCase();
    return source.where((task) {
      final matchesFilter = task['type'] == _selectedFilter;
      final matchesSearch =
          query.isEmpty ||
          task.values.any((value) => value.toLowerCase().contains(query));
      return matchesFilter && matchesSearch;
    }).toList();
  }

  void _selectFilter(String filter) => setState(() => _selectedFilter = filter);

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;
    final source = tasksMockFor(languageCode);
    final tasks = _filterTasks(source);
    int countFor(String type) =>
        source.where((task) => task['type'] == type).length;

    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 19.w, 20.w, 24.w),
      children: [
        TaskSearchField(
          onChanged: (value) => setState(() => _searchQuery = value),
          selectedFilter: _selectedFilter,
          onFilterSelected: _selectFilter,
        ),
        SizedBox(height: 21.w),
        TaskStatistics(
          selectedFilter: _selectedFilter,
          onSelected: _selectFilter,
          counts: {
            'newTask': countFor('newTask'),
            'active': countFor('active'),
            'waiting': countFor('waiting'),
            'completed': countFor('completed'),
          },
        ),
        SizedBox(height: 21.w),
        TaskFilter(selectedFilter: _selectedFilter, onSelected: _selectFilter),
        SizedBox(height: 21.w),
        if (tasks.isEmpty)
          Padding(
            padding: EdgeInsets.only(top: 42.h),
            child: BasicText(
              titleText: 'states.empty',
              type: AppTextType.body,
              textAlign: TextAlign.center,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          )
        else
          ...tasks.map(
            (task) => Padding(
              padding: EdgeInsets.only(bottom: 19.w),
              child: TaskCard(task: task),
            ),
          ),
      ],
    );
  }
}
