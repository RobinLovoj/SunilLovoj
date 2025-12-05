
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

adminPermissionPop({required BuildContext context}) {
  showDialog(
    barrierDismissible: true,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
          ),
          height: 280.h,
          width: 308.w,
          child: Column(
            children: [
              Container(
                height: 80.h,
                width: 308.w,
                decoration: BoxDecoration(
                  color: AppColor.pinkButton,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Icon(
                    MaterialCommunityIcons.progress_clock,
                    size: 50,
                    color: AppColor.white,
                  ),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: "Pending Approval !",
                fontFamily: AppFont.poppins,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Color(0xff000000),
              ),
              SizedBox(
                height: 25.h,
              ),
              ReusableText(
                textAlign: TextAlign.center,
                text: "Your account verification is under process.",
                maxLines: 2,
                fontFamily: AppFont.poppins,
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff000000),
              ),
              SizedBox(
                height: 28.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ReusableButton(
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    buttonBackgroundColor: Color(0xffD9D9D9),
                    borderRadius: 10.w,
                    hight: 35.h,
                    width: 90.w,
                    loadingColorLeftDot: AppColor.white,
                    loadingColorRightDot: AppColor.white,
                    isBoxDecoration: false,
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    textColor: Color(0xff4D4D4D),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: "Ok",
                    style: TextStyle(fontFamily: AppFont.poppins, fontWeight: FontWeight.w600, color: Color(0xff4D4D4D)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

websitePausePop({required BuildContext context, VoidCallback? callback}) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
          ),
          height: 280.h,
          width: 308.w,
          child: Column(
            children: [
              Container(
                height: 80.h,
                width: 308.w,
                decoration: BoxDecoration(
                  color: AppColor.pinkButton,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Icon(
                    MaterialCommunityIcons.pause_octagon_outline,
                    size: 50,
                    color: AppColor.white,
                  ),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: "Pause Connection",
                fontFamily: AppFont.poppins,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Color(0xff000000),
              ),
              SizedBox(
                height: 15.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: ReusableText(
                  textAlign: TextAlign.start,
                  text: "Are you sure you want to pause for website?\nThis will result in disable your store for lovoj website.",
                  maxLines: 5,
                  fontFamily: AppFont.poppins,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff000000),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ReusableButton(
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    buttonBackgroundColor: Color(0xffffffff),
                    borderSideColor: AppColor.pinkButton,
                    borderRadius: 10.w,
                    hight: 35.h,
                    width: 90.w,
                    loadingColorLeftDot: AppColor.white,
                    loadingColorRightDot: AppColor.white,
                    isBoxDecoration: false,
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    textColor: Color(0xff4D4D4D),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: "No",
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  ReusableButton(
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    borderRadius: 10.w,
                    hight: 35.h,
                    width: 90.w,
                    loadingColorLeftDot: AppColor.white,
                    loadingColorRightDot: AppColor.white,
                    isBoxDecoration: false,
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    textColor: Color(0xffffffff),
                    onPressed: () {
                      if (callback != null) {
                        callback();
                      }
                      Navigator.pop(context);
                    },
                    text: "Yes",
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
