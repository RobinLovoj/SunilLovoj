// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
import 'package:flutter/material.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';

import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/aap_widgets/reusable_button/reusable_button.dart';

class SettlementPage extends StatelessWidget {
  SettlementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Settlement',
          color: Color(0xff0E0E0E),
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(
                  height: 20,
                ),
                physics: ScrollPhysics(),
                shrinkWrap: true,
                itemCount: settlementList.length,
                itemBuilder: (BuildContext context, int index) => Container(
                  padding: EdgeInsets.all(20),
                  width: 289.w,
                  height: 320.h,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadiusDirectional.circular(
                        32,
                      ),
                      border: Border.all(color: Color(0xffE0E0E0), width: 1),
                      boxShadow: [BoxShadow(offset: Offset(0, 4), color: Color(0xFF0000000D).withValues(alpha: 0.05))]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: settlementList[index].title,
                        color: Color(0xff000000),
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      ReusableText(
                        text: settlementList[index].subTitle,
                        color: Color(0xff000000),
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(
                        height: 14.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Stack(
                            children: [
                              Container(
                                height: 20.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(68.w),
                                  color: Color(0xffEDEDED),
                                ),
                                width: MediaQuery.sizeOf(context).width * 0.68,
                              ),
                              Positioned(
                                top: 1.5,
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: Color(0xff009F10), borderRadius: BorderRadius.circular(68.w)),
                                  height: 17.sp,
                                  width: (((MediaQuery.sizeOf(context).width * 0.68) / 4) *
                                      settlementList[index].roleLength),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            child: ReusableText(
                              text: '${settlementList[index].roleLength}',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff0000000),
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                        ],
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   children: [
                      //     Container(
                      //       height: 17.h,
                      //       width: MediaQuery.sizeOf(context).width * 0.74,
                      //       decoration: BoxDecoration(
                      //           color: Color(0xff009F10),
                      //           border: Border.all(
                      //             color: Color(0xff009F10),
                      //           ),
                      //           borderRadius: BorderRadius.circular(68)),
                      //     ),
                      //   ],
                      // ),
                      SizedBox(
                        height: 7.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: settlementList[index].price,
                            color: Color(0xFF000000),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                          ReusableText(
                            text: settlementList[index].subPrice,
                            color: Color(0xFF000000),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 14.h,
                      ),
                      ReusableText(
                        text: settlementList[index].status,
                        color: Color(0xff000000),
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: settlementList[index].days,
                            color: Color(0xFF000000),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                          SizedBox(
                            width: 30.h,
                          ),
                          ReusableText(
                            text: settlementList[index].time,
                            color: Color(0xFF000000),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 32.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableButton(
                            isBoxDecoration: true,
                            width: 139.w,
                            hight: 49.h,
                            onPressed: () {},
                            text: 'Settlement',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColor: AppColor.whiteText,
                            borderSideColor: AppColor.pinkButtonShadowColor,
                            fontFamily: AppFont.poppins,
                          ),
                          ReusableButton(
                            isBoxDecoration: true,
                            width: 139.w,
                            hight: 49.h,
                            onPressed: () {},
                            text: 'Contact Seller',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColor: AppColor.whiteText,
                            borderSideColor: AppColor.pinkButtonShadowColor,
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          )),
    );
  }

  List<SettlementData> settlementList = [
    SettlementData(
        roleLength: 2,
        title: 'Fabric House',
        subTitle: 'Available Creduit',
        price: '40,000',
        subPrice: '450',
        days: '2 Days',
        time: '12:00:00',
        status: 'Available Time'),
    SettlementData(
        roleLength: 3,
        title: 'Shree Synthetics',
        subTitle: 'Apply Creduit',
        price: '20,000',
        subPrice: '750',
        days: '1 Days',
        time: '12:00:00',
        status: 'Available Time'),
    SettlementData(
        roleLength: 4,
        title: 'Abhirashi Fabrics',
        subTitle: 'Associated',
        price: '5,000',
        subPrice: '500',
        days: '3 Days',
        time: '12:00:00',
        status: 'Available Time'),
  ];
}

class SettlementData {
  int roleLength;
  String title;
  String subTitle;
  String price;
  String subPrice;
  String time;
  String days;
  String status;
  SettlementData({
    required this.roleLength,
    required this.title,
    required this.subTitle,
    required this.price,
    required this.subPrice,
    required this.time,
    required this.days,
    required this.status,
  });
}
