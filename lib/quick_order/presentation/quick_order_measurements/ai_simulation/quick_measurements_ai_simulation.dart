// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

import '../../../../app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import '../../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../../app/app_bar/reusable_appbar.dart';
import '../../../../app/app_color/app_color.dart';
import '../../../../app/app_font/app_font.dart';

// ignore: must_be_immutable
class QuickMeasurementAiSimulationPage extends StatelessWidget {
  final String gender;
  QuickMeasurementAiSimulationPage({required this.gender});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Quick../Meas../ Ai Simu/${gender}',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24),
        child: Expanded(
          flex: 9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 8,
                child: Column(
                  children: [
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: 'Full Name',
                      excludedLabelStyle: TextStyle(
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      boderRadius: ScreenUtil().setWidth(15),
                      hintText: 'Enter Name Here',
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff8C8C8C),
                      ),
                      onChanged: (value) {},
                      inputType: TextInputType.name,
                      focusedBorderColor: AppColor.pinkButton,
                      color: Color(0xffe8e6ea),
                      enableBorderColor: Color(0xffe8e6ea),
                      hintColor: Color(0xff8C8C8C),
                      borderWidth: ScreenUtil().setWidth(1),
                      border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(ScreenUtil().setWidth(15)),
                          borderSide: BorderSide(
                            width: ScreenUtil().setWidth(1),
                            color: Color(0xffe8e6ea),
                          )),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(
                          height: ScreenUtil().setHeight(58),
                          child: SizedBox.shrink(),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: 'Height',
                          fontSize: 14.33.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Container(
                              width: 161.0,
                              height: 52.0,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      width: 1.w, color: Color(0xffE8E6EA))),
                              child: ReusableDropdown(
                                boderRadius: 15,
                                suffixIcon: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColor.pinkButton,
                                  size: 15,
                                ),
                                hintText: 'Feet',
                                hintColor: AppColor.pinkButton,
                                onChanged: (newValue) {},
                                items: <String>[
                                  '5 feet',
                                  '4 feet',
                                  '3 feet',
                                  '2 feet',
                                ]
                                    .map((e) => DropdownMenuItem<String>(
                                          value: e,
                                          child: Text(e),
                                        ))
                                    .toList(),
                              ),
                            ),
                            SizedBox(width: 20),
                            Container(
                              width: 161.0,
                              height: 52.0,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      width: 1.w, color: Color(0xffE8E6EA))),
                              child: ReusableDropdown(
                                boderRadius: 15,
                                suffixIcon: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColor.pinkButton,
                                  size: 15,
                                ),
                                hintText: 'Inch',
                                hintColor: AppColor.pinkButton,
                                onChanged: (newValue) {},
                                items: <String>[
                                  '0 inch',
                                  '1 inch',
                                  '2 inch',
                                  '3 inch',
                                ]
                                    .map((e) => DropdownMenuItem<String>(
                                          value: e,
                                          child: Text(e),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: 'Weight',
                              fontSize: 14.33.sp,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff000000),
                              fontFamily: AppFont.poppins,
                            ),
                            SizedBox(
                              height: 8.h,
                            ),
                            Container(
                              width: 161.0,
                              height: 52.0,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      width: 1.w, color: Color(0xffE8E6EA))),
                              child: ReusableDropdown(
                                boderRadius: 15,
                                suffixIcon: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColor.pinkButton,
                                  size: 15,
                                ),
                                hintText: 'KG',
                                hintColor: AppColor.pinkButton,
                                onChanged: (newValue) {},
                                items: <String>[
                                  '54 KG',
                                  '14 KG',
                                  '34 KG',
                                  '57 KG',
                                ]
                                    .map((e) => DropdownMenuItem<String>(
                                          value: e,
                                          child: Text(e),
                                        ))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Center(
                      child: ReusableButton(
                        width: 106.w,
                        hight: 52.h,
                        onPressed: () {
                          if (gender == 'Women') {
                            GoRouter.maybeOf(context)?.push(
                                '${AppRouteName.quickMeasurementAiSimulationBMI}/${gender}');
                          } else if (gender == 'Men') {
                            GoRouter.maybeOf(context)?.push(
                                '${AppRouteName.quickMeasurementAiSimulationBMI}/${gender}');
                          }
                        },
                        text: 'Next',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColor.white,
                        fontFamily: AppFont.poppins,
                        borderSideColor: AppColor.pinkButtonShadowColor,
                        buttonBackgroundColor: AppColor.pinkButton,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
