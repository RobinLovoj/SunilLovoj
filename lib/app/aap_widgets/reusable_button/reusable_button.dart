// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class ReusableButton extends StatelessWidget {
  final bool? isPrefixVertical;
  final double borderRadius;
  final double? hight;
  final double? width;
  final double? fontSize;
  final EdgeInsets? margin;
  final FontWeight? fontWeight;
  final TextOverflow? overflow;
  final TextStyle? style;
  final String? fontFamily;
  final double? boderWidth;
  final double? blurRadius;
  final double? spreadRadius;
  final ButtonStyle? buttonStyle;
  final Offset? shadowOffset;
  final bool? isLoading;
  final Color? borderSideColor;
  final Color? boxShadowColor;
  final bool isBoxDecoration;
  final Color? textColor;
  final Widget? prefixIcon;
  final AlignmentGeometry? alignment;
  final Color? buttonBackgroundColor;
  final BorderRadiusGeometry? customBorderRadius;
  final WidgetStateProperty<double?>? elevation;
  final WidgetStateProperty<Color?>? shadowColor;
  final Widget? suffixIcon;
  final Color? loadingColorLeftDot;
  final Color? loadingColorRightDot;
  final double? loadersize;
  const ReusableButton({
    super.key,
    this.isPrefixVertical = false,
    this.borderRadius = 15,
    this.hight,
    this.width,
    this.fontSize,
    this.margin,
    this.fontWeight,
    this.overflow,
    this.style,
    this.fontFamily,
    this.boderWidth = 1.0,
    this.blurRadius = 50,
    this.spreadRadius,
    this.buttonStyle,
    this.shadowOffset,
    this.isLoading,
    this.borderSideColor,
    this.boxShadowColor,
    this.isBoxDecoration = false,
    this.textColor,
    this.prefixIcon,
    this.alignment,
    this.buttonBackgroundColor,
    this.customBorderRadius,
    this.elevation,
    this.shadowColor,
    this.suffixIcon,
    this.loadingColorLeftDot,
    this.loadingColorRightDot,
    this.loadersize,
    required this.onPressed,
    this.text,
  });
  final void Function()? onPressed;
  final String? text;
  @override
  Widget build(BuildContext context) => Container(
        width: width ?? 295.w,
        height: hight ?? 53.h,
        margin: margin ?? EdgeInsets.zero,
        decoration: isBoxDecoration
            ? BoxDecoration(boxShadow: [
                BoxShadow(
                  color: boxShadowColor ?? Colors.transparent,
                  offset: shadowOffset ?? Offset(0, 4),
                  blurRadius: blurRadius ?? 40,
                  spreadRadius: spreadRadius ?? 1,
                )
              ])
            : null,
        child: ClipRRect(
          borderRadius: customBorderRadius ?? BorderRadius.circular(borderRadius),
          child: Material(
            color: buttonBackgroundColor ?? AppColor.pinkButton,
            shape: RoundedRectangleBorder(
              borderRadius: customBorderRadius ?? BorderRadius.circular(borderRadius),
              side: BorderSide(width: boderWidth ?? 1.w, color: borderSideColor ?? Colors.transparent),
            ),
            animationDuration: Duration(milliseconds: 300),
            child: InkWell(
              splashColor: Colors.grey[400],
              onTap: (isLoading ?? false)
                  ? null
                  : () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      if (onPressed != null) {
                        onPressed!();
                      }
                    },
              child: Ink(
                  child: Center(
                child: (isLoading ?? false)
                    ? ReusableCircularProgress.dotProgressIndicator(
                        leftColor: loadingColorLeftDot ?? (((buttonBackgroundColor ?? AppColor.pinkButton) == AppColor.pinkButton) ? AppColor.white : AppColor.pinkButton),
                        rightColor: loadingColorRightDot ?? (((buttonBackgroundColor ?? AppColor.pinkButton) == AppColor.pinkButton) ? AppColor.white : AppColor.black),
                        size: loadersize ?? 35.w,
                      )
                    : isPrefixVertical == true
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              prefixIcon ?? SizedBox.shrink(),
                              ReusableText(
                                fontFamily: fontFamily,
                                text: text,
                                color: textColor ?? AppColor.whiteText,
                                fontSize: fontSize ?? 18.sp,
                                overflow: overflow,
                              ),
                              suffixIcon ?? SizedBox.shrink(),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              prefixIcon ?? SizedBox.shrink(),
                              ReusableText(
                                fontFamily: fontFamily,
                                text: text,
                                color: textColor ?? AppColor.whiteText,
                                fontSize: fontSize ?? 18.sp,
                                overflow: overflow,
                              ),
                              suffixIcon ?? SizedBox.shrink(),
                            ],
                          ),
              )),
            ),
          ),
        ),
      );
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ObjectFlagProperty<void Function()?>.has('onPressed', onPressed));
  }
}
