import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:toastification/toastification.dart';

class ReusableSnackbar {
  final VoidCallback? onPressed;
  final Duration? snackBarDuration;
  final String message;
  final bool isError;
  final bool isDefault;
  final String? label;
  final Color? textColor;
  final Color? backgroundColor;
  final bool showCloseIcon;
  final double? borderRadius;
  final EdgeInsets? margin;
  final bool showProgressBar;
  final Alignment? alignment;
  ReusableSnackbar({
    this.onPressed,
    this.snackBarDuration,
    required this.message,
    this.isError = false,
    this.isDefault = true,
    this.label,
    this.textColor,
    this.backgroundColor,
    this.showCloseIcon = false,
    this.borderRadius,
    this.margin,
    this.showProgressBar = true,
    this.alignment,
  });

  void showSnackMessage() {
    try {
      toastification.dismissAll();
    } catch (e) {
      debugPrint("${e}");
    }
    final navigatorKey = sl<NavigationService>().navigatorKey;
    if (navigatorKey.currentContext == null) {
      debugPrint("Context not Found for Snackbar");
      return;
    }
    final color = backgroundColor ??
        (isDefault
            ? Colors.yellow
            : isError
                ? const Color(0xffff3333)
                : const Color(0xff22bb33));

    toastification.show(
      context: navigatorKey.currentContext,
      type: _getToastType(),
      style: ToastificationStyle.minimal,
      progressBarTheme: ProgressIndicatorThemeData(
        color: color,
        linearTrackColor: Colors.grey.withAlpha(60),
        linearMinHeight: 2.h,
      ),
      autoCloseDuration: snackBarDuration ?? const Duration(seconds: 2),
      title: ReusableText(
        text: label ?? _getDefaultLabel(),
        color: textColor ?? AppColor.greyText,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
      ),
      description: ReusableText(
        text: message,
        color: textColor ?? AppColor.greyText,
        fontSize: 12.sp,
        maxLines: 4,
        fontWeight: FontWeight.w400,
      ),
      alignment: alignment ?? Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 700),
      animationBuilder: (context, animation, alignment, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.bounceInOut,
          )),
          child: child,
        );
      },
      icon: Icon(
        _getIcon(),
        color: color,
        size: 24.sp,
      ),
      showIcon: true,
      primaryColor: color,
      padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h),
      margin: margin ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          blurRadius: 16.r,
          offset: const Offset(0, 4),
          spreadRadius: 0,
        )
      ],
      showProgressBar: showProgressBar,
      closeButtonShowType: showCloseIcon ? CloseButtonShowType.always : CloseButtonShowType.none,
      closeOnClick: true,
      pauseOnHover: false,
      dragToClose: true,
      applyBlurEffect: false,
    );
  }

  ToastificationType _getToastType() {
    if (isDefault) return ToastificationType.info;
    if (isError) return ToastificationType.error;
    return ToastificationType.success;
  }

  String _getDefaultLabel() {
    if (isDefault) return 'Heads up!';
    if (isError) return 'Uh-oh!';
    return 'Hurray!';
  }

  IconData _getIcon() {
    if (isDefault) return Feather.info;
    if (isError) return MaterialIcons.error_outline;
    return Feather.check_circle;
  }
}
