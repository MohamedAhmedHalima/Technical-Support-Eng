import 'package:flutter/material.dart';

import 'package:environment/core/utils/navigator.dart';
import 'package:environment/shared/widgets/basic_text.dart';

AppBar secondAppBar({String? title, required BuildContext context}) {
  final appBarTheme = Theme.of(context).appBarTheme;

  return AppBar(
    automaticallyImplyLeading: false,
    title: BasicText(
      titleText: title ?? '',
      style: appBarTheme.titleTextStyle,
    ),
    centerTitle: true,
    leading: IconButton(
      onPressed: () => popScreen(context),
      icon: const Icon(Icons.arrow_back_ios),
    ),
  );
}
