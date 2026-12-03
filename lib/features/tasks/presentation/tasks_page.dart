import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/mock/task_mock.dart';

import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/basic_text.dart';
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

  List<Map<String, String>> get _tasks => taskMock
      .map((task) => task.map((key, value) => MapEntry(key, '$value')))
      .where((task) {
        final matchesFilter = task['type'] == _selectedFilter;
        final query = _searchQuery.trim().toLowerCase();
        final matchesSearch = query.isEmpty ||
            task.values.any((value) => value.toLowerCase().contains(query));
        return matchesFilter && matchesSearch;
      })
      .toList();

  int _countFor(String type) => taskMock.where((task) => task['type'] == type).length;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
      children: [
        TaskSearchField(onChanged: (value) => setState(() => _searchQuery = value)),
        SizedBox(height: 14.h),
        TaskStatistics(
          selectedFilter: _selectedFilter,
          onSelected: (filter) => setState(() => _selectedFilter = filter),
          counts: {
            'newTask': _countFor('newTask'),
            'active': _countFor('active'),
            'waiting': _countFor('waiting'),
            'completed': _countFor('completed'),
          },
        ),
        SizedBox(height: 14.h),
        TaskFilter(
          selectedFilter: _selectedFilter,
          onSelected: (filter) => setState(() => _selectedFilter = filter),
        ),
        SizedBox(height: 18.h),
        if (_tasks.isEmpty)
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
          ..._tasks.map(
            (task) => Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: TaskCard(task: task),
            ),
          ),
      ],
    );
  }
}
