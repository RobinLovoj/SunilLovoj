// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class AnimatedSwitch extends HookWidget {
  AnimatedSwitch({
    Key? key,
    this.positiveText,
    this.negativeText,
    this.positiveColor,
    this.negativeColor,
    this.toggleWidth,
    this.onToggle,
    this.switchWidth,
    this.switchHeight,
    this.value,
  });
  final String? positiveText;
  final String? negativeText;
  final Color? positiveColor;
  final Color? negativeColor;
  final double? toggleWidth;
  final Function(bool isOn)? onToggle;
  final double? switchWidth;
  final double? switchHeight;
  final bool? value;

  @override
  Widget build(BuildContext context) {
    var _isOn = useState<bool>(false);
    useEffect(() {
      if (value != null) {
        _isOn.value = value ?? false;
      }
      return () {};
    }, [value, _isOn.value]);
    return Container(
      width: switchWidth ?? 100.w,
      height: switchHeight ?? 42.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        border: Border.all(
          width: 1.w,
          color: Colors.black.withAlpha(30),
        ),
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: Duration(milliseconds: 300),
            left: _isOn.value ? 0 : 48.w,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: toggleWidth ?? 50.w,
              height: switchHeight ?? 40.h,
              decoration: BoxDecoration(
                color: _isOn.value ? (positiveColor ?? Colors.green) : (negativeColor ?? Colors.black),
                borderRadius: BorderRadius.circular(
                  10.w,
                ),
              ),
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  _isOn.value = true;
                  _isOn.notifyListeners();
                  if (onToggle != null) {
                    onToggle!(_isOn.value);
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  width: (toggleWidth ?? 50.w) - 2.w,
                  height: switchHeight ?? 45.h,
                  color: Colors.transparent,
                  child: ReusableText(
                    text: positiveText ?? "On",
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    color: _isOn.value == true ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _isOn.value = false;
                  _isOn.notifyListeners();
                  if (onToggle != null) {
                    onToggle!(_isOn.value);
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  width: (toggleWidth ?? 50.w) - 2.w,
                  height: switchHeight ?? 45.h,
                  color: Colors.transparent,
                  child: ReusableText(
                    text: negativeText ?? "Off",
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    color: _isOn.value == false ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class ResuableSwitch extends HookWidget {
  final bool isActive;
  final bool showIcon;
  final double? width;
  final double? height;
  final double? thumbWidth;
  final double? thumbHeight;
  final double? radius;
  final Widget? activeWidget;
  final Widget? inactiveWidget;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final Color? shadowColor;
  final Color? borderColor;
  final double? borderWidth;
  final Function(bool value) onChanged;

  const ResuableSwitch({
    required this.isActive,
    this.showIcon = false,
    this.width,
    this.height,
    this.thumbWidth,
    this.thumbHeight,
    this.radius,
    this.activeWidget,
    this.inactiveWidget,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.shadowColor,
    this.borderColor,
    this.borderWidth,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final animationDuration = Duration(milliseconds: 500);
    var isEnabled = useState<bool>(isActive);
    useEffect(() {
      isEnabled.value = isActive;
      return () {};
    }, [isActive]);
    return GestureDetector(
      onTap: () {
        isEnabled.value = !isEnabled.value;
        isEnabled.notifyListeners;
        onChanged(isEnabled.value);
      },
      child: AnimatedContainer(
        height: height ?? 40.h,
        width: width ?? 70.w,
        duration: animationDuration,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius ?? 30.r),
          color: isEnabled.value ? (activeColor ?? Color(0xff565671)) : (inactiveColor ?? Color(0xff989fd5)),
          border: Border.all(color: borderColor ?? Colors.white, width: borderWidth ?? 2.w),
          boxShadow: [
            BoxShadow(
              color: shadowColor ?? Colors.grey.shade400,
              spreadRadius: 2,
              blurRadius: 10,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            showIcon
                ? Positioned(
                    left: 10,
                    child: activeWidget ??
                        Icon(
                          Ionicons.add,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                  )
                : SizedBox.shrink(),
            showIcon
                ? Positioned(
                    right: 10,
                    child: inactiveWidget ??
                        Icon(
                          EvilIcons.close,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                  )
                : SizedBox.shrink(),
            AnimatedAlign(
              duration: animationDuration,
              alignment: isEnabled.value ? Alignment.centerRight : Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                child: Container(
                  width: thumbWidth ?? 30.w,
                  height: thumbHeight ?? 30.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: thumbColor ?? Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
