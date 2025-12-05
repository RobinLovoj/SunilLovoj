// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';

import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

class QuickOrderAccessoriesProductMain extends HookWidget {
  QuickOrderAccessoriesProductMain();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: "Readymade & Accessories",
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ValueListenableBuilder(
            valueListenable: QuickOrderFormState().order,
            builder: (context, value, child) => Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 18.h,
                          horizontal: 20.w,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(
                            width: 1.w,
                            color: Color(0xffE8E6EA),
                          ),
                        ),
                        child: InkWell(
                          onTap: () {
                            GoRouter.maybeOf(context)?.push(AppRouteName.quickOrderReadyMadeProductAccessoriesProductPage);
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  ReusableSvg(imageName: SvgImages.readyMadeIcon),
                                  SizedBox(
                                    width: 20.w,
                                  ),
                                  ReusableText(
                                    text: "Product",
                                    textStyle: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                      color: Color(0xff000000),
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_forward_ios_sharp,
                                color: AppColor.pinkButton,
                                size: 18.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                      QuickOrderFormState().order.value.orderReadyMade != null && QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty
                          ? Positioned(
                              top: 0,
                              right: 0,
                              child: ReusableSvg(imageName: SvgImages.done),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 18.h,
                          horizontal: 20.w,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(
                            width: 1.w,
                            color: Color(0xffE8E6EA),
                          ),
                        ),
                        child: InkWell(
                          onTap: () {
                            GoRouter.maybeOf(context)?.push(AppRouteName.quickOrderReadyMadeProductAccessoriesAssessorsPage);
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  ReusableSvg(imageName: SvgImages.readyMade),
                                  SizedBox(
                                    width: 20.w,
                                  ),
                                  ReusableText(
                                    text: "Accessories",
                                    textStyle: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                      color: Color(0xff000000),
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_forward_ios_sharp,
                                color: AppColor.pinkButton,
                                size: 18.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                      QuickOrderFormState().order.value.orderAccessories != null && QuickOrderFormState().order.value.orderAccessories!.isNotEmpty
                          ? Positioned(
                              top: 0,
                              right: 0,
                              child: ReusableSvg(imageName: SvgImages.done),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
