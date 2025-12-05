// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

class FactoryDetailsPage extends HookWidget {
  FactoryDetailsPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Factory Details',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
          child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ReusableButton(
              isBoxDecoration: true,
              boxShadowColor: AppColor.pinkButton.withAlpha(30),
              onPressed: () {
                GoRouter.maybeOf(context)?.push(AppRouteName.connectFactoryPage);
              },
              text: 'Connect with Factory',
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 20.h,
            ),
            ReusableButton(
              isBoxDecoration: true,
              boxShadowColor: AppColor.pinkButton.withAlpha(30),
              buttonBackgroundColor: AppColor.white,
              textColor: AppColor.pinkText,
              onPressed: () {
                GoRouter.maybeOf(context)?.push(AppRouteName.ownFactorySetupPage);
              },
              text: 'Setup Own Factory',
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontFamily: AppFont.poppins,
              borderSideColor: AppColor.pinkButton,
            ),
            SizedBox(
              height: 30.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadiusDirectional.circular(23.w),
                border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Store ID : C105',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Store Name : Ganesh',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Location: New Delhi',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ReusableButton(
                                hight: 24.h,
                                width: 88.w,
                                borderRadius: 8.w,
                                borderSideColor: Colors.transparent,
                                buttonBackgroundColor: Color(0xff009F10),
                                onPressed: () {},
                                text: 'Connected',
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                fontFamily: AppFont.poppins,
                              ),
                              SizedBox(
                                height: 11.h,
                              ),
                              ReusableText(
                                text: 'Last updated on',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                              ReusableText(
                                text: '18:02 21-12-2023',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: ReusableButton(
                          hight: 38.h,
                          borderRadius: 10.w,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          onPressed: () {
                            GoRouter.maybeOf(context)?.push(AppRouteName.seeDetailsPage);
                          },
                          text: 'See Details',
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                        flex: 5,
                        child: ReusableButton(
                          hight: 38.h,
                          borderRadius: 10.w,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          onPressed: () {
                            showpop(context: context);
                          },
                          text: 'Disconnect',
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadiusDirectional.circular(23.w),
                border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Store ID : D101',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Store Name : Ram Store',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Location: Delhi',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ReusableButton(
                                hight: 24.h,
                                width: 106.w,
                                borderRadius: 8.w,
                                borderSideColor: Colors.transparent,
                                buttonBackgroundColor: Color(0xffC80404),
                                onPressed: () {
                                  showpop(context: context);
                                },
                                text: 'Disconnected',
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                fontFamily: AppFont.poppins,
                              ),
                              SizedBox(
                                height: 11.h,
                              ),
                              ReusableText(
                                text: 'Last updated on',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                              ReusableText(
                                text: '18:02 21-12-2023',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                  ReusableButton(
                    width: 126.w,
                    hight: 38.h,
                    borderRadius: 10.w,
                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                    onPressed: () {},
                    text: 'Connect',
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadiusDirectional.circular(23.w),
                border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Store ID : C101',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Store Name : Sameer Store',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          ReusableText(
                            text: 'Location: Meerut',
                            textStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp, fontFamily: AppFont.poppins, color: Color(0xff000000)),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ReusableButton(
                                hight: 24.h,
                                width: 78.w,
                                borderRadius: 8.w,
                                borderSideColor: Colors.transparent,
                                buttonBackgroundColor: Color(0xffFFAB07),
                                onPressed: () {},
                                text: 'Pending',
                                fontWeight: FontWeight.w500,
                                fontSize: 12.sp,
                                fontFamily: AppFont.poppins,
                              ),
                              SizedBox(
                                height: 11.h,
                              ),
                              ReusableText(
                                text: 'Last updated on',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                              ReusableText(
                                text: '18:02 21-12-2023',
                                textStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 8.sp, fontFamily: AppFont.poppins, color: Color(0xff8C8C8C)),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }

  void showpop({required BuildContext context}) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _isDelete = useState<bool>(false);
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
            child: AnimatedContainer(
              duration: Duration.zero,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 1),
                borderRadius: BorderRadius.circular(32.w),
              ),
              height: _isDelete.value ? (388.h + 45) : 210.h,
              width: 280.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Disconnect",
                        fontFamily: AppFont.poppins,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff242424),
                      ),
                      ReusableCloseIcon(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        size: 18.h,
                        iconColor: AppColor.pinkButton,
                      ),
                    ],
                  ),
                  _isDelete.value == false
                      ? Column(
                          children: [
                            ReusableText(
                              text: "Are you sure to Disconnect Factory ?",
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              maxLines: 4,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff8c8c8c),
                            ),
                            SizedBox(
                              height: 28.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: ReusableButton(
                                    buttonBackgroundColor: Colors.white,
                                    borderRadius: 15.w,
                                    hight: 42.h,
                                    isBoxDecoration: true,
                                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                    borderSideColor: AppColor.pinkButton,
                                    fontSize: 16.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    textColor: Colors.black,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    text: "NO",
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 5,
                                  child: ReusableButton(
                                    borderRadius: 15.w,
                                    hight: 42.h,
                                    text: 'YES',
                                    fontSize: 16.sp,
                                    isBoxDecoration: true,
                                    boxShadowColor: AppColor.pinkButton.withAlpha(60),
                                    fontWeight: FontWeight.w600,
                                    textColor: AppColor.white,
                                    borderSideColor: AppColor.pinkText,
                                    buttonBackgroundColor: AppColor.pinkButton,
                                    fontFamily: AppFont.poppins,
                                    onPressed: () {
                                      _isDelete.value = true;
                                      _isDelete.notifyListeners();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            ReusableTextField(
                              isLabelExcluded: true,
                              excludedLabelText: "Store Id",
                              enableBorderColor: Colors.black.withAlpha(20),
                              disabledBorderColor: Colors.black.withAlpha(20),
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableTextField(
                              isLabelExcluded: true,
                              excludedLabelText: "Email",
                              enableBorderColor: Colors.black.withAlpha(20),
                              disabledBorderColor: Colors.black.withAlpha(20),
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableTextField(
                              isLabelExcluded: true,
                              obscureText: true,
                              excludedLabelText: "Password",
                              enableBorderColor: Colors.black.withAlpha(20),
                              disabledBorderColor: Colors.black.withAlpha(20),
                              focusedBorderColor: AppColor.pinkButton,
                              inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                              boderRadius: 8.w,
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            ReusableButton(
                              borderRadius: 15.w,
                              hight: 52.h,
                              width: 190.w,
                              text: 'Disconnect Factory',
                              fontSize: 16.sp,
                              isBoxDecoration: true,
                              boxShadowColor: AppColor.pinkButton.withAlpha(60),
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.white,
                              borderSideColor: AppColor.pinkText,
                              buttonBackgroundColor: AppColor.pinkButton,
                              fontFamily: AppFont.poppins,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                ],
              ),
            ),
          );
        });
      },
    );
  }
}
