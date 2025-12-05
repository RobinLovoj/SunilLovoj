import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class ReusableCloseIcon extends HookWidget {
  final Color? iconColor;
  final Color? backgroundColor;
  final IconData? icon;

  final double? size;
  final VoidCallback? onTap;

  const ReusableCloseIcon({
    super.key,
    this.size,
    this.onTap,
    this.icon,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor ?? AppColor.white,
          ),
          child: Icon(
            icon ?? AntDesign.closecircle,
            size: size ?? 24.sp,
            color: iconColor ?? AppColor.pinkButton,
          ),
        ));
  }
}
