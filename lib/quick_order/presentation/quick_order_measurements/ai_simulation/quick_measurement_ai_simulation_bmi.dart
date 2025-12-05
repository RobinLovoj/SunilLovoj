// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/quick_order/mock_data/mock_data.dart';

import '../../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../../app/app_bar/reusable_appbar.dart';
import '../../../../app/app_color/app_color.dart';
import '../../../../app/app_font/app_font.dart';

// ignore: must_be_immutable
class QuickMeasurementAiSimulationBMIPage extends StatelessWidget {
  final String gender;
  QuickMeasurementAiSimulationBMIPage({required this.gender});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: '${gender}',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24),
          child: Column(
            children: [
              Expanded(
                flex: 7,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        separatorBuilder: (
                          context,
                          index,
                        ) =>
                            SizedBox(
                          height: 10.h,
                        ),
                        itemCount: gender == "Men"
                            ? menAiSimulationList.length
                            : womenAiSimulationList.length,
                        itemBuilder: (context, index) {
                          MenAiSimulationList item = gender == "Men"
                              ? menAiSimulationList[index]
                              : womenAiSimulationList[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: item.title,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                                fontFamily: AppFont.poppins,
                              ),
                              ListView.builder(
                                shrinkWrap: true,
                                itemCount: item.subtitle.length,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, innerINdex) {
                                  return ReusableText(
                                    text: item.subtitle[innerINdex],
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xffA4A4A4),
                                    fontFamily: AppFont.poppins,
                                  );
                                },
                              )
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 29.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 216,
                          height: 389.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.w),
                            image: DecorationImage(
                              fit: BoxFit.fitHeight,
                              image: CachedNetworkImageProvider(
                                gender == "Men"
                                    ? 'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702726581692.png'
                                    : 'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702726553424.png',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 30.h),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        ReusableButton(
                          isBoxDecoration: true,
                          width: 228.w,
                          hight: 52.h,
                          onPressed: () {
                            GoRouter.maybeOf(context)!.push(
                                "${AppRouteName.aiSimulationPage}/$gender");
                          },
                          text: 'Check measurment',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.whiteText,
                          borderSideColor: AppColor.pinkButtonShadowColor,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        ReusableButton(
                          isBoxDecoration: true,
                          width: 161.w,
                          hight: 52.h,
                          onPressed: () {},
                          text: 'Back',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.white,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          )),
    );
  }
}
