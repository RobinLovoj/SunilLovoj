// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lovoj/address/mockData/mock_data.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

class OwnFactorySetupOldPage extends HookWidget {
  const OwnFactorySetupOldPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _selectedFactory = useState<int>(0);
    var _addFactory = useState<bool>(false);
    var _passVisible = useState<bool>(true);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Factory Details',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
          child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadiusDirectional.circular(
                      32,
                    ),
                    border: Border.all(color: Color(0xffE0E0E0), width: 1),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 4),
                        color: Color.fromARGB(0, 0, 60, 0),
                      )
                    ]),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableText(
                      text: 'Factory Setup',
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF000000),
                    ),
                    !_addFactory.value
                        ? Container(
                            child: Column(
                              children: [
                                ListView.separated(
                                  shrinkWrap: true,
                                  separatorBuilder: (context, index) => SizedBox(
                                    height: 30.h,
                                  ),
                                  itemCount: factoryDetailsList.length,
                                  itemBuilder: (context, index) {
                                    return ListTile(
                                        onTap: () {
                                          _selectedFactory.value = index;
                                          _selectedFactory.notifyListeners();
                                        },
                                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        title: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[
                                            ReusableText(
                                              text: factoryDetailsList[index].factoryName,
                                              fontFamily: AppFont.poppins,
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF000000),
                                            ),
                                            ReusableText(
                                              text: factoryDetailsList[index].email,
                                              fontFamily: AppFont.poppins,
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF000000),
                                            ),
                                            ReusableText(
                                              text: factoryDetailsList[index].contactNumber,
                                              fontFamily: AppFont.poppins,
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF000000),
                                            )
                                          ],
                                        ),
                                        trailing: Radio(
                                          value: index,
                                          activeColor: AppColor.pinkButton,
                                          groupValue: _selectedFactory.value,
                                          onChanged: (value) {
                                            _selectedFactory.value = index;
                                            _selectedFactory.notifyListeners();
                                          },
                                        ));
                                  },
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                ReusableButton(
                                    isBoxDecoration: false,
                                    hight: 48.h,
                                    onPressed: () {
                                      GoRouter.maybeOf(context)?.push("${AppRouteName.editFactoryDetailsPage}");
                                    },
                                    text: 'Edit Factory Details',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    textColor: AppColor.pinkText,
                                    buttonBackgroundColor: Color(0xFFFFFFFF),
                                    borderSideColor: Color(0xffF603D0),
                                    boderWidth: 1),
                                SizedBox(
                                  height: 20.h,
                                ),
                                ReusableButton(
                                    isBoxDecoration: false,
                                    hight: 48.h,
                                    onPressed: () {
                                      showpop(context: context);
                                    },
                                    text: 'Delete Factory Details',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    textColor: AppColor.pinkText,
                                    buttonBackgroundColor: Color(0xFFFFFFFF),
                                    borderSideColor: Color(0xffF603D0),
                                    boderWidth: 1),
                                SizedBox(
                                  height: 20.h,
                                ),
                              ],
                            ),
                          )
                        : SizedBox(height: 20.h),
                    ReusableButton(
                      isBoxDecoration: true,
                      onPressed: () {
                        _addFactory.value = !_addFactory.value;
                        _addFactory.notifyListeners();
                      },
                      prefixIcon: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                      text: " ADD NEW FACTORY",
                      style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              ),
              _addFactory.value
                  ? Container(
                      padding: REdgeInsets.symmetric(horizontal: 0.w, vertical: 24.h),
                      child: Column(
                        children: [
                          Container(
                            padding: REdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadiusDirectional.circular(
                                  32,
                                ),
                                border: Border.all(color: Color(0xffE0E0E0), width: 1),
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(0, 4),
                                    color: Color.fromARGB(0, 0, 60, 0),
                                  )
                                ]),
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
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  ReusableTextField(
                                    obscureText: _passVisible.value,
                                    boderRadius: 15.w,
                                    hintText: 'Enter Your Password',
                                    inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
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
                                        _passVisible.value = !_passVisible.value;
                                        _passVisible.notifyListeners();
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 10),
                                        child: Container(
                                          height: 58.h,
                                          child: ReusableSvg(
                                            imageName: _passVisible.value ? SvgImages.hidePassword : SvgImages.showPassword,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          ReusableButton(
                              hight: 43.h,
                              width: 137.w,
                              onPressed: () {
                                showpop(context: context);
                              },
                              text: 'Save',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.white,
                              buttonBackgroundColor: Color(0xffF603D0),
                              boderWidth: 1),
                        ],
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      )),
    );
  }

  void showpop({required BuildContext context}) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
          height: 180.h,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: "Confirm",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textStyle: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  ReusableCloseIcon(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    iconColor: AppColor.pinkButton,
                    size: 18.sp,
                  ),
                ],
              ),
              SizedBox(
                height: 14.h,
              ),
              Row(
                children: [
                  ReusableText(
                    maxLines: 2,
                    text: 'Are you really want to Delete \nFactory Details?',
                    color: Color(0xff8C8C8C),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ReusableButton(
                    isBoxDecoration: false,
                    width: 115.w,
                    hight: 52.h,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: 'Yes',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    textColor: AppColor.whiteText,
                    borderSideColor: AppColor.pinkButtonShadowColor,
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableButton(
                    isBoxDecoration: false,
                    width: 115.w,
                    hight: 52.h,
                    onPressed: () {},
                    text: 'No',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    textColor: AppColor.pinkText,
                    fontFamily: AppFont.poppins,
                    borderSideColor: AppColor.pinkButtonShadowColor,
                    buttonBackgroundColor: AppColor.whiteText,
                  ),
                ],
              ),
            ],
          ),
        )).simple();
  }
}
