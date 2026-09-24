import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:environment/core/theme/app_typography.dart';

class BasicText extends StatelessWidget {
  final String titleText;
  final double? fontSize;
  final int? maxLines;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final String? fontFamily;
  final bool needUnderLine;
  final TextStyle? style;
  final TextOverflow? overflow;
  final AppTextType type;

  const BasicText({
    super.key,
    required this.titleText,
    this.fontSize,
    this.style,
    this.overflow,
    this.fontFamily,
    this.textAlign,
    this.maxLines,
    this.needUnderLine = false,
    this.fontWeight,
    this.color,
    this.type = AppTextType.body,
  });

  TextStyle _styleForType(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return switch (type) {
          AppTextType.display => textTheme.displaySmall,
          AppTextType.pageTitle => textTheme.headlineMedium,
          AppTextType.sectionTitle => textTheme.titleLarge,
          AppTextType.cardTitle => textTheme.titleMedium,
          AppTextType.body => textTheme.bodyMedium,
          AppTextType.bodySmall => textTheme.bodySmall,
          AppTextType.button => textTheme.labelLarge,
          AppTextType.caption => textTheme.labelSmall,
        } ??
        const TextStyle();
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? _styleForType(context);

    return Text(
      textAlign: textAlign ?? TextAlign.start,
      titleText.tr(),
      overflow: overflow ?? TextOverflow.ellipsis,
      maxLines: maxLines,
      style: baseStyle.copyWith(
        fontFamily: fontFamily,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        decoration: needUnderLine ? TextDecoration.underline : null,
      ),
    );
  }
}
