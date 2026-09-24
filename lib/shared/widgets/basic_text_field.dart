import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import 'basic_text.dart';

class BasicTextField extends StatefulWidget {
  final String? title;
  final String? hintTitle;
  final String? counterText;
  final bool titleInCenter;
  final bool counterTextNoMin;
  final TextInputType? keyboardType;
  final bool readOnly;
  final double? borderRadius;
  final TextInputAction? textInputAction;
  final double? textSize;
  final int? maxLines;
  final int? maxLength;
  final int? minLines;
  final double? heightInBottom;
  final double? heightTextForm;
  final double? widthTextForm;
  final Color? fillColor;
  final Color? borderColor;
  final Color? titleColor;
  final Color? colorIcon;
  final String? initialValue;
  final Color? hintColor;
  final IconData? icon;
  final TextAlign? textAlign;
  final GestureTapCallback? onTap;
  final ValueChanged<String>? onchange;
  final String? Function(String?)? validation;
  final void Function(String?)? onSaved;
  final TextEditingController? textEditingController;
  final GlobalKey<FormState>? formKey;

  const BasicTextField({
    super.key,
    this.titleInCenter = false,
    this.readOnly = false,
    this.counterTextNoMin = false,
    this.textAlign,
    this.initialValue,
    this.title,
    this.maxLines = 1,
    this.minLines = 1,
    this.maxLength,
    this.onTap,
    this.onSaved,
    this.heightInBottom,
    this.textInputAction,
    this.textSize,
    this.icon,
    this.titleColor,
    this.counterText,
    this.onchange,
    this.borderColor,
    this.heightTextForm,
    this.widthTextForm,
    this.validation,
    this.colorIcon,
    this.hintColor,
    this.fillColor,
    this.borderRadius,
    this.hintTitle,
    this.keyboardType,
    this.textEditingController,
    this.formKey,
  });

  @override
  State<BasicTextField> createState() => _BasicTextFieldState();
}

class _BasicTextFieldState extends State<BasicTextField> {
  OutlineInputBorder? _border({
    required Color fallbackColor,
    double width = 1,
  }) {
    if (widget.borderColor == null && widget.borderRadius == null) {
      return null;
    }
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(
        (widget.borderRadius ?? AppRadius.medium).r,
      ),
      borderSide: BorderSide(
        color: widget.borderColor ?? fallbackColor,
        width: width,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = theme.textTheme.bodyMedium?.copyWith(
      fontSize: widget.textSize,
      color: widget.titleColor,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
            child: BasicText(
              titleText: widget.title!,
              color: widget.titleColor,
              fontWeight: FontWeight.w400,
              fontSize: widget.textSize,
            ),
          ),
        SizedBox(
          width: widget.widthTextForm,
          child: TextFormField(
            initialValue: widget.initialValue,
            maxLength: widget.maxLength,
            maxLines: widget.maxLines,
            minLines: widget.minLines,
            textInputAction: widget.textInputAction,
            onTap: widget.onTap,
            readOnly: widget.readOnly,
            textAlignVertical: TextAlignVertical.bottom,
            onChanged: widget.onchange,
            decoration: InputDecoration(
              focusedBorder: _border(
                fallbackColor: theme.colorScheme.primary,
                width: 2,
              ),
              enabledBorder: _border(fallbackColor: AppColors.border),
              border: _border(fallbackColor: AppColors.border),
              counterStyle: theme.textTheme.labelSmall?.copyWith(
                height: double.minPositive,
                fontWeight: FontWeight.w700,
                color: widget.titleColor,
              ),
              counterText: widget.counterText,
              alignLabelWithHint: true,
              suffixIcon: widget.icon == null
                  ? null
                  : Icon(widget.icon, color: widget.colorIcon),
              fillColor: widget.fillColor,
              hintStyle: widget.hintColor == null
                  ? null
                  : theme.textTheme.bodyMedium?.copyWith(
                      color: widget.hintColor,
                    ),
              hintText: widget.hintTitle?.tr(),
            ),
            validator: (value) {
              if (widget.validation != null) {
                final result = widget.validation!(value);
                if (result != null) return result;
              }
              if (widget.counterTextNoMin && widget.maxLength != null) {
                final text = value?.trim() ?? '';
                if (text.isNotEmpty && text.length != widget.maxLength) {
                  final isNumber =
                      widget.keyboardType == TextInputType.number ||
                      widget.keyboardType == TextInputType.phone;
                  return isNumber
                      ? 'ÙŠØ¬Ø¨ Ø¥Ø¯Ø®Ø§Ù„ ${widget.maxLength} Ø±Ù‚Ù…Ù‹Ø§'
                      : 'ÙŠØ¬Ø¨ Ø¥Ø¯Ø®Ø§Ù„ ${widget.maxLength} Ø­Ø±ÙÙ‹Ø§';
                }
              }
              return null;
            },
            style: textStyle,
            onSaved: widget.onSaved,
            key: widget.formKey,
            textAlign: widget.textAlign ?? TextAlign.start,
            controller: widget.textEditingController,
            keyboardType: widget.keyboardType,
          ),
        ),
        SizedBox(height: widget.heightInBottom ?? 5.h),
      ],
    );
  }
}
