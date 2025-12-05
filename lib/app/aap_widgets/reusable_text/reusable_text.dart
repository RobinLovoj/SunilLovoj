import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';

import 'package:lovoj/app/app_font/app_font.dart';

class ReusableText extends HookWidget {
  final double? fontSize;
  final String? text;
  final String? fontFamily;
  final TextAlign? textAlign;
  final Color? color;
  final TextStyle? textStyle;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final double? lineHight;
  final double? textScaleFactor;
  final int? maxLines;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  const ReusableText({
    super.key,
    this.fontSize,
    required this.text,
    this.fontFamily,
    this.textAlign,
    this.color,
    this.textStyle,
    this.overflow,
    this.fontWeight,
    this.lineHight,
    this.textScaleFactor = 1.0,
    this.maxLines,
    this.textDecoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
  });

  @override
  Widget build(BuildContext context) {
    final _defaultTextStyle = useMemoized(
        () => TextStyle(
              fontFamily: fontFamily ?? AppFont.poppins,
              color: color ?? AppColor.black,
              fontSize: fontSize ?? 14.sp,
              height: lineHight,
              fontWeight: fontWeight ?? FontWeight.w600,
              decoration: textDecoration,
              decorationColor: decorationColor,
              decorationStyle: decorationStyle,
              decorationThickness: decorationThickness,
            ),
        [textStyle, color, fontSize, fontSize, fontWeight, fontFamily]);
    return Text(
      text ?? '',
      textAlign: textAlign,
      textScaler: TextScaler.linear(textScaleFactor ?? 1.0),
      overflow: overflow ?? TextOverflow.ellipsis,
      softWrap: true,
      maxLines: maxLines,
      style: _defaultTextStyle.merge(textStyle),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DoubleProperty('fontSize', fontSize))
      ..add(StringProperty('text', text))
      ..add(StringProperty('fontFamily', fontFamily))
      ..add(EnumProperty<TextAlign?>('textAlign', textAlign))
      ..add(ColorProperty('color', color))
      ..add(EnumProperty<TextOverflow?>('overflow', overflow))
      ..add(DiagnosticsProperty<FontWeight?>('fontWeight', fontWeight));
  }
}
