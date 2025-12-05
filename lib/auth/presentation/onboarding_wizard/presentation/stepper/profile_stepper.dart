import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/wave_animation/circular_progress_wave.dart';
import 'package:lovoj/app/aap_widgets/wave_animation/linear_progress_wave.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ProfileStepper extends HookWidget {
  final double width;
  final int totalSteps;
  final int curStep;
  final Color stepCompleteColor;
  final Color currentStepColor;
  final Color inactiveColor;
  final double lineWidth;
  ProfileStepper({
    required this.width,
    required this.curStep,
    required this.stepCompleteColor,
    required this.totalSteps,
    required this.inactiveColor,
    required this.currentStepColor,
    required this.lineWidth,
  }) : assert(curStep > 0 == true && curStep <= totalSteps + 1);

  @override
  Widget build(BuildContext context) {
    getBorderColor(i) {
      Color color;
      if (i + 1 < curStep) {
        color = stepCompleteColor;
      } else if (i + 1 == curStep)
        color = currentStepColor;
      else
        color = inactiveColor;

      return color;
    }

    getLineColor(i) {
      Color? color = curStep > i + 1 ? AppColor.pinkButton : Colors.grey[100];
      return color;
    }

    Widget getInnerElementOfStepper(
        {required int index, required double perecnt}) {
      if (index == curStep - 1) {
        return SizedBox(
          height: 25.w,
          width: 25.w,
          child: LiquidCircularProgressIndicator(
            borderWidth: 1.w,
            backgroundColor: Colors.grey[100],
            borderColor: Colors.grey[100],
            center: ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment.topCenter,
                  colors: [AppColor.black, AppColor.white],
                  stops: [0.1, 0.9],
                  end: Alignment.bottomCenter,
                ).createShader(bounds);
              },
              child: ReusableText(
                text: '$curStep',
                color: AppColor.white,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
            ),
            value: 0.3,
            valueColor: AlwaysStoppedAnimation(AppColor.pinkButton),
          ),
        );
      } else if (index + 1 < curStep) {
        return SizedBox(
          height: 28.w,
          width: 28.w,
          child: LiquidCircularProgressIndicator(
            borderWidth: 1.w,
            backgroundColor: Colors.grey[100],
            borderColor: Colors.grey[100],
            center: Icon(
              Icons.check,
              color: Colors.white,
              size: 16.sp,
            ),
            value: 0.9,
            valueColor: AlwaysStoppedAnimation(AppColor.pinkButton),
          ),
        );
      } else if (index + 1 == curStep) {
        return Center(
          child: ReusableText(
            text: '$curStep sdfgfd',
            color: AppColor.black,
            fontWeight: FontWeight.w500,
            fontFamily: AppFont.poppins,
          ),
        );
      } else
        return Center(
          child: ReusableText(
            text: '${index + 1}',
            color: AppColor.black,
            fontWeight: FontWeight.w500,
            fontFamily: AppFont.poppins,
          ),
        );
    }

    List<Widget> _steps({required double perecnt}) {
      List<Widget> list = <Widget>[];
      for (int i = 0; i < totalSteps; i++) {
        // Color circleColor = getCircleColor(i);
        Color borderColor = getBorderColor(i);
        Color lineColor = getLineColor(i) ?? Colors.white;

        list.add(
          Container(
            width: 28.w,
            height: 28.w,
            child: getInnerElementOfStepper(index: i, perecnt: perecnt),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(new Radius.circular(25.r)),
              border: Border.all(
                color: borderColor,
                width: 1.w,
              ),
            ),
          ),
        );

        if (i != totalSteps - 1) {
          list.add(
            Expanded(
              child: SizedBox(
                height: lineWidth,
                child: LiquidLinearProgressIndicator(
                  backgroundColor: Colors.grey[100],
                  borderColor: Colors.grey[100],
                  borderWidth: 1.w,
                  direction: Axis.horizontal,
                  center: SizedBox.shrink(),
                  value: 0.9,
                  borderRadius: 5.r,
                  valueColor: AlwaysStoppedAnimation(lineColor),
                ),
              ),
            ),
          );
        }
      }

      return list;
    }

    return Container(
      padding: EdgeInsets.only(
        top: 20.0,
        left: 24.0,
        right: 24.0,
      ),
      width: this.width,
      child: Column(
        children: [
          Row(
            children: _steps(perecnt: 0.3),
          ),
        ],
      ),
    );
  }
}
