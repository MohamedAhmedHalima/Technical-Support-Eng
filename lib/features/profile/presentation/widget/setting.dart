import 'package:flutter/material.dart';

import '../../../../shared/widgets/basic_container_circular_border.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    return BasicContainerCircularBorder(child: Column(children: const [
      ListTile(leading: Icon(Icons.notifications_outlined), title: Text('الإشعارات'), trailing: Text('مفعّلة')),
      Divider(height: 1),
      ListTile(leading: Icon(Icons.language_outlined), title: Text('اللغة'), trailing: Text('العربية')),
      Divider(height: 1),
      ListTile(leading: Icon(Icons.dark_mode_outlined), title: Text('الوضع الداكن'), trailing: Icon(Icons.chevron_left)),
    ]));
  }
}
