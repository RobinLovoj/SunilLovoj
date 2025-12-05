// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class AddAddressPage extends HookWidget with ValidationMixin {
  AddAddressPage({
    required this.isEdit,
  });
  final String isEdit;

  @override
  Widget build(BuildContext context) {
    var isAccepted = useState<bool>(false);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: isEdit.contains('true') ? 'Edit Address' : 'Add a New Address',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 37.h),
            child: Column(
              children: [
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Full Name',
                  boderRadius: 15.w,
                  hintText: 'Enter Full Name',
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
                  height: 20.h,
                ),
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Mobile Number',
                  keyboard: TextInputType.number,
                  boderRadius: 15.h,
                  hintText: '7024589478',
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
                  inputType: TextInputType.number,
                  validationType: TextFormFieldInputValidationType.MobileNumber,
                  // validator: (p0) => validateMobile(p0),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(height: 58.h, child: SizedBox.shrink()),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                // ReusableTextField(
                //   validationType: TextFormFieldInputValidationType.PinCode,
                //   isLabelExcluded: true,
                //   excludedLabelText: 'Pincode',
                //   keyboard: TextInputType.number,
                //   boderRadius: 15.w,
                //   hintText: '474710',
                //   onChanged: (value) {},
                //   focusedBorderColor: AppColor.pinkButton,
                //   color: Color(0xffe8e6ea),
                //   enableBorderColor: Color(0xffe8e6ea),
                //   hintColor: Color(0xff8C8C8C),
                //   borderWidth: 1.w,
                //   border: OutlineInputBorder(
                //     borderRadius: BorderRadius.circular(15.w),
                //     borderSide: BorderSide(
                //       width: 1.w,
                //       color: Color(0xffe8e6ea),
                //     ),
                //   ),
                //   suffixIcon: Padding(
                //     padding: EdgeInsets.only(right: 10),
                //     child: Container(height: 58.h, child: SizedBox.shrink()),
                //   ),
                // ),
                // SizedBox(
                //   height: 20.h,
                // ),
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Flat, House no, Building',
                  keyboard: TextInputType.number,
                  boderRadius: 15.w,
                  hintText: '145',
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
                  height: 20.h,
                ),
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Area, Street, Sector, Village',
                  boderRadius: 15.w,
                  hintText: 'Village Mau',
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
                  height: 20.h,
                ),
                ReusableTextField(
                  isLabelExcluded: true,
                  excludedLabelText: 'Landmark',
                  boderRadius: 15.w,
                  hintText: 'Bhadoroli Road',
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
                  height: 20.h,
                ),
                CscWidget(
                  axis: Axis.vertical,
                ),
                // ReusableTextField(
                //   isLabelExcluded: true,
                //   excludedLabelText: 'Town/City',
                //   boderRadius: 15.w,
                //   hintText: 'Gwalior',
                //   onChanged: (value) {},
                //   focusedBorderColor: AppColor.pinkButton,
                //   color: Color(0xffe8e6ea),
                //   enableBorderColor: Color(0xffe8e6ea),
                //   hintColor: Color(0xff8C8C8C),
                //   borderWidth: 1.w,
                //   border: OutlineInputBorder(
                //     borderRadius: BorderRadius.circular(15.w),
                //     borderSide: BorderSide(
                //       width: 1.w,
                //       color: Color(0xffe8e6ea),
                //     ),
                //   ),
                //   suffixIcon: Padding(
                //     padding: EdgeInsets.only(right: 10),
                //     child: Container(height: 58.h, child: SizedBox.shrink()),
                //   ),
                // ),
                // SizedBox(
                //   height: 20.h,
                // ),
                // PopOverDropDown(
                //   itemMenuBackgroundColor: Color(0xffffffff),
                //   height: 60.h,
                //   itemHeight: 54.h,
                //   itemMenuWidth: 340.w,
                //   hintText: 'Select Country',
                //   hintTextStyle: TextStyle(
                //     fontSize: 14.sp,
                //     color: Color(0xff747474),
                //     fontWeight: FontWeight.w400,
                //     fontFamily: AppFont.poppins,
                //   ),
                //   borderDecoration: BoxDecoration(
                //     border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                //     borderRadius: BorderRadiusDirectional.circular(15.w),
                //   ),
                //   items: <String>[
                //     'India',
                //     'China',
                //     'Bangladesh',
                //   ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                //   selectedColor: AppColor.pinkButton,
                //   selectedTextColor: Colors.white,
                //   value: _country.value,
                //   onChange: (value) {
                //     _country.value = value;
                //     _country.notifyListeners();
                //   },
                // ),
                // SizedBox(
                //   height: 20.h,
                // ),
                // PopOverDropDown(
                //   itemMenuBackgroundColor: Color(0xffffffff),
                //   height: 60.h,
                //   itemHeight: 54.h,
                //   itemMenuWidth: 340.w,
                //   hintText: 'Select State',
                //   hintTextStyle: TextStyle(
                //     fontSize: 14.sp,
                //     color: Color(0xff747474),
                //     fontWeight: FontWeight.w400,
                //     fontFamily: AppFont.poppins,
                //   ),
                //   borderDecoration: BoxDecoration(
                //     border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                //     borderRadius: BorderRadiusDirectional.circular(15.w),
                //   ),
                //   items: <String>[
                //     'Utter Pradesh',
                //     'Delhi',
                //   ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                //   selectedColor: AppColor.pinkButton,
                //   selectedTextColor: Colors.white,
                //   value: _state.value,
                //   onChange: (value) {
                //     _state.value = value;
                //     _state.notifyListeners();
                //   },
                // ),

                ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: ReusableText(
                        text: 'Make this my Default Address',
                        fontSize: 12.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000000).withValues(alpha: 0.5)),
                    leading: Theme(
                      data: Theme.of(context).copyWith(
                        checkboxTheme: CheckboxThemeData(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: Color(0xffADAFBB),
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      child: Checkbox(
                        activeColor: AppColor.pinkButton,
                        value: isAccepted.value,
                        onChanged: (bool? value) {
                          isAccepted.value = value!;
                        },
                      ),
                    )),
                SizedBox(
                  height: 53.h,
                ),
                SizedBox(
                  width: 190.w,
                  child: ReusableButton(
                    buttonBackgroundColor: isAccepted.value ? AppColor.pinkButton : Colors.grey,
                    borderRadius: 15,
                    loadingColorLeftDot: AppColor.white,
                    loadingColorRightDot: AppColor.white,
                    text: isEdit.contains('true') ? 'Edit Save' : 'Save',
                    onPressed: isAccepted.value ? () {} : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
