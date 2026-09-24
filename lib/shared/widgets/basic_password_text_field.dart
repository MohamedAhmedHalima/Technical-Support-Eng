import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/core/theme/app_radius.dart';
import 'package:environment/shared/widgets/basic_text.dart';

class BasicPasswordField extends StatefulWidget {
  final String? title;
  final String? hintTitle;
  final double? textSize;
  final Color? titleColor;
  final Color? borderColor;
  final double? borderRadius;
  final bool readOnly;
  final GestureTapCallback? ontap;
  final ValueChanged<String>? onchange;
  final String? Function(String?)? validation;
  final TextEditingController? textEditingController;

  const BasicPasswordField({
    super.key,
    this.title,
    this.hintTitle,
    this.textSize,
    this.titleColor,
    this.borderColor,
    this.borderRadius,
    this.readOnly = false,
    this.ontap,
    this.onchange,
    this.validation,
    required this.textEditingController,
  });

  @override
  State<BasicPasswordField> createState() => _BasicPasswordFieldState();
}

class _BasicPasswordFieldState extends State<BasicPasswordField> {
  bool _isObscure = true;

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
        TextFormField(
          controller: widget.textEditingController,
          obscureText: _isObscure,
          readOnly: widget.readOnly,
          onTap: widget.ontap,
          onChanged: widget.onchange,
          validator: widget.validation,
          textAlignVertical: TextAlignVertical.bottom,
          style: textStyle,
          decoration: InputDecoration(
            focusedBorder: _border(
              fallbackColor: theme.colorScheme.primary,
              width: 2,
            ),
            enabledBorder: _border(fallbackColor: AppColors.border),
            border: _border(fallbackColor: AppColors.border),
            hintText: widget.hintTitle?.tr(),
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              splashRadius: 20,
              icon: Icon(
                _isObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20.r,
              ),
              onPressed: () => setState(() => _isObscure = !_isObscure),
            ),
          ),
        ),
        SizedBox(height: 5.h),
      ],
    );
  }
}
