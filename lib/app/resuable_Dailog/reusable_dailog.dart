import 'dart:ui';

import 'package:flutter/material.dart';

class ReusableDailog {
  final BuildContext context;
  final bool barrierDismiss;
  final Color? barrierColor;
  final Widget? alertContent;
  final Widget? alertTitle;
  final List<Widget>? alertActions;
  final EdgeInsets? contentPadding;
  final EdgeInsets? titlePadding;
  final double elevation;
  final Color? backGroundCOlor;
  final double? borderRadius;
  final Widget? child;

  ReusableDailog({
    required this.context,
    this.barrierDismiss = true,
    this.barrierColor,
    this.alertContent,
    this.alertTitle,
    this.alertActions,
    this.contentPadding,
    this.titlePadding,
    this.elevation = 0.0,
    this.backGroundCOlor,
    this.child,
    this.borderRadius = 12.0,
  });

  Future<T?> alert<T>() async {
    return await showDialog<T>(
      context: context,
      barrierDismissible: barrierDismiss,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.7),
      useRootNavigator: true,
      useSafeArea: true,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AlertDialog(
            elevation: elevation,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
            ),
            backgroundColor: backGroundCOlor ?? Colors.white,
            contentPadding: contentPadding ?? const EdgeInsets.all(12.0),
            titlePadding: titlePadding ?? const EdgeInsets.all(12.0),
            title: alertTitle,
            content: alertContent ?? Container(),
            actions: alertActions ?? [],
          ),
        );
      },
    );
  }

  Future<T?> simple<T>() async {
    return await showDialog<T>(
      context: context,
      barrierDismissible: barrierDismiss,
      barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.7),
      useRootNavigator: true,
      useSafeArea: true,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Dialog(
            backgroundColor: backGroundCOlor ?? Colors.white,
            elevation: elevation,
            insetPadding: contentPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
            ),
            child: child ?? Container(),
          ),
        );
      },
    );
  }
}
