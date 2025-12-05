// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class BusinessProfileAddressOnboarding extends HookWidget with ValidationMixin {
  const BusinessProfileAddressOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final ownerAddress1 = useTextEditingController();
    final ownerAddress2 = useTextEditingController();
    var _form = useListenable(businessProfileOnboardingForm);
    final tablet = useListenable(isTablet);

    useEffect(() {
      ownerAddress1.text = _form.value.businessAddress1 ?? '';
      ownerAddress2.text = _form.value.businessAddress2 ?? '';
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 36.r,
                  backgroundColor: AppColor.pinkButton,
                  child: ReusableImage(
                    imageUrl: _form.value.businessShopPicture,
                    height: 100.h,
                    assetsImageName: PngImages.quesMarkImg,
                    width: 100.w,
                    boxFit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(100.r),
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
              height: 20.h,
            ),
            ReusableText(
              text: "Business Address",
              textStyle: TextStyle(
                fontSize: 22.sp,
                color: Color(0xff252836),
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(
              height: 25.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'Owner Address Line #1',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontSize: tablet.value ? 18.h : 14.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
                color: Colors.black,
              ),
              fillColor: Color(0xffFFFFFF),
              hintText: 'Enter House/flat/Floor No.',
              controller: ownerAddress1,
              onChanged: (value) {
                _form.value.businessAddress1 = value;
                _form.notifyListeners();
              },
              hintColor: Color(0xffA4A4A4),
              boderRadius: 15.r,
              color: Color(0xffA4A4A4),
            ),
            SizedBox(
              height: tablet.value ? 15.h : 10.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'Owner Address Line #2',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
                color: Colors.black,
              ),
              fillColor: Color(0xffFFFFFF),
              hintText: getTranslated('Apartment/Road/Area(Optional)', context),
              controller: ownerAddress2,
              onChanged: (value) {
                _form.value.businessAddress2 = value;
                _form.notifyListeners();
              },
              hintColor: Color(0xffA4A4A4),
              boderRadius: 15.r,
              color: Color(0xffA4A4A4),
            ),
            SizedBox(
              height: tablet.value ? 15.h : 10.h,
            ),

            // csc ui
            CscWidget(
              city: _form.value.city,
              country: _form.value.country,
              pincode: _form.value.cityPinCode,
              state: _form.value.state,
              onPincodeChange: (value) {
                _form.value.cityPinCode = value;
                _form.notifyListeners();
              },
              onCountryChange: (value) {
                _form.value.country = value;
                _form.notifyListeners();
              },
              onStateChange: (value) {
                _form.value.state = value;
                _form.notifyListeners();
              },
              onCityChange: (value) {
                _form.value.city = value;
                _form.notifyListeners();
              },
            ),
          ],
        ));
  }
}
