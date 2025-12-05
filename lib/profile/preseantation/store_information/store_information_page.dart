// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/preseantation/store_information/store_information_mock_data/store_information_mock_data.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class StoreInformationPage extends HookWidget {
  const StoreInformationPage();

  @override
  Widget build(BuildContext context) {
    var _selectedFactory = useState<int>(0);
    var _sameAsBA = useState<String>('');
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: getTranslated('storeinformation', context),
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableTextField(
                boderRadius: 15.w,
                excludedLabelText: 'Store Brand Name',
                isLabelExcluded: true,
                excludedLabelStyle: TextStyle(
                  color: Color(0xff000000),
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                hintText: 'Bijay Sahoo',
                hintStyle: TextStyle(
                  color: Color(0xff8C8C8C),
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(height: 58.h, child: SizedBox.shrink()),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: ReusableText(
                      text: "Store Location",
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: ReusableCheckBox(
                      itemPadding: EdgeInsets.zero,
                      value: _sameAsBA.value,
                      onSelected: (value) {
                        _sameAsBA.value = value;
                        _sameAsBA.notifyListeners();
                      },
                      optionList: [
                        'Same as Business Adress',
                      ],
                      titleFontColor: Color(0xff0E0E0E),
                      titleFontFamily: AppFont.poppins,
                      titleFontSize: 12.sp,
                      titleFontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5.h,
              ),
              ReusableTextField(
                boderRadius: 15.w,
                prefixIcon: ReusableSvg(imageName: SvgImages.personIcon),
                hintText: 'abc@gmail.com',
                hintStyle: TextStyle(
                  color: Color(0xff8C8C8C),
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(height: 58.h, child: SizedBox.shrink()),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 18.h),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffE0E0E0),
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  children: [
                    ReusableText(
                      text: "Multiple Store Details",
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 30.h,
                      ),
                      itemCount: storeDetailList.length,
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
                                  text: storeDetailList[index].name,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                ),
                                ReusableText(
                                  maxLines: 2,
                                  text: storeDetailList[index].address,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF000000),
                                ),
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
                          _storeDetailsPop(context);
                        },
                        text: 'Edit Store Details',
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
                        text: 'Delete Store Details',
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
                        isBoxDecoration: true,
                        onPressed: () {
                          _storeDetailsPop(context);
                        },
                        prefixIcon: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                        text: " ADD NEW STORE",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 18.h),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffE0E0E0),
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  children: [
                    ReusableText(
                      text: "Multiple Factory Details",
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableButton(
                        isBoxDecoration: true,
                        onPressed: () {
                          _factoryDetailsPop(context);
                        },
                        prefixIcon: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                        text: " ADD NEW FACTORY",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 18.h),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  border: Border.all(
                    width: 1.w,
                    color: Color(0xffE0E0E0),
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  children: [
                    ReusableText(
                      text: "Fabric Warehouse Location ",
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableButton(
                        hight: 56.h,
                        isBoxDecoration: true,
                        onPressed: () {
                          _fabricStockLocationDetailsPop(context);
                        },
                        prefixIcon: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                        text: " ADD NEW FABRIC STOCK \nLOCATION",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 60.h,
              ),
              Center(
                  child: ReusableButton(
                      isBoxDecoration: true,
                      onPressed: () {},
                      text: "Save",
                      fontFamily: AppFont.poppins,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700)),
              SizedBox(
                height: 40.h,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _storeDetailsPop(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: HookBuilder(builder: (context) {
          var isAccepted = useState<bool>(false);
          var _country = useState<String>('');
          var _state = useState<String>('');
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Store Details",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff242424),
                          fontWeight: FontWeight.w500,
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
                    height: 20.h,
                  ),
                  Column(
                    children: [
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Store Name',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Enter Full Name',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Store Email',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'abc@gmail.com',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #1',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'Flat, House no. ,Building',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #2',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Area, Street, Village',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Landmark',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Bhadoroli Road',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Town/City',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Gwalior',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        validationType: TextFormFieldInputValidationType.PinCode,
                        isLabelExcluded: true,
                        excludedLabelText: 'Pincode',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: '474710',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Country',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select Country',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'India',
                          'China',
                          'Bangladesh',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _country.value,
                        onChange: (value) {
                          _country.value = value;
                          _country.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'State',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select State',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'Utter Pradesh',
                          'Delhi',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _state.value,
                        onChange: (value) {
                          _state.value = value;
                          _state.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 53.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableButton(
                            width: 75.w,
                            hight: 28.h,
                            buttonBackgroundColor: AppColor.pinkButton,
                            borderRadius: 8,
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            text: 'SAVE',
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          ReusableButton(
                            buttonBackgroundColor: Colors.grey,
                            borderRadius: 8,
                            width: 75.w,
                            hight: 28.h,
                            text: 'CANCEL',
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        })).simple();
  }

  void _factoryDetailsPop(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: HookBuilder(builder: (context) {
          var isAccepted = useState<bool>(false);
          var _country = useState<String>('');
          var _state = useState<String>('');
          var _sameAsCheckBox = useState<String>('');
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Factory Details",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff242424),
                          fontWeight: FontWeight.w500,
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
                    height: 20.h,
                  ),
                  Column(
                    children: [
                      ReusableCheckBox(
                        value: _sameAsCheckBox.value,
                        itemPadding: EdgeInsets.zero,
                        onSelected: (value) {
                          _sameAsCheckBox.value = value;
                          _sameAsCheckBox.notifyListeners();
                        },
                        optionList: [
                          'Same as Store Details',
                        ],
                        titleFontColor: Color(0xff0E0E0E),
                        titleFontFamily: AppFont.poppins,
                        titleFontSize: 10.sp,
                        titleFontWeight: FontWeight.w400,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Factory Name',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Enter Factory Name',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Factory Email',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'abc@gmail.com',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #1',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'Flat, House no. ,Building',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #2',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Area, Street, Village',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Landmark',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Bhadoroli Road',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Town/City',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Gwalior',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        validationType: TextFormFieldInputValidationType.PinCode,
                        isLabelExcluded: true,
                        excludedLabelText: 'Pincode',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: '474710',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Country',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF0000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select Country',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'India',
                          'China',
                          'Bangladesh',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _country.value,
                        onChange: (value) {
                          _country.value = value;
                          _country.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'State',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select State',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'Utter Pradesh',
                          'Delhi',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _state.value,
                        onChange: (value) {
                          _state.value = value;
                          _state.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 53.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableButton(
                            width: 75.w,
                            hight: 28.h,
                            buttonBackgroundColor: AppColor.pinkButton,
                            borderRadius: 8,
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            text: 'SAVE',
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          ReusableButton(
                            buttonBackgroundColor: Colors.grey,
                            borderRadius: 8,
                            width: 75.w,
                            hight: 28.h,
                            text: 'CANCEL',
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        })).simple();
  }

  void _fabricStockLocationDetailsPop(context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: HookBuilder(builder: (context) {
          var isAccepted = useState<bool>(false);
          var _country = useState<String>('');
          var _state = useState<String>('');
          var _sameAsCheckBox = useState<String>('');
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Fabric Warehouse Location Details",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Color(0xff242424),
                          fontWeight: FontWeight.w500,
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
                    height: 20.h,
                  ),
                  Column(
                    children: [
                      ReusableCheckBox(
                        value: _sameAsCheckBox.value,
                        itemPadding: EdgeInsets.zero,
                        onSelected: (value) {
                          _sameAsCheckBox.value = value;
                          _sameAsCheckBox.notifyListeners();
                        },
                        optionList: [
                          'Same as Store Details',
                        ],
                        titleFontColor: Color(0xff0E0E0E),
                        titleFontFamily: AppFont.poppins,
                        titleFontSize: 10.sp,
                        titleFontWeight: FontWeight.w400,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Warehouse Location Name',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Enter Warehouse Location Name',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Warehouse Location Email',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'abc@gmail.com',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #1',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: 'Flat, House no. ,Building',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #2',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Area, Street, Village',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Landmark',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Bhadoroli Road',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        isLabelExcluded: true,
                        excludedLabelText: 'Town/City',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        hintText: 'Gwalior',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      ReusableTextField(
                        boderRadius: 9.w,
                        textFormFiledHeight: 48.h,
                        validationType: TextFormFieldInputValidationType.PinCode,
                        isLabelExcluded: true,
                        excludedLabelText: 'Pincode',
                        excludedLabelStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000),
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                        keyboard: TextInputType.number,
                        hintText: '474710',
                        hintStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        onChanged: (value) {},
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
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'Country',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF0000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select Country',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'India',
                          'China',
                          'Bangladesh',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _country.value,
                        onChange: (value) {
                          _country.value = value;
                          _country.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: 'State',
                            fontFamily: AppFont.poppins,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      PopOverDropDown(
                        height: 42.h,
                        itemHeight: 54.h,
                        itemMenuWidth: 270.w,
                        hintText: 'Select State',
                        hintTextStyle: TextStyle(
                          fontSize: 10.sp,
                          color: Color(0xff000000).withValues(alpha: 0.5),
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        items: <String>[
                          'Utter Pradesh',
                          'Delhi',
                        ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                        selectedColor: AppColor.pinkButton,
                        selectedTextColor: Colors.white,
                        borderRadius: 9.w,
                        value: _state.value,
                        onChange: (value) {
                          _state.value = value;
                          _state.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 53.h,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableButton(
                            width: 75.w,
                            hight: 28.h,
                            buttonBackgroundColor: AppColor.pinkButton,
                            borderRadius: 8,
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            text: 'SAVE',
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          ReusableButton(
                            buttonBackgroundColor: Colors.grey,
                            borderRadius: 8,
                            width: 75.w,
                            hight: 28.h,
                            text: 'CANCEL',
                            fontSize: 10.sp,
                            fontFamily: AppFont.poppins,
                            onPressed: isAccepted.value ? () {} : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        })).simple();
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
          height: 160.h,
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
                    text: 'Are you really want to Delete \nStore Details?',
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
