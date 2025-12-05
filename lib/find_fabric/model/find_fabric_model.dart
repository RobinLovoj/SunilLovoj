import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class FindFabricFilterListModel {
  String? title;
  Widget? leading;
  double? fontSize;
  Widget? trailing;
  bool? isChecked;
  FontWeight? fontWeight;
  FindFabricFilterListModel({
    this.title,
    Widget? trailing,
    double? fontSize,
    Widget? leading,
    this.isChecked = false,
    FontWeight? fontWeight,
  })  : trailing = trailing = Icon(
          Icons.arrow_forward,
          color: AppColor.pinkButton,
        ),
        leading = leading = Icon(
          Icons.check,
          color: AppColor.black,
        ),
        fontSize = fontSize = 16.sp,
        fontWeight = fontWeight = FontWeight.w600;
}
