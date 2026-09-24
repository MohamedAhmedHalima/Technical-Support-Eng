import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchTextField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSearchChanged; // Callback to notify the parent widget
  final String hintText;
  final bool showClearButton;  // Option to show a clear button
  final Color? backgroundColor; // Optional local override
  final IconData icon;  // Custom search icon

  const SearchTextField({
    super.key,
    required this.controller,
    required this.onSearchChanged,
    this.hintText = 'Search...',
    this.showClearButton = true,
    this.backgroundColor,
    this.icon = Icons.search,
  });

  @override
  SearchTextFieldState createState() => SearchTextFieldState();
}

class SearchTextFieldState extends State<SearchTextField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _focusNode = FocusNode();
  }

  void _clearText() {
    _controller.clear();
    widget.onSearchChanged(''); // Notify parent that search text is cleared
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.0.r),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        onChanged: (value) {
          setState(() {});
          widget.onSearchChanged(value);
        },
        decoration: InputDecoration(
          hintText:   widget.hintText.tr(),
          prefixIcon: Icon(widget.icon),
          suffixIcon: widget.showClearButton && _controller.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear),
            onPressed: _clearText,
          )
              : null,
          fillColor: widget.backgroundColor,
        ),
      ),
    );
  }
}
