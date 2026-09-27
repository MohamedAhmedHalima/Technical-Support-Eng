import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/core/theme/app_spacing.dart';
import 'basic_text.dart';

class CustomDropdown<T> extends StatefulWidget {
  final List<T> list;
  final String Function(T) itemLabel;
  final Function(List<int>) selectedIndex;
  final int? selectedItem;
  final bool isValidatorEmpty;
  final String? title;
  final String? dBTitle;
  final bool isFirstSelected;
  final bool isDisable;
  final bool isMultiSelect;
  final Color? borderColor;
  final Color? containerColor;

  const CustomDropdown({
    super.key,
    required this.list,
    required this.itemLabel,
    required this.selectedIndex,
    this.selectedItem,
    this.containerColor,
    this.isValidatorEmpty = true,
    this.title,
    this.dBTitle,
    this.borderColor,
    this.isFirstSelected = false,
    this.isDisable = false,
    this.isMultiSelect = false,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  List<T> _currentSelectedItems = [];

  @override
  void initState() {
    super.initState();
    _syncSelectedItemFromWidget();
  }

  @override
  void didUpdateWidget(covariant CustomDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.list != widget.list ||
        oldWidget.selectedItem != widget.selectedItem ||
        oldWidget.isFirstSelected != widget.isFirstSelected) {
      _syncSelectedItemFromWidget();
    }
  }

  void _syncSelectedItemFromWidget() {
    if (widget.list.isEmpty) {
      _currentSelectedItems = [];
      return;
    }

    if (widget.selectedItem != null &&
        widget.selectedItem! >= 0 &&
        widget.selectedItem! < widget.list.length) {
      _currentSelectedItems = [widget.list[widget.selectedItem!]];
    } else if (widget.isFirstSelected) {
      _currentSelectedItems = [widget.list.first];
    } else {
      _currentSelectedItems = [];
    }
  }

  void _openBottomSheet(FormFieldState<List<T>> formState) {
    List<T> filteredList = List<T>.from(widget.list);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "Search...",
                      ),
                      onChanged: (value) {
                        setModalState(() {
                          filteredList = widget.list.where((item) {
                            return widget
                                .itemLabel(item)
                                .toLowerCase()
                                .contains(value.toLowerCase());
                          }).toList();
                        });
                      },
                    ),
                  ),

                  SizedBox(
                    height: 300,
                    child: ListView.builder(
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        final isSelected =
                        _currentSelectedItems.contains(item);

                        return ListTile(
                          title: Text(widget.itemLabel(item)),
                          trailing: isSelected
                              ? const Icon(Icons.check, color: AppColors.primary)
                              : null,
                          onTap: () {
                            setState(() {
                              if (!widget.isMultiSelect) {
                                _currentSelectedItems = [item];
                              } else {
                                if (isSelected) {
                                  _currentSelectedItems.remove(item);
                                } else {
                                  _currentSelectedItems.add(item);
                                }
                              }
                            });

                            final selectedIndexes = _currentSelectedItems
                                .map((e) => widget.list.indexOf(e))
                                .where((index) => index != -1)
                                .toList();

                            widget.selectedIndex(selectedIndexes);

                            formState.didChange(_currentSelectedItems);
                            formState.validate();

                            setModalState(() {});

                            if (!widget.isMultiSelect) {
                              Navigator.pop(context);
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FormField<List<T>>(
      initialValue: _currentSelectedItems,
      validator: widget.isValidatorEmpty
          ? (_) {
        if (_currentSelectedItems.isEmpty) {
          return "  يجب اختيار ${widget.dBTitle ?? ''} ";
        }
        return null;
      }
          : null,
      builder: (formState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.dBTitle != null) ...[
              BasicText(titleText: widget.dBTitle!),
              const SizedBox(height: 5),
            ],

            GestureDetector(
              onTap: widget.isDisable
                  ? null
                  : () {
                _openBottomSheet(formState);
              },
              child: Container(
                height: 50.h,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm.w),
                decoration: BoxDecoration(
                  color: widget.containerColor ?? theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppRadius.medium.r),
                  border: Border.all(
                    color: formState.hasError
                        ? theme.colorScheme.error
                        : (widget.borderColor ?? AppColors.border),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _currentSelectedItems.isEmpty
                            ? (widget.title ?? "")
                            : _currentSelectedItems
                            .map((e) => widget.itemLabel(e))
                            .join(", "),
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),

            if (formState.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  formState.errorText!,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
