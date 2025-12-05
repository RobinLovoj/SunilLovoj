// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class OrderStatusStepper extends HookWidget {
  final List<OrderStepModel> stepList;
  final Color? stepColor;
  final Color? dividerColor;
  final Color? blinkColor;
  final int currentStep;
  final double? stepWidth;
  final bool isSmall;
  OrderStatusStepper({
    super.key,
    required this.stepList,
    this.stepColor,
    this.dividerColor,
    this.blinkColor,
    required this.currentStep,
    this.stepWidth,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    final _vsync = useSingleTickerProvider();
    final _controller = useAnimationController(duration: Duration(milliseconds: 900), vsync: _vsync);
    useEffect(() {
      _controller.repeat(reverse: true);
      return null;
    }, [_controller]);
    final _curve = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    final Color resolvedStepColor = stepColor ?? AppColor.pinkButton;
    final Color resolvedBlinkColor = blinkColor ?? Colors.orange;
    return Container(
        width: double.maxFinite,
        height: 60.h,
        alignment: Alignment.centerLeft,
        child: ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final bool isCompleted = index <= currentStep;
            final bool isNext = index == (currentStep + 1);
            return Stack(
              children: [
                Positioned(
                  top: 55.h / (isSmall ? 4 : 2),
                  left: index == 0 ? 15.w : 0,
                  right: (index + 1) == stepList.length ? 15 : 0,
                  child: Container(
                    width: double.maxFinite,
                    height: 3.h,
                    color: isCompleted ? resolvedStepColor : Colors.grey,
                  ),
                ),
                Container(
                  width: stepWidth ?? (isSmall ? 47.w : 50.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: stepList[index].stepAssignedto,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                        color: isCompleted ? resolvedStepColor : Colors.black,
                        fontSize: isSmall ? 8.sp : 10.sp,
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Dot container with blinking for next step
                          SizedBox(
                            width: (isSmall ? 22.w : 24.w) * 1.8,
                            height: (isSmall ? 22.h : 24.h) * 1.8,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Base dot (completed/next/idle) with animated glow when next
                                AnimatedBuilder(
                                  animation: _curve,
                                  builder: (context, _) {
                                    final double glow = isNext ? (4.0 + 10.0 * _curve.value) : 0.0;
                                    final double spread = isNext ? (0.5 + 2.0 * _curve.value) : 0.0;
                                    return Container(
                                      width: isSmall ? 20.w : 22.w,
                                      height: isSmall ? 20.h : 22.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: isCompleted
                                            ? resolvedStepColor
                                            : isNext
                                                ? resolvedBlinkColor
                                                : Colors.white,
                                        border: Border.all(
                                          width: 0.5.w,
                                          color: isCompleted ? resolvedStepColor : Colors.grey,
                                        ),
                                        boxShadow: isNext
                                            ? [
                                                BoxShadow(
                                                  color: resolvedBlinkColor.withValues(alpha: 0.65),
                                                  blurRadius: glow,
                                                  spreadRadius: spread,
                                                ),
                                              ]
                                            : null,
                                      ),
                                    );
                                  },
                                ),
                                // Check icon when completed
                                if (isCompleted)
                                  Center(
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: isSmall ? 16.sp : 18.sp,
                                    ),
                                  ),
                                // Pulsing outer glow when this is the next step
                                if (isNext)
                                  ScaleTransition(
                                    scale: Tween<double>(begin: 1.0, end: 1.35).animate(_curve),
                                    child: Opacity(
                                      opacity: 0.6 * (1.0 - _curve.value),
                                      child: Container(
                                        width: (isSmall ? 20.w : 22.w) * 1.2,
                                        height: (isSmall ? 20.h : 22.h) * 1.2,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: resolvedBlinkColor.withValues(alpha: 0.35),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      ReusableText(
                        text: stepList[index].stepName,
                        fontWeight: FontWeight.w400,
                        fontSize: isSmall ? 8.sp : 10.sp,
                        fontFamily: AppFont.poppins,
                        color: isCompleted ? resolvedStepColor : Colors.grey,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
          // separatorBuilder: (context, index) => SizedBox.shrink(),
          itemCount: stepList.length,
        ));
  }
}

class OrderStepModel {
  final String stepName;
  final String stepAssignedto;

  OrderStepModel({
    required this.stepName,
    required this.stepAssignedto,
  });

  String toJson() => '{stepName: $stepName, stepAssignedto: $stepAssignedto}';
}
