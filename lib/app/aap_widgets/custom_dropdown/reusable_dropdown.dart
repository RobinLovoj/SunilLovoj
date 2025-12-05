// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_font/app_font.dart';

import '../../app_color/app_color.dart';

@immutable
class ReusableDropdown extends StatelessWidget {
  const ReusableDropdown({
    super.key,
    required this.items,
    this.hintText,
    this.labelText,
    this.obscureText,
    this.color,
    this.borderWidth,
    this.boderRadius,
    this.width,
    this.hight,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor,
    this.hintColor,
    this.inputType,
    this.border,
    this.onChanged,
    this.boderWidth,
    this.value,
    this.onTap,
    this.validator,
    this.fontSize,
    this.hint,
    this.focusedBorderColor,
    this.contentPadding,
    this.hintStyle,
    this.isSuffixConstraints = false,
  });
  final List<DropdownMenuItem<String>>? items;
  final String? hintText;
  final String? labelText;
  final bool? obscureText;
  final Color? color;
  final double? borderWidth;
  final double? boderRadius;
  final double? width;
  final double? hight;
  final Widget? prefixIcon;
  final double? fontSize;
  final Widget? suffixIcon;
  final Color? fillColor;
  final Color? hintColor;
  final TextInputType? inputType;
  final InputBorder? border;
  final Widget? hint;
  final Color? focusedBorderColor;
  final EdgeInsets? contentPadding;
  final TextStyle? hintStyle;
  final bool isSuffixConstraints;

  final void Function(String? value)? onChanged;
  final double? boderWidth;
  final String? value;
  final void Function()? onTap;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) => SizedBox(
        // height: 48.0.h,
        width: width,
        child: DropdownButtonFormField<String>(
          value: value,
          validator: validator,
          style: TextStyle(
            fontFamily: AppFont.roboto,
            color: color ?? Colors.black,
            fontSize: fontSize ?? 14.sp,
            fontWeight: FontWeight.w600,
          ),
          items: items,
          onChanged: onChanged,
          icon: const Visibility(
              visible: false, child: Icon(Icons.arrow_downward)),
          decoration: InputDecoration(
            labelText: labelText,
            border: border,
            fillColor: fillColor ?? const Color(0XFFFFFFFF),
            filled: true,
            prefixIcon: prefixIcon,
            hintStyle: hintStyle ??
                TextStyle(
                  fontFamily: AppFont.roboto,
                  color: hintColor ?? Colors.black,
                  fontSize: fontSize ?? 14.sp,
                  fontWeight: FontWeight.w600,
                ),
            suffixIcon: suffixIcon,
            suffixIconConstraints: isSuffixConstraints
                ? BoxConstraints(
                    maxWidth: 36.w,
                    maxHeight: 36.h,
                    minWidth: 12.w,
                    minHeight: 12.h)
                : null,
            contentPadding: contentPadding ??
                EdgeInsets.only(
                  top: hight ?? 16.h,
                  left: width ?? 12.w,
                ),
            hintText: hintText,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(boderRadius ?? 5),
              borderSide: BorderSide(
                width: borderWidth ?? 0.89,
                color: focusedBorderColor ?? AppColor.pinkAuthBackground,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(boderRadius ?? 5),
              borderSide: BorderSide(
                width: borderWidth ?? 0.89,
                color: color ?? AppColor.pinkAuthBackground,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(boderRadius ?? 5),
              borderSide: BorderSide(
                width: borderWidth ?? 0.89,
                color: color ?? AppColor.pinkAuthBackground,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(boderRadius ?? 5),
              borderSide: BorderSide(
                width: borderWidth ?? 0.89,
                color: color ?? AppColor.pinkAuthBackground,
              ),
            ),
          ),
          isExpanded: true,
        ),
      );
}
