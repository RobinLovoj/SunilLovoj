import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/wave_animation/circular_progress_wave.dart';
import 'package:lovoj/app/aap_widgets/wave_animation/linear_progress_wave.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/my_order_screens/widget/order_Status_stepper.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AnimatedStepper extends HookWidget {
  final List<OrderStepModel> stepList;
  final double width;
  final int curStep;
  final Color stepCompleteColor;
  final Color currentStepColor;
  final Color inactiveColor;
  final double lineWidth;
  final void Function(int index, OrderStepModel step)? onStepTap;
  final int? blinkIndexOverride;
  AnimatedStepper({
    Key? key,
    required this.stepList,
    required this.width,
    required this.curStep,
    required this.stepCompleteColor,
    required this.inactiveColor,
    required this.currentStepColor,
    required this.lineWidth,
    this.onStepTap,
    this.blinkIndexOverride,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    // Blink animation for the next pending step (amber dot)
    final vsync = useSingleTickerProvider();
    final blinkController = useAnimationController(duration: Duration(milliseconds: 900), vsync: vsync);
    useEffect(() {
      blinkController.repeat(reverse: true);
      return null;
    }, [blinkController]);
    final blinkCurve = CurvedAnimation(parent: blinkController, curve: Curves.easeInOut);
    final blinkOpacity = useAnimation(blinkCurve);

    bool isBlinkIndex(int index) {
      if (blinkIndexOverride != null) return index == blinkIndexOverride;
      // No default blinking unless explicitly overridden by caller
      return false;
    }

    Widget getInnerElementOfStepper({required int index}) {
      if (index <= curStep) {
        return SizedBox(
          height: tablet.value ? 34.w : 22.w,
          width: tablet.value ? 34.w : 22.w,
          child: LiquidCircularProgressIndicator(
            borderWidth: 1.w,
            backgroundColor: Colors.grey[100],
            borderColor: Colors.grey[100],
            center: Icon(
              Icons.check,
              color: Colors.white,
              size: tablet.value ? 20.sp : 16.sp,
            ),
            value: 1.0,
            valueColor: AlwaysStoppedAnimation(AppColor.pinkButton),
          ),
        );
      } else if (isBlinkIndex(index)) {
        // Next pending step: pulsing (blink) indicator
        final double s = tablet.value ? 34.w : 22.w;
        return SizedBox(
          height: s * 1.8,
          width: s * 1.8,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Base solid green dot with subtle scaling
              ScaleTransition(
                scale: Tween<double>(begin: 1.0, end: 1.1).animate(blinkCurve),
                child: Container(
                  height: s,
                  width: s,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.orange,
                    border: Border.all(color: Colors.orange, width: 1.w),
                  ),
                ),
              ),
              // Stronger pulsing outer ring
              AnimatedBuilder(
                animation: blinkCurve,
                builder: (context, _) {
                  final double scale = 1.0 + (blinkOpacity * 1.2); // 1.0 → 2.2
                  final double ringOpacity = 0.8 * (1.0 - blinkOpacity);      // 0.8 → 0.0
                  return Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: ringOpacity,
                      child: Container(
                        height: s * 1.2,
                        width: s * 1.2,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.orange.withValues(alpha: 0.35),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
        // hekki
      } else
        return SizedBox(
          height: tablet.value ? 34.w : 22.w,
          width: tablet.value ? 34.w : 22.w,
        );
    }

    List<Widget> steps() {
      List<Widget> list = <Widget>[];
      for (int i = 0; i < stepList.length; i++) {
        list.add(
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onStepTap == null ? null : () => onStepTap!(i, stepList[i]),
            child: Container(
              height: tablet.value ? 30.w : 22.w,
              width: tablet.value ? 30.w : 22.w,
              child: getInnerElementOfStepper(index: i),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(25.r)),
                border: Border.all(
                  color: i <= curStep
                      ? stepCompleteColor
                      : isBlinkIndex(i)
                          ? Colors.orange
                          : inactiveColor,
                  width: 1.w,
                ),
              ),
            ),
          ),
        );

        if (i < stepList.length - 1) {
          list.add(
            Expanded(
              child: SizedBox(
                height: lineWidth,
                child: HookBuilder(builder: (context) {
                  final vsync = useSingleTickerProvider();
                  final animationController = useAnimationController(
                      duration: Duration(seconds: 6), vsync: vsync, reverseDuration: Duration(seconds: 6))
                    ..repeat(reverse: false);
                  final animation = Tween<double>(begin: 0.0, end: 0.9).animate(animationController);
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      return LiquidLinearProgressIndicator(
                        backgroundColor: Colors.grey[100],
                        borderColor: Colors.grey[100],
                        borderWidth: 1.w,
                        isOpacity: true,
                        direction: Axis.horizontal,
                        center: SizedBox.shrink(),
                        value: i == curStep
                            ? animation.value
                            : i < curStep
                                ? 1.0
                                : 0.0,
                        borderRadius: 5.r,
                        valueColor: AlwaysStoppedAnimation(AppColor.pinkButton),
                      );
                    },
                  );
                }),
              ),
            ),
          );
        }
      }

      return list;
    }

    return Container(
      padding: EdgeInsets.only(
        top: 20.h,
      ),
      width: this.width,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 5.w,
              right: 5.w,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: stepList.map((e) {
                int i = stepList.indexOf(e);
                return SizedBox(
                  width: tablet.value ? 59.w : 49.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ReusableText(
                        text: e.stepAssignedto,
                        fontWeight: FontWeight.w400,
                        fontSize: tablet.value ? 13.sp : 10.sp,
                        fontFamily: AppFont.poppins,
                        color: i <= curStep ? (AppColor.pinkButton) : Colors.black,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
            ),
            child: Row(
              children: steps(),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 5.w,
              right: 5.w,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: stepList.map((e) {
                int i = stepList.indexOf(e);
                return SizedBox(
                  width: tablet.value ? 69.w : 49.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 5.h,
                      ),
                      ReusableText(
                        text: e.stepName,
                        fontWeight: FontWeight.w400,
                        fontSize: tablet.value ? 13.sp : 10.sp,
                        fontFamily: AppFont.poppins,
                        color: i <= curStep ? (AppColor.pinkButton) : Colors.grey,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
