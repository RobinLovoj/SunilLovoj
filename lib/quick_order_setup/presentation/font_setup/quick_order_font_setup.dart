import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class FontSetupPage extends StatelessWidget {
  FontSetupPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Quick Order Setup",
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
            onTap: () {},
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {},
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
          child: Container(
        width: double.maxFinite,
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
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
                    spreadRadius: 40,
                    offset: Offset(0, 1),
                    color: Color.fromARGB(5, 0, 0, 0),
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
                  ReusableImage(
                    assetsImageName: PngImages.fontImg,
                    reusableImageType: ReusableImageType.Assets,
                    width: 90.w,
                    height: 90.h,
                    boxFit: BoxFit.contain,
                  ),
                  Container(
                    child: Column(
                      children: [
                        ReusableText(
                          text: "Embroidery Font",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 15.sp,
                        ),
                        ReusableButton(
                          onPressed: () {
                            GoRouter.of(context).push(AppRouteName.fontSetupListPage);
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
              height: 50.h,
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
                    spreadRadius: 40,
                    offset: Offset(0, 1),
                    color: Color.fromARGB(5, 0, 0, 0),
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
                  ReusableImage(
                    assetsImageName: PngImages.theadImg,
                    reusableImageType: ReusableImageType.Assets,
                    width: 90.w,
                    height: 90.h,
                    boxFit: BoxFit.contain,
                  ),
                  Container(
                    child: Column(
                      children: [
                        ReusableText(
                          text: "Embroidery Thread Color",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 15.sp,
                        ),
                        ReusableButton(
                          onPressed: () {
                            context.push(AppRouteName.embroideryThreadColoprListPage);
                          },
                          text: "Continue",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
