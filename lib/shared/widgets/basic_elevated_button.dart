import 'package:environment/shared/widgets/basic_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_radius.dart';
import '../../core/theme/app_typography.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BasicElevatedButton extends StatelessWidget {
  const BasicElevatedButton({
    super.key,
    required this.onTap,
    this.buttonText,
    this.textStyle,
    this.color,
    this.icons,
    this.iconsColor,
    this.height,
    this.fontSize,
    this.iconSize,
    this.radius,
    this.textColor,
    this.borderColor,
    this.asset,
    this.width,
  });

  final VoidCallback? onTap;
  final String? buttonText;
  final String? asset;
  final TextStyle? textStyle;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final Color? iconsColor;
  final double? width;
  final double? height;
  final double? iconSize;
  final double? fontSize;
  final double? radius;
  final IconData? icons;

  @override
  Widget build(BuildContext context) {
    final themeButtonStyle = Theme.of(context).elevatedButtonTheme.style;
    final foregroundColor =
        textColor ?? themeButtonStyle?.foregroundColor?.resolve({});
    final needsCustomShape = radius != null || borderColor != null;

    final customStyle = ButtonStyle(
      backgroundColor: color == null ? null : WidgetStatePropertyAll(color),
      foregroundColor: textColor == null
          ? null
          : WidgetStatePropertyAll(textColor),
      shape: needsCustomShape
          ? WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            (radius ?? AppRadius.medium).r,
          ),
          side: borderColor == null
              ? BorderSide.none
              : BorderSide(color: borderColor!),
        ),
      )
          : null,
    );

    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      height: height??48.h,
      child: ElevatedButton(
          onPressed: onTap,
          style: customStyle,
          child:Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if(icons != null)
                Icon(
                  icons,
                  color: iconsColor ?? foregroundColor,
                  size: iconSize ?? 20.r,
                ),
              if(buttonText != null&&icons != null)
                SizedBox(width: 5.w,),

              if(buttonText != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BasicText(
                      titleText: buttonText!,
                      type: AppTextType.button,
                      style: textStyle,
                      fontSize: fontSize,
                      color: foregroundColor,
                    ),
                    if (asset != null) ...[
                      SizedBox(width: 8.w),
                      SvgPicture.asset(asset!, height: 23.h, width: 15.w),
                    ],
                  ],
                ),
            ],
          )
      ),
    );
  }
}
