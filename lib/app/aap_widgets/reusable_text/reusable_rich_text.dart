// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ReusableRichText extends StatelessWidget {
  const ReusableRichText({
    super.key,
    this.text,
    this.richData,
    this.children,
    this.padding,
    this.textAlign = TextAlign.start,
  });
  final List<RichTextModel>? richData;
  final List<String>? text;
  final List<InlineSpan>? children;
  final EdgeInsetsGeometry? padding;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) => Padding(
        padding: padding ?? EdgeInsets.only(),
        child: RichText(
          textAlign: textAlign,
          text: TextSpan(
            children: richData
                ?.asMap()
                .map(
                  (key, value) => MapEntry(
                    key,
                    TextSpan(
                        recognizer: value.recognizer,
                        text: value.text,
                        style: TextStyle(
                            decoration: value.decoration,
                            color: value.textColor,
                            fontFamily: value.fontFamily ?? AppFont.poppins,
                            fontSize: value.fontSize ?? 14.sp,
                            fontWeight: value.fontWeight,
                            letterSpacing: value.letterSpacing),
                        children: children),
                  ),
                )
                .values
                .toList(),
          ),
        ),
      );
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IterableProperty<String>('text', text));
  }
}

class RichTextModel {
  final String? text;
  final Color? textColor;
  final double? letterSpacing;
  final TextDecoration? decoration;
  final double? fontSize;
  final FontWeight? fontWeight;
  final List<InlineSpan>? children;
  final GestureRecognizer? recognizer;
  final String? fontFamily;

  RichTextModel({
    this.text,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    this.children,
    this.recognizer,
    this.decoration,
    this.fontFamily,
  });
}
