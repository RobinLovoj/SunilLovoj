import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddButtonSetupPage extends StatelessWidget {
  AddButtonSetupPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Button Setup",
          textStyle: TextStyle(
            fontSize: 18.sp,
            color: Colors.black,
            fontFamily: AppFont.manrope,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.none,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          width: double.maxFinite,
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.maxFinite,
                height: 289.h,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffe0e0e0),
                  ),
                  borderRadius: BorderRadius.circular(32.w),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 60,
                      spreadRadius: 00,
                      offset: Offset(0, 4),
                      color: Color.fromARGB(50, 0, 0, 0),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableSvg(
                      imageName: SvgImages.addButton,
                      fit: BoxFit.none,
                    ),
                    Container(
                      child: Column(
                        children: [
                          ReusableText(
                            text: "Add Buttons",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          ReusableButton(
                            isBoxDecoration: true,
                            spreadRadius: 0,
                            blurRadius: 60,
                            elevation: WidgetStatePropertyAll(0),
                            boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                            onPressed: () {
                              GoRouter.of(context).push(
                                  "${AppRouteName.buttonSetupListPage}/Shirt");
                            },
                            text: "Continue",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Container(
                width: double.maxFinite,
                height: 289.h,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffe0e0e0),
                  ),
                  borderRadius: BorderRadius.circular(32.w),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 60,
                      spreadRadius: 00,
                      offset: Offset(0, 4),
                      color: Color.fromARGB(50, 0, 0, 0),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 30.h,
                    ),
                    ReusableSvg(
                      imageName: SvgImages.buttonHole,
                      fit: BoxFit.none,
                    ),
                    Container(
                      child: Column(
                        children: [
                          ReusableText(
                            text: "Add Button Holes",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          ReusableButton(
                            spreadRadius: 0,
                            blurRadius: 60,
                            elevation: WidgetStatePropertyAll(0),
                            boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                            onPressed: () {
                              GoRouter.of(context).push(
                                  "${AppRouteName.buttonHoleSetupListPage}/Shirt");
                            },
                            text: "Continue",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Container(
                width: double.maxFinite,
                height: 289.h,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffe0e0e0),
                  ),
                  borderRadius: BorderRadius.circular(32.w),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 60,
                      spreadRadius: 00,
                      offset: Offset(0, 4),
                      color: Color.fromARGB(50, 0, 0, 0),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableSvg(
                      imageName: SvgImages.buttonThread,
                      fit: BoxFit.none,
                    ),
                    Container(
                      child: Column(
                        children: [
                          ReusableText(
                            text: "Button Threads",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                          ),
                          SizedBox(
                            height: 15.sp,
                          ),
                          ReusableButton(
                            spreadRadius: 0,
                            blurRadius: 60,
                            elevation: WidgetStatePropertyAll(0),
                            boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                            onPressed: () {
                              GoRouter.of(context).push(
                                  "${AppRouteName.buttonColorSetupListPage}");
                            },
                            text: "Continue",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
