// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class BusinessDetailsOnboarding extends HookWidget with ValidationMixin {
  const BusinessDetailsOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final _registrationNo = useTextEditingController();
    final _gstNumber = useTextEditingController();
    final _panNumber = useTextEditingController();
    var _form = useListenable(businessProfileOnboardingForm);
    final tablet = useListenable(isTablet);

    useEffect(() {
      _registrationNo.text = _form.value.registrationNumber ?? '';
      _gstNumber.text = _form.value.gstNumber ?? '';
      _panNumber.text = _form.value.panNumber ?? '';
      return () {};
    }, []);

    return Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
            border: Border.all(
              color: Color(0xffE8E6EA),
            ),
            borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColor.pinkButton,
                  radius: 36.r,
                  child: ReusableImage(
                    imageUrl: _form.value.businessShopPicture,
                    height: 100.h,
                    assetsImageName: PngImages.quesMarkImg,
                    width: 100.w,
                    borderRadius: BorderRadius.circular(100.r),
                    boxFit: BoxFit.cover,
                    gaplessPlayback: true,
                    reusableImageType: _form.value.businessShopPicture != null
                        ? ReusableImageType.Network
                        : ReusableImageType.Assets,
                  ),
                ),
                SizedBox(
                  width: 20.w,
                ),
                ReusableText(
                  text: "Business Profile",
                  textStyle: TextStyle(
                    fontSize: 22.sp,
                    color: Color(0xff252836),
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30.h,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: ReusableText(
                text: "Business Details (Optional)",
                textStyle: TextStyle(
                  fontSize: tablet.value ? 18.sp : 16.sp,
                  color: Color(0xff252836),
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'CIN NO./Business Registration Number',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              hintText: 'Business Registration Number',
              controller: _registrationNo,
              onChanged: (value) {
                _form.value.registrationNumber = value;
                _form.notifyListeners();
              },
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
              height: tablet.value ? 18.h : 15.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'GST Number',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              hintText: 'GST Number',
              controller: _gstNumber,
              onChanged: (value) {
                _form.value.gstNumber = value;
                _form.notifyListeners();
              },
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
              height: tablet.value ? 18.h : 15.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'PAN Number',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              hintText: 'PAN Number',
              controller: _panNumber,
              onChanged: (value) {
                _form.value.panNumber = value;
                _form.notifyListeners();
              },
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
          ],
        ));
  }
}
