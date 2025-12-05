// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/wave_animation/circular_progress_wave.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AddFabricStepper extends HookWidget {
  AddFabricStepper({
    super.key,
    required this.addFabSteps,
    required this.currentStep,
    required this.onContinue,
    required this.onPrevious,
    this.onHomeTap,
    this.isLoading = false,
    // required this.isTablet,
  });
  final List<AddFabSteps> addFabSteps;
  final int currentStep;
  final VoidCallback onContinue;
  final VoidCallback onPrevious;
  final VoidCallback? onHomeTap;
  final bool isLoading;
  // final bool isTablet;

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(addFabricForm);
    final tablet = useListenable(isTablet);
    bool isFieldValid(int index, AddFabricRequestModal fields) {
      if (fields != null) {
        switch (index) {
          case 0:
            return fields.fabricCategory != null &&
                fields.fabDashNumber != null &&
                fields.fabDashNumber!.isNotEmpty &&
                fields.fabImage != null &&
                fields.fabImage!.isNotEmpty &&
                fields.fabName != null &&
                fields.fabName!.isNotEmpty;
          case 1:
            return true;
          case 2:
            return fields.perMeterPrice != null &&
                fields.perMeterPrice!.isNotEmpty &&
                fields.rollInfo != null &&
                fields.rollInfo!.every(
                  (e) =>
                      e.rollIdentity != null &&
                      e.rollIdentity!.isNotEmpty &&
                      e.rollLength != null &&
                      e.rollLength!.isNotEmpty &&
                      e.racknumber != null &&
                      e.racknumber!.isNotEmpty &&
                      e.stockLocation != null &&
                      e.stockLocation!.isNotEmpty,
                );
          default:
            return false;
        }
      }
      return false;
    }

    return Container(
        width: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.maxFinite,
              child: Wrap(
                direction: Axis.horizontal,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: addFabSteps.map((item) {
                  var index = addFabSteps.indexOf(item);
                  return FittedBox(
                    child: Container(
                      width: tablet.value ? 87.w : 82.w,
                      height: tablet.value ? 110.h : 80.h,
                      alignment: Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 9.h,
                          ),
                          SizedBox(
                            width: tablet.value ? 40.w : 32.w,
                            height: tablet.value ? 44.h : 33.h,
                            child: LiquidCircularProgressIndicator(
                              borderWidth: 1.w,
                              backgroundColor: Colors.grey[100],
                              borderColor: Colors.grey[100],
                              center: Center(
                                child: ReusableText(
                                  text: (index + 1).toString(),
                                  textAlign: TextAlign.center,
                                  textStyle: TextStyle(
                                    color: currentStep == index ||
                                            currentStep > index
                                        ? Colors.white
                                        : Color(0xff999999),
                                    fontSize: tablet.value ? 14.sp : 12.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: AppFont.manrope,
                                  ),
                                ),
                              ),
                              value: currentStep == index || currentStep > index
                                  ? 0.9
                                  : 0.1,
                              valueColor:
                                  AlwaysStoppedAnimation(AppColor.pinkButton),
                            ),
                          ),
                          SizedBox(
                            height: tablet.value ? 10.h : 5.h,
                          ),
                          ReusableText(
                            text: item.label,
                            maxLines: 2,
                            textStyle: TextStyle(
                              fontSize: tablet.value ? 13.sp : 11.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.manrope,
                              color: currentStep == index || currentStep > index
                                  ? Colors.black
                                  : Color(0xff999999),
                            ),
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(
              height: 16.h,
            ),
            Container(
              width: double.maxFinite,
              child: addFabSteps[currentStep].widget,
            ),
            SizedBox(
              height: 20.h,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentStep == (addFabSteps.length - 1)
                    ? SizedBox.shrink()
                    : ReusableButton(
                        hight: tablet.value ? 62.h : 50.h,
                        width: tablet.value ? 346.w : 332.w,
                        isLoading: isLoading,
                        loadingColorLeftDot: AppColor.white,
                        loadingColorRightDot: AppColor.white,
                        elevation: WidgetStatePropertyAll(0),
                        buttonBackgroundColor:
                            isFieldValid(currentStep, _form.value)
                                ? AppColor.pinkButton
                                : Colors.grey,
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        onPressed: onContinue,
                        text: currentStep == 2
                            ? "SAVE AND FINISH"
                            : "SAVE AND CONTINUE",
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontFamily: AppFont.poppins,
                        textColor: Colors.white,
                      ),
                SizedBox(
                  height: 10.h,
                ),
                currentStep > 0 && currentStep < (addFabSteps.length - 1)
                    ? ReusableButton(
                        hight: 43.h,
                        elevation: WidgetStatePropertyAll(0),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        onPressed: onPrevious,
                        text: "PREVIOUS",
                        fontSize: 16.sp,
                        fontFamily: AppFont.poppins,
                        textColor: Colors.black,
                        buttonBackgroundColor: Color(0xffD9D9D9),
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: 10.h,
                ),
                currentStep == addFabSteps.length - 1
                    ? ReusableButton(
                        elevation: WidgetStatePropertyAll(0),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        buttonBackgroundColor: Color(0xffD9D9D9),
                        borderRadius: 12.w,
                        hight: 43.h,
                        width: 156.w,
                        isBoxDecoration: false,
                        fontSize: 16.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w600,
                        textColor: Color(0xff4D4D4D),
                        onPressed: onHomeTap,
                        text: "BACK TO HOME",
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ],
        ));
  }
}

class AddFabSteps {
  final String label;
  final Color activeColor;
  final Color inactiveColor;
  final Widget widget;

  AddFabSteps(
      {required this.label,
      required this.activeColor,
      required this.inactiveColor,
      required this.widget});
}
