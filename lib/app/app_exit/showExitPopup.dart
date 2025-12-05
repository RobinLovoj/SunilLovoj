import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

Future<bool> showExitPopup(BuildContext context) async {
  bool isExit = await showDialog(
    barrierDismissible: false,
    useSafeArea: true,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenUtil().setWidth(17)),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(10),
              vertical: ScreenUtil().setHeight(10)),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 1),
            borderRadius: BorderRadius.circular(30),
          ),
          height: ScreenUtil().setHeight(150),
          width: ScreenUtil().setWidth(100),
          child: Column(
            children: [
              SizedBox(
                height: ScreenUtil().setHeight(20),
              ),
              ReusableText(
                text: "Do you want to exit?",
                fontFamily: AppFont.poppins,
                fontSize: ScreenUtil().setSp(15),
                fontWeight: FontWeight.w400,
                color: Color(0xff000000),
              ),
              SizedBox(
                height: ScreenUtil().setHeight(28),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ReusableButton(
                      hight: 34.h,
                      width: 80.w,
                      borderRadius: ScreenUtil().setWidth(10),
                      text: 'YES',
                      fontSize: ScreenUtil().setSp(14),
                      fontWeight: FontWeight.w600,
                      textColor: AppColor.white,
                      borderSideColor: AppColor.pinkText,
                      buttonBackgroundColor: AppColor.pinkButton,
                      fontFamily: AppFont.poppins,
                      onPressed: () {
                        print('yes selected');
                        final ctx =
                            sl<NavigationService>().navigatorKey.currentContext;
                        try {
                          Navigator.of(context).pop(true);
                          exit(0);
                        } catch (e) {
                          Navigator.of(ctx ?? context).pop(true);
                          exit(0);
                        }
                      }),
                  SizedBox(
                    width: ScreenUtil().setWidth(10),
                  ),
                  ReusableButton(
                    elevation: WidgetStatePropertyAll(0),
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    buttonBackgroundColor: Color(0xffD9D9D9),
                    borderRadius: ScreenUtil().setWidth(10),
                    hight: 34.h,
                    width: 80.w,
                    isBoxDecoration: false,
                    fontSize: ScreenUtil().setSp(14),
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    textColor: Color(0xff4D4D4D),
                    onPressed: () {
                      print('no selected');
                      final ctx =
                          sl<NavigationService>().navigatorKey.currentContext;
                      try {
                        Navigator.of(context).pop(false);
                      } catch (e) {
                        Navigator.of(ctx ?? context).pop(false);
                      }
                    },
                    text: "NO",
                    style: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4D4D4D)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  return isExit;
}

Future<bool> confirmationPopup(BuildContext context,
    {String title = "Are you sure?"}) async {
  bool isExit = await showDialog(
    barrierDismissible: false,
    useSafeArea: true,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenUtil().setWidth(17)),
        ),
        child: HookBuilder(builder: (context) {
          final tablet = useListenable(isTablet);
          return Container(
            padding: EdgeInsets.symmetric(
                horizontal: tablet.value
                    ? 0
                    : tablet.value
                        ? ScreenUtil().setHeight(8)
                        : 0,
                vertical: ScreenUtil().setHeight(8)),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            height: ScreenUtil().setHeight(150),
            width: ScreenUtil().setWidth(100),
            child: Column(
              children: [
                SizedBox(
                  height: ScreenUtil().setHeight(20),
                ),
                ReusableText(
                  text: title,
                  fontFamily: AppFont.poppins,
                  maxLines: 3,
                  textAlign: TextAlign.center,
                  fontSize: ScreenUtil().setSp(15),
                  fontWeight: FontWeight.w400,
                  color: Color(0xff000000),
                ),
                SizedBox(
                  height: ScreenUtil().setHeight(28),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ReusableButton(
                        hight: 34.h,
                        width: 80.w,
                        borderRadius: ScreenUtil().setWidth(10),
                        text: 'YES',
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w600,
                        textColor: AppColor.white,
                        borderSideColor: AppColor.pinkText,
                        buttonBackgroundColor: AppColor.pinkButton,
                        fontFamily: AppFont.poppins,
                        onPressed: () {
                          Navigator.of(context).pop(true);
                        }),
                    SizedBox(
                      width: ScreenUtil().setWidth(10),
                    ),
                    ReusableButton(
                      elevation: WidgetStatePropertyAll(0),
                      shadowColor: WidgetStatePropertyAll(Colors.transparent),
                      buttonBackgroundColor: Color(0xffD9D9D9),
                      borderRadius: ScreenUtil().setWidth(10),
                      hight: 34.h,
                      width: 80.w,
                      isBoxDecoration: false,
                      fontSize: ScreenUtil().setSp(14),
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w600,
                      textColor: Color(0xff4D4D4D),
                      onPressed: () {
                        Navigator.of(context).pop(false);
                      },
                      text: "NO",
                      style: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff4D4D4D)),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      );
    },
  );
  return isExit;
}
