import 'package:flutter/cupertino.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusablebackButton extends HookWidget {
  ReusablebackButton({
    this.onPress,
    this.icon,
    this.width,
    this.height,
    this.borderRadius,
    this.iconSize,
    this.iconColor,
    this.backgroundColor,
  });
  final VoidCallback? onPress;
  final IconData? icon;
  final double? width;
  final double? height;
  final double? iconSize;
  final Color? iconColor;
  final Color? backgroundColor;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return GestureDetector(
      onTap: () {
        if (onPress != null) {
          onPress!();
        } else {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(AppRouteName.defaultRoute);
          }
        }
      },
      child: Container(
        width: width ?? (tablet.value ? 38.w : 34.w),
        height: height ?? (tablet.value ? 38.w : 34.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColor.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon ?? CupertinoIcons.arrow_left,
          color: iconColor ?? AppColor.black,
          size: iconSize ?? (tablet.value ? 30.sp : 26.sp),
        ),
      ),
    );
  }
}
