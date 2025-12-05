import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableAppBar extends HookWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? subtitle;
  final Widget? leading;
  final bool? centerTitle;
  final VoidCallback? onPressed;
  final List<Widget>? actions;
  final Color? backGroundColor;
  final double? leadingWidth;
  final EdgeInsetsGeometry? padding;
  final Color? shadowColor;
  final double? leadingSpace;
  final TextStyle? titleStyle;

  const ReusableAppBar({
    Key? key,
    this.title,
    this.subtitle,
    this.leading,
    this.onPressed,
    this.actions,
    this.centerTitle,
    this.backGroundColor,
    this.leadingWidth,
    this.padding,
    this.shadowColor,
    this.leadingSpace,
    this.titleStyle,
  });
  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 0.w),
      decoration: BoxDecoration(
        color: backGroundColor ?? AppColor.appBarWhiteColor,
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? Colors.transparent,
            spreadRadius: 0,
            blurRadius: 4,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: PreferredSize(
        preferredSize: Size.fromHeight(60.h),
        child: AppBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(ScreenUtil().setWidth(40)),
            ),
          ),
          leading: InkWell(
            onTap: onPressed,
            child: Row(
              children: [
                SizedBox(
                  width: leadingSpace ?? (tablet.value ? 16.w : 14.w),
                ),
                leading ?? SizedBox()
              ],
            ),
          ),
          automaticallyImplyLeading: false,
          leadingWidth: leadingWidth ?? 54.w,
          backgroundColor: backGroundColor ?? AppColor.appBarWhiteColor,
          elevation: 0,
          title: title,
          titleTextStyle: titleStyle,
          centerTitle: centerTitle ?? true,
          actions: actions,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(ScreenUtil().setHeight(50));
}
