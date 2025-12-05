import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class LTRTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final bool? readOnly;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final bool? isLabelExcluded;
  final String? excludedLabelText;
  final TextStyle? excludedLabelStyle;
  final double? boderRadius;
  final Color? focusedBorderColor;
  final Color? enableBorderColor;
  final Color? hintColor;
  final double? borderWidth;
  final InputBorder? border;

  const LTRTextField({
    Key? key,
    required this.controller,
    this.hintText,
    this.readOnly,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType,
    this.isLabelExcluded,
    this.excludedLabelText,
    this.excludedLabelStyle,
    this.boderRadius,
    this.focusedBorderColor,
    this.enableBorderColor,
    this.hintColor,
    this.borderWidth,
    this.border,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ReusableTextField(
        controller: controller,
        hintText: hintText,
        readOnly: readOnly,
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        validator: validator,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        keyboard: keyboardType,
        isLabelExcluded: isLabelExcluded,
        excludedLabelText: excludedLabelText,
        excludedLabelStyle: excludedLabelStyle,
        boderRadius: boderRadius,
        focusedBorderColor: focusedBorderColor,
        enableBorderColor: enableBorderColor,
        hintColor: hintColor,
        borderWidth: borderWidth,
        border: border,
        textStyle: TextStyle(
          fontSize: 14.sp,
          color: Colors.black,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
          height: 1.2,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        textAlign: TextAlign.left,
        // textDirection: TextDirection.ltr,
      ),
    );
  }
} 