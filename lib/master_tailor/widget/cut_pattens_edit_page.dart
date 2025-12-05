import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/master_tailor/mock_data/master_tailor_mock_data.dart';

class CutPatternsEditPage extends HookWidget {
  CutPatternsEditPage({
    required this.item,
  });
  final CutPatternsList item;

  @override
  Widget build(BuildContext context) {
    final _nameTextController = useTextEditingController(text: item.title);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Edit',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            width: double.maxFinite,
            decoration: BoxDecoration(
                borderRadius: BorderRadiusDirectional.circular(15.w),
                border: Border.all(color: Color(0xff000000).withValues(alpha: 0.20), width: 1.w)),
            child: Column(
              children: [
                ReusableTextField(
                  textFormFiledHeight: 52,
                  controller: _nameTextController,
                  boderRadius: 15.w,
                  focusedBorderColor: AppColor.pinkButton,
                  color: Colors.black.withValues(alpha: 0.17),
                  onChanged: (value) {},
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 22.h),
                  width: double.infinity,
                  height: 164.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusDirectional.circular(10.w),
                    color: Color(0xffF7F7F7),
                    image: item.imageUrl.isNotEmpty
                        ? DecorationImage(
                            fit: BoxFit.cover,
                            image: FileImage(File(
                              item.imageUrl.toString(),
                            )),
                          )
                        : null,
                  ),
                ),
                ReusableButton(
                  isBoxDecoration: true,
                  onPressed: () {
                    ReusableImagePicker().imagePicker(context: context).then(
                      (file) {
                        if (file != null) {
                          item.imageUrl = file;
                        }
                      },
                    );
                  },
                  text: 'Change Image',
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableButton(
                  isBoxDecoration: false,
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  onPressed: () {},
                  width: 137.w,
                  text: 'Save',
                  style: TextStyle(
                      color: AppColor.pinkText,
                      fontFamily: AppFont.poppins,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  buttonBackgroundColor: AppColor.white,
                  textColor: AppColor.pinkText,
                  borderSideColor: AppColor.pinkButton,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
