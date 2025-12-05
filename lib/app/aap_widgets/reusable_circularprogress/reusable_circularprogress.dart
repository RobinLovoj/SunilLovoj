import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class ReusableCircularProgress {
  static Widget circularProgressIndicator({Color? color}) => RepaintBoundary(
        child: CircularProgressIndicator(color: color ?? AppColor.pinkButton),
      );
  static Widget dotProgressIndicator({Color? leftColor, Color? rightColor, double? size}) => RepaintBoundary(
        child: LoadingAnimationWidget.twistingDots(
          leftDotColor: leftColor ?? AppColor.black,
          rightDotColor: rightColor ?? AppColor.pinkButton,
          size: size ?? 35.w,
        ),
      );

  static Widget loadMoreIndicator({Color? color, double? size}) => RepaintBoundary(
        child: LoadingAnimationWidget.progressiveDots(color: color ?? AppColor.pinkButton, size: size ?? 48.sp),
      );
}
