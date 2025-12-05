import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ProductGstDetailsWidget extends HookWidget {
  const ProductGstDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
              color: Color(0xffD9D9D9),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w))),
          height: 40.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableText(
                text: 'Garment',
                textStyle: TextStyle(
                    color: Color(0xff0A0A0A),
                    fontSize: ScreenUtil().setSp(16),
                    fontWeight: FontWeight.w600),
                fontFamily: AppFont.poppins,
              ),
            ],
          ),
        ),
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ReusableText(
                    text: 'Price>Rs 1,000',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(
                    width: 20.w,
                  ),
                  ReusableText(
                    text: 'Price<Rs 1,000',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'CGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'SGST / UTGST (%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'IGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          decoration: BoxDecoration(
            color: Color(0xffD9D9D9),
          ),
          height: 40.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableText(
                text: 'Accessories',
                textStyle: TextStyle(
                    color: Color(0xff0A0A0A),
                    fontSize: ScreenUtil().setSp(16),
                    fontWeight: FontWeight.w600),
                fontFamily: AppFont.poppins,
              ),
            ],
          ),
        ),
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ReusableText(
                    text: 'Price>Rs 1,000',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(
                    width: 20.w,
                  ),
                  ReusableText(
                    text: 'Price<Rs 1,000',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'CGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'SGST / UTGST (%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'IGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          decoration: BoxDecoration(
            color: Color(0xffD9D9D9),
          ),
          height: 40.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableText(
                text: 'Fabric',
                textStyle: TextStyle(
                    color: Color(0xff0A0A0A),
                    fontSize: ScreenUtil().setSp(16),
                    fontWeight: FontWeight.w600),
                fontFamily: AppFont.poppins,
              ),
            ],
          ),
        ),
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ReusableText(
                    text: 'Price: No Limit',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(12),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'CGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'SGST / UTGST (%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 130.w,
                    child: ReusableText(
                      text: 'IGST(%)',
                      textStyle: TextStyle(
                          color: Color(0xff0A0A0A),
                          fontSize: ScreenUtil().setSp(14),
                          fontWeight: FontWeight.w600),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableText(
                    text: '6.0%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '2.5%',
                    textStyle: TextStyle(
                        color: Color(0xff636363),
                        fontSize: ScreenUtil().setSp(14),
                        fontWeight: FontWeight.w500),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
