import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';

class ThreeDViewButton extends HookWidget {
  final OrderProduct productItem;
  final double? width;
  final double? height;
  final double? size;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool? enableShadow;
  const ThreeDViewButton({
    super.key,
    required this.productItem,
    this.width,
    this.height,
    this.size,
    this.backgroundColor,
    this.iconColor,
    this.enableShadow = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(AppRouteName.product3DViewPage, extra: productItem);
      },
      child: Container(
        width: width,
        height: height ?? double.maxFinite,
        decoration: BoxDecoration(
          // color: Color(0xffe8e6ea),
          color: backgroundColor ?? AppColor.pinkButton.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: (enableShadow ?? false)
              ? [
                  BoxShadow(
                    color: AppColor.pinkButton.withValues(alpha: 0.5),
                    spreadRadius: 1.r,
                    blurRadius: 14.r,
                    offset: Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Icon(
          MaterialCommunityIcons.rotate_3d,
          color: iconColor ?? AppColor.white,
          size: size ?? 32.sp,
        ),
      ),
    );
  }
}
