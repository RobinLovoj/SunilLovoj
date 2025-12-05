// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

import '../../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../../app/aap_widgets/reusable_image/reusable_svg.dart';
import '../../../../app/app_bar/reusable_appbar.dart';
import '../../../../app/app_color/app_color.dart';
import '../../../../app/app_font/app_font.dart';
import '../../../../app/app_svg_images/svg_images.dart';

// ignore: must_be_immutable
class AiSimulationCheckMeasurementPage extends StatelessWidget {
  final String gender;
  AiSimulationCheckMeasurementPage({required this.gender});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick../Meas../ Ai Simum/${gender}',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ReusableText(
                      text: 'Full Name: Atul',
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF252836),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Row(
                  children: [
                    ReusableText(
                      text: 'Height: 5 ft 4 in',
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF252836),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                Row(
                  children: [
                    ReusableText(
                      text: 'Weight: 50Kg',
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF252836),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30.h,
                ),
                ReusableText(
                  text: 'AI Measurement result',
                  fontFamily: AppFont.poppins,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF252836),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: 'Neck',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: 'Chest\nAround',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                    maxLines: 2,
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          width: 180.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.clip,
                                    text: 'Sleeves\nLength',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                    maxLines: 2,
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: 'Stomach',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          width: 180.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: 'Shoulder\nWidth',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                    maxLines: 2,
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: 'Waist',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF000000),
                                  ),
                                  ReusableText(
                                    text: '15.1 in',
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFFA4A4A4),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ReusableText(
                              text: 'Hips',
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF000000),
                            ),
                            ReusableText(
                              text: '15.1 in',
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFFA4A4A4),
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(width: 29.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 131.w,
                          height: 252.h,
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
              ],
            ),
            Center(
              child: ReusableSvg(
                imageName: SvgImages.accuracyLavel,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableButton(
                  width: 161.w,
                  hight: 52.h,
                  onPressed: () {},
                  text: 'Edit',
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
                  onPressed: () async {
                    await showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            contentPadding: EdgeInsets.zero,
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                    height: 60,
                                    width: MediaQuery.of(context).size.width,
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(left: 24.w),
                                            child: ReusableText(
                                              text: 'Select size',
                                              textStyle: TextStyle(color: Color(0xff0000000), fontSize: 20.sp, fontWeight: FontWeight.w700),
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(right: 24.w),
                                            child: ReusableCloseIcon(
                                              onTap: () {
                                                Navigator.pop(context);
                                              },
                                              iconColor: AppColor.pinkButton,
                                              size: 18.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),
                                Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Abdomen',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF000000),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Flat',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFF603D0),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Average',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Fairly Large',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Large',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Small',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF000000),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Fairly Small',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Average',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Fairly Full',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Full',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Center(
                                    child: Container(
                                  height: 234.h,
                                  width: 292.w,
                                  alignment: Alignment.topRight,
                                  decoration: BoxDecoration(
                                      image: DecorationImage(
                                    fit: BoxFit.fitHeight,
                                    image: CachedNetworkImageProvider(
                                      gender == "Men"
                                          ? 'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702726581692.png'
                                          : 'https://lovoj.s3.amazonaws.com/uploads/QuickOrderImages/1702726553424.png',
                                    ),
                                  )),
                                )),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Hips',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF000000),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Narrow',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Fairly Narrow',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Average',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Fairly Wide',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: 'Wide',
                                            fontFamily: AppFont.poppins,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFFA4A4A4),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 29.h,
                                ),
                                Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: ReusableButton(
                                      hight: 52.h,
                                      width: 228.w,
                                      text: 'Check measurment',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      textColor: AppColor.whiteText,
                                      borderSideColor: AppColor.whiteText,
                                      buttonBackgroundColor: AppColor.pinkText,
                                      fontFamily: AppFont.poppins,
                                      onPressed: () {
                                        Navigator.of(context, rootNavigator: true).pop(true);
                                      },
                                    ))
                              ],
                            ),
                          );
                        });
                  },
                  text: 'Save',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  textColor: AppColor.whiteText,
                  borderSideColor: AppColor.pinkButtonShadowColor,
                  fontFamily: AppFont.poppins,
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
          ],
        ),
      ),
    );
  }
}
