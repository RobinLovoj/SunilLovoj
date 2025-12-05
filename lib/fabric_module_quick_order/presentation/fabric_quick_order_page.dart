// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/fabric_module_quick_order/mock_data/fabric_mock_data.dart';

class FabricQuickOrderPage extends HookWidget {
  FabricQuickOrderPage({Key? key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Container(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              Expanded(
                flex: 9,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: 50.h,
                        width: 342.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xffE7E7F6), width: 1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 30.w),
                                child: ReusableText(
                                  text: 'Order Number',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff2C3A4B),
                                ),
                              ),
                            ),
                            Container(
                              height: 20.h,
                              width: 2.w,
                              color: Color(0xff000000),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 28.w),
                                child: ReusableText(
                                  text: '12343',
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff2C3A4B),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      ListView.separated(
                          padding: EdgeInsets.only(top: 20.h),
                          separatorBuilder: (context, index) => SizedBox(
                                height: 20,
                              ),
                          shrinkWrap: true,
                          itemCount: fabricQuickOrder.length,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Stack(
                              children: [
                                Card(
                                  elevation: 0,
                                  child: ListTile(
                                    onTap: () async {
                                      switch (index) {
                                        case 0:
                                          GoRouter.maybeOf(context)?.push(AppRouteName.fabricQuickOrderCustomerPage);

                                          break;
                                        case 1:
                                          GoRouter.maybeOf(context)?.push(AppRouteName.fabricQuickOrderProductPage);

                                          break;
                                        case 2:
                                          GoRouter.maybeOf(context)?.push(AppRouteName.fabricQuickOrderSpecialInstructionPage);
                                          break;
                                        case 3:
                                          GoRouter.maybeOf(context)?.push(AppRouteName.fabricQuickOrderBillInvoicePage);
                                          break;

                                        default:
                                      }
                                    },
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(width: 2, color: Color(0xffE8E6EA)),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    leading: fabricQuickOrder[index].image,
                                    title: ReusableText(
                                      text: fabricQuickOrder[index].title,
                                      textStyle: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_forward_ios_sharp,
                                      color: AppColor.pinkButton,
                                    ),
                                  ),
                                ),
                                index == 0
                                    ? Positioned(
                                        top: 0,
                                        right: 0,
                                        child: ReusableSvg(imageName: SvgImages.done),
                                      )
                                    : SizedBox.shrink(),
                              ],
                            );
                          }),
                      SizedBox(
                        height: 32.h,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableButton(
                      width: 161.w,
                      hight: 52.h,
                      onPressed: () {},
                      text: 'Incomplete',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColor.pinkText,
                      fontFamily: AppFont.poppins,
                      borderSideColor: AppColor.pinkButtonShadowColor,
                      buttonBackgroundColor: AppColor.whiteText,
                    ),
                    ReusableButton(
                      isBoxDecoration: true,
                      width: 161.w,
                      hight: 52.h,
                      onPressed: () {},
                      text: 'Complete',
                      fontSize: 16.sp,
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                      fontWeight: FontWeight.w600,
                      textColor: AppColor.whiteText,
                      borderSideColor: AppColor.pinkButtonShadowColor,
                      fontFamily: AppFont.poppins,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
