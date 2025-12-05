import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_responsive/custom_responsive.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;

class CouponsTab extends StatefulWidget with ValidationMixin {
  CouponsTab({super.key});

  @override
  State<CouponsTab> createState() => _CouponsTabState();
}

class _CouponsTabState extends State<CouponsTab> {
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Padding(
          padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(60)),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(height: ScreenUtil().setHeight(25)),
                ReusableButton(
                  borderRadius: 15,
                  isBoxDecoration: true,
                     loadingColorLeftDot: AppColor.white,
                  loadingColorRightDot: AppColor.white,
                  boxShadowColor: AppColor.pinkText.withAlpha(30),
                  onPressed: () {
                    GoRouter.maybeOf(context)
                        ?.push(AppRouteName.addNewCouponsPageRouteName);
                  },
                  text: "Add New Coupon",
                  style: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: ScreenUtil().setSp(16),
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 40.h,
                ),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(
                    height: ScreenUtil().setHeight(20),
                  ),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(ScreenUtil().setWidth(23)),
                          border: Border.all(
                            color: Color(0xffD9D9D9),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 20.h),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: 'Coupon Name: 1st Order',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w700),
                                    fontFamily: AppFont.poppins,
                                  ),
                                  ReusableText(
                                    text: 'Coupon Code: DK102450',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w500),
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: 'Discount Type : %',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w700),
                                    fontFamily: AppFont.poppins,
                                  ),
                                  ReusableText(
                                    text: 'Discount Rate: 20%',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w500),
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: ScreenUtil().setHeight(10),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: 'Start Date: 05-10-2022',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w700),
                                    fontFamily: AppFont.poppins,
                                  ),
                                  ReusableText(
                                    text: 'End Date: 30-10-2022',
                                    textStyle: TextStyle(
                                        color: Color(0xff0000000),
                                        fontSize: ScreenUtil().setSp(12),
                                        fontWeight: FontWeight.w500),
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: ScreenUtil().setHeight(22),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ReusableButton(
                                    width: 127.w,
                                    hight: 38.w,
                                       loadingColorLeftDot: AppColor.white,
                                    loadingColorRightDot: AppColor.white,
                                    borderRadius: 10.w,
                                    isBoxDecoration: false,
                                    elevation: WidgetStatePropertyAll(0),
                                    shadowColor: WidgetStatePropertyAll(
                                        Colors.transparent),
                                    onPressed: () {},
                                    text: "Edit",
                                    style: TextStyle(
                                      fontFamily: AppFont.poppins,
                                      fontSize: ScreenUtil().setSp(16),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  ReusableButton(
                                    width: 127.w,
                                    hight: 38.h,
                                    borderRadius: 10.w,
                                    isBoxDecoration: false,
                                    textColor: AppColor.pinkButton,
                                    boxShadowColor: Colors.transparent,
                                    buttonBackgroundColor: Color(0xffffffff),
                                    borderSideColor: AppColor.pinkButton,
                                    onPressed: () {},
                                    text: "Delete",
                                    style: TextStyle(
                                      fontFamily: AppFont.poppins,
                                      fontSize: ScreenUtil().setSp(14),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
