// ignore_for_file: unused_field, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';


class CustomerCoupnsMailPage extends HookWidget with ValidationMixin {
  CustomerCoupnsMailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final _couponName = useTextEditingController();
    final _couponcode = useTextEditingController();
    final _startDate = useTextEditingController();
    final _endDate = useTextEditingController();
    final _formkey = useFormKey();

    void _showIOS_DatePicker(
      BuildContext context, {
      String type = 'start',
    }) {
      showCupertinoModalPopup(
        context: context,
        builder: (_) => Container(
          height: 170.h,
          color: Color.fromARGB(255, 255, 255, 255),
          child: Column(
            children: [
              Container(
                height: ScreenUtil().setHeight(170),
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: DateTime.now(),
                  onDateTimeChanged: (val) {
                    String pickedDateString = DateFormat('yyyy-MM-dd').format(val);

                    if (type == "start") {
                      _startDate.text = pickedDateString;
                    } else {
                      _endDate.text = pickedDateString;
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Coupon Code",
          fontSize: 18.sp,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: HookBuilder(builder: (context) {
            var _discountType = useState<String?>(null);

            return Container(
              child: Form(
                key: _formkey,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 30,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: ScreenUtil().setHeight(40),
                      ),
                      ReusableText(
                          textAlign: TextAlign.left,
                          text: "Coupon Name",
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: ScreenUtil().setSp(14)),
                      SizedBox(height: ScreenUtil().setHeight(7)),
                      SizedBox(
                        width: double.infinity,
                        child: ReusableTextField(
                          boderRadius: 10.w,
                          color: AppColor.pinkButton,
                          controller: _couponName,
                          hintText: "Enter Coupon Name",
                          hintStyle: TextStyle(
                            color: Color(0xff747474),
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      ReusableText(
                          text: "Coupon Code",
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          fontSize: ScreenUtil().setSp(
                            14,
                          )),
                      SizedBox(height: ScreenUtil().setHeight(7)),
                      SizedBox(
                        width: double.infinity,
                        child: ReusableTextField(
                          boderRadius: 10.w,
                          color: AppColor.pinkButton,
                          controller: _couponcode,
                          hintText: "Enter Coupon Code",
                          hintStyle: TextStyle(
                            color: Color(0xff747474),
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      ReusableText(
                        text: "Discount Type",
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontSize: ScreenUtil().setSp(14),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(7)),
                      SizedBox(
                        width: double.infinity,
                        child: PopOverDropDown(
                          itemMenuWidth: 340.w,
                          itemHeight: 55.h,
                          borderDecoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.w),
                            border: Border.all(
                              width: 1.w,
                              color: AppColor.pinkButton,
                            ),
                          ),
                          suffixIcon: Icon(
                            Icons.arrow_forward_ios,
                            size: 16.sp,
                            color: Color(0xffEE03C9),
                          ),
                          items: <String>['50', '20']
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          hintText: 'Select a Discount Type',
                          value: _discountType.value ?? '',
                          hintTextStyle: TextStyle(color: Color(0xff747474), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
                          onChange: (value) {
                            _discountType.value = value;
                            _discountType.notifyListeners();
                          },
                        ),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(10)),
                      ReusableText(text: "Discount Rate", fontFamily: AppFont.poppins, fontWeight: FontWeight.w500, color: Colors.black, fontSize: ScreenUtil().setSp(14)),
                      SizedBox(height: ScreenUtil().setHeight(7)),
                      SizedBox(
                        width: double.infinity,
                        child: ReusableTextField(
                          boderRadius: 10.w,
                          color: AppColor.pinkButton,
                          hintText: "Enter Discount Rate(% or Flat Rate)",
                          hintStyle: TextStyle(color: Color(0xff747474), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
                          suffixIcon: Container(
                            width: 60.w,
                            height: 47.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.w),
                              color: Color(0xffd9d9d9),
                            ),
                            child: Center(
                              child: ReusableText(
                                text: "%",
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff8c8c8c),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: ScreenUtil().setHeight(20)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(text: "Start Date", fontFamily: AppFont.poppins, fontWeight: FontWeight.w500, color: Colors.black, fontSize: ScreenUtil().setSp(14)),
                              SizedBox(height: ScreenUtil().setHeight(7)),
                              SizedBox(
                                width: 150.w,
                                child: ReusableTextField(
                                  boderRadius: ScreenUtil().setWidth(15),
                                  hintText: 'Select Start Date',
                                  hintStyle: TextStyle(color: Color(0xff747474), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                  readOnly: true,
                                  controller: _startDate,
                                  focusedBorderColor: AppColor.pinkButton,
                                  color: Color(0xffe8e6ea),
                                  enableBorderColor: Color(0xffe8e6ea),
                                  hintColor: Color(0xff8C8C8C),
                                  borderWidth: ScreenUtil().setWidth(1),
                                  onTap: () {
                                    _showIOS_DatePicker(context);
                                  },
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(ScreenUtil().setWidth(15)),
                                      borderSide: BorderSide(
                                        width: ScreenUtil().setWidth(1),
                                        color: Color(0xffe8e6ea),
                                      )),
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(right: 10),
                                    child: Container(
                                      height: ScreenUtil().setHeight(58),
                                      child: ReusableSvg(
                                          onTap: () {
                                            _showIOS_DatePicker(context);
                                          },
                                          imageName: SvgImages.calender),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(text: "End Date", fontFamily: AppFont.poppins, fontWeight: FontWeight.w500, color: Colors.black, fontSize: ScreenUtil().setSp(14)),
                              SizedBox(height: ScreenUtil().setHeight(7)),
                              SizedBox(
                                width: 150.w,
                                child: ReusableTextField(
                                  boderRadius: ScreenUtil().setWidth(15),
                                  hintText: 'Select End Date',
                                  hintStyle: TextStyle(color: Color(0xff747474), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                  readOnly: true,
                                  controller: _endDate,
                                  focusedBorderColor: AppColor.pinkButton,
                                  color: Color(0xffe8e6ea),
                                  enableBorderColor: Color(0xffe8e6ea),
                                  hintColor: Color(0xff8C8C8C),
                                  borderWidth: ScreenUtil().setWidth(1),
                                  onTap: () {
                                    _showIOS_DatePicker(context, type: 'end');
                                  },
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(ScreenUtil().setWidth(15)),
                                      borderSide: BorderSide(
                                        width: ScreenUtil().setWidth(1),
                                        color: Color(0xffe8e6ea),
                                      )),
                                  suffixIcon: Padding(
                                    padding: EdgeInsets.only(right: 10),
                                    child: Container(
                                      height: ScreenUtil().setHeight(58),
                                      child: ReusableSvg(
                                          onTap: () {
                                            _showIOS_DatePicker(context, type: 'end');
                                          },
                                          imageName: SvgImages.calender),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: ScreenUtil().setHeight(30)),
                      Center(
                        child: ReusableButton(
                          borderRadius: 15.w,
                          width: 143.w,
                          hight: 56.h,
                             loadingColorLeftDot: AppColor.white,
                          loadingColorRightDot: AppColor.white,
                          isBoxDecoration: true,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          onPressed: () {},
                          text: "Send Email",
                          fontFamily: AppFont.poppins,
                          fontSize: ScreenUtil().setSp(16),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
