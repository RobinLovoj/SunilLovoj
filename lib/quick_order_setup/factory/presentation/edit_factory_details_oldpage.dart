// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class EditFactoryDetailsPage extends HookWidget {
  const EditFactoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _oldVisible = useState<bool>(true);
    var _newVisible = useState<bool>(true);
    var _cnfrmVisible = useState<bool>(true);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Edit Factory Details',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Factory Name',
                  excludedLabelStyle: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                  ),
                  boderRadius: 15.w,
                  hintText: 'Factory Name',
                  onChanged: (value) {},
                  onFieldSubmitted: (p0) {},
                  focusedBorderColor: AppColor.pinkButton,
                  color: Color(0xffe8e6ea),
                  enableBorderColor: Color(0xffe8e6ea),
                  hintColor: Color(0xff8C8C8C),
                  borderWidth: 1.w,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    ),
                  ),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(height: 58.h, child: SizedBox.shrink()),
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Factory Email',
                  excludedLabelStyle: TextStyle(
                    fontFamily: AppFont.poppins,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                  ),
                  boderRadius: 15.w,
                  hintText: 'abc@gmail.com',
                  onChanged: (value) {},
                  onFieldSubmitted: (p0) {},
                  focusedBorderColor: AppColor.pinkButton,
                  color: Color(0xffe8e6ea),
                  enableBorderColor: Color(0xffe8e6ea),
                  hintColor: Color(0xff8C8C8C),
                  borderWidth: 1.w,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    ),
                  ),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(height: 58.h, child: SizedBox.shrink()),
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableButton(
                    isBoxDecoration: false,
                    hight: 43.h,
                    width: 380.w,
                    elevation: WidgetStatePropertyAll(0),
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    onPressed: () async {},
                    text: "Verify Email Address with OTP",
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Contact Number',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    hintText: 'Enter Contact Number',
                    onChanged: (value) {},
                    onFieldSubmitted: (p0) {},
                    focusedBorderColor: AppColor.pinkButton,
                    color: Color(0xffe8e6ea),
                    enableBorderColor: Color(0xffe8e6ea),
                    hintColor: Color(0xff8C8C8C),
                    borderWidth: 1.w,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(top: 5.h),
                      child: SizedBox(
                          width: 100.w,
                          child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: IntlPhoneField(
                                showDropdownIcon: false,
                                decoration: InputDecoration(
                                  suffixIcon: const Icon(Icons.arrow_drop_down_outlined),
                                  counter: const Offstage(),
                                  disabledBorder: InputBorder.none,
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(top: 15.h),
                                ),
                                initialCountryCode: '91',
                                onChanged: (phone) {
                                  print(phone.completeNumber);
                                },
                              ))),
                    )),
                SizedBox(
                  height: 15.h,
                ),
                ReusableButton(
                    isBoxDecoration: false,
                    hight: 43.h,
                    width: 380.w,
                    elevation: WidgetStatePropertyAll(0),
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    onPressed: () async {},
                    text: "Verify Phone Number with OTP",
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                    obscureText: _oldVisible.value,
                    isLabelExcluded: true,
                    excludedLabelText: 'Old Password',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    hintText: '*******',
                    onChanged: (value) {},
                    onFieldSubmitted: (p0) {},
                    focusedBorderColor: AppColor.pinkButton,
                    color: Color(0xffe8e6ea),
                    enableBorderColor: Color(0xffe8e6ea),
                    hintColor: Color(0xff8C8C8C),
                    borderWidth: 1.w,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      ),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        _oldVisible.value = !_oldVisible.value;
                        _oldVisible.notifyListeners();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(
                          height: 58.h,
                          child: ReusableSvg(
                            imageName: _oldVisible.value ? SvgImages.hidePassword : SvgImages.showPassword,
                          ),
                        ),
                      ),
                    ),
                    prefixIcon: ReusableSvg(imageName: SvgImages.passwordKey)),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                    obscureText: _newVisible.value,
                    isLabelExcluded: true,
                    excludedLabelText: 'Enter New Password',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    hintText: '*******',
                    onChanged: (value) {},
                    onFieldSubmitted: (p0) {},
                    focusedBorderColor: AppColor.pinkButton,
                    color: Color(0xffe8e6ea),
                    enableBorderColor: Color(0xffe8e6ea),
                    hintColor: Color(0xff8C8C8C),
                    borderWidth: 1.w,
                    inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      ),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        _newVisible.value = !_newVisible.value;
                        _newVisible.notifyListeners();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(
                          height: 58.h,
                          child: ReusableSvg(
                            imageName: _newVisible.value ? SvgImages.hidePassword : SvgImages.showPassword,
                          ),
                        ),
                      ),
                    ),
                    prefixIcon: ReusableSvg(imageName: SvgImages.passwordKey)),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                    obscureText: _cnfrmVisible.value,
                    isLabelExcluded: true,
                    excludedLabelText: 'Confirm Password',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    hintText: '*******',
                    onChanged: (value) {},
                    onFieldSubmitted: (p0) {},
                    focusedBorderColor: AppColor.pinkButton,
                    color: Color(0xffe8e6ea),
                    enableBorderColor: Color(0xffe8e6ea),
                    hintColor: Color(0xff8C8C8C),
                    borderWidth: 1.w,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      ),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        _cnfrmVisible.value = !_cnfrmVisible.value;
                        _cnfrmVisible.notifyListeners();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(
                          height: 58.h,
                          child: ReusableSvg(
                            imageName: _cnfrmVisible.value ? SvgImages.hidePassword : SvgImages.showPassword,
                          ),
                        ),
                      ),
                    ),
                    prefixIcon: ReusableSvg(imageName: SvgImages.passwordKey)),
                SizedBox(
                  height: 15.h,
                ),
                ReusableRichText(
                  richData: [
                    RichTextModel(
                      text: 'Password must contain ',
                      textColor: AppColor.black,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    RichTextModel(
                      text: '6 letter alphabet and number',
                      textColor: Color(0xffF61731),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                SizedBox(
                  height: 38.h,
                ),
                ReusableButton(
                  onPressed: () {},
                  width: 260,
                  hight: 52,
                  buttonBackgroundColor: Color(0xffF603D0),
                  borderSideColor: Color(0xffF603D0),
                  text: "Update Password",
                  textColor: Colors.white,
                ),
                SizedBox(
                  height: 38.h,
                ),
                ReusableButton(
                  onPressed: () {},
                  width: 137,
                  hight: 52,
                  buttonBackgroundColor: Color(0xffF603D0),
                  borderSideColor: Color(0xffF603D0),
                  text: "Save",
                  textColor: Colors.white,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
