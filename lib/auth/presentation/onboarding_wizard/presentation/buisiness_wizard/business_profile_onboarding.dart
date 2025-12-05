// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_phone_field/reusable_phone_field.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class BusinessProfileOnboarding extends HookWidget with ValidationMixin {
  const BusinessProfileOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    var isChecked = useState<bool>(true);
    var countryCode = useState<String>('91');
    final _contactNumber = useTextEditingController();
    final _businessName = useTextEditingController();
    final _businessEmail = useTextEditingController();
    final _stockname = useTextEditingController();
    final _stockEmail = useTextEditingController();
    final _addressLine = useTextEditingController();

    var _form = useListenable(businessProfileOnboardingForm);
    final tablet = useListenable(isTablet);

    useEffect(() {
      _businessName.text = _form.value.businessName ?? '';
      _businessEmail.text = _form.value.businessEmail ?? '';
      _contactNumber.text = _form.value.mobNumber ?? '';
      return () {};
    }, []);

    return Container(
        width: double.maxFinite,
        margin: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 24.h,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 24.h,
        ),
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
                Container(
                  alignment: Alignment.topLeft,
                  height: 80.h,
                  width: 80.w,
                  child: Stack(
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
                          reusableImageType:
                              _form.value.businessShopPicture != null
                                  ? ReusableImageType.Network
                                  : ReusableImageType.Assets,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: () {
                            ReusableImagePicker()
                                .imagePicker(context: context, isPDF: false)
                                .then((file) {
                              if (file != null) {
                                BlocProvider.of<ProfileBloc>(context)
                                    .personalPhoto(file, false, (img) {
                                  _form.value.businessShopPicture = img;
                                  _form.notifyListeners();
                                });
                              }
                            }).catchError((e) {
                              print("Error capturing image $e");
                            });
                          },
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Colors.white),
                            child: ReusableSvg(imageName: SvgImages.camera),
                          ),
                        ),
                      ),
                    ],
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
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'Business Name',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              hintText: 'Enter Business Name',
              controller: _businessName,
              onChanged: (value) {
                _form.value.businessName = value;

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
                padding: EdgeInsets.only(right: 10.w),
                child: Container(height: 58.h, child: SizedBox.shrink()),
              ),
            ),
            SizedBox(
              height: tablet.value ? 20.h : 15.h,
            ),
            ReusableTextField(
              isLabelExcluded: true,
              excludedLabelText: 'Business Email',
              textFormFiledHeight: tablet.value ? 57.h : 47.h,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              hintText: 'Enter Business Email',
              controller: _businessEmail,
              onChanged: (value) {
                _form.value.businessEmail = value;
                _form.notifyListeners();
              },
              // validator: (p0) => isEmailValid(email: p0),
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
              height: tablet.value ? 20.h : 15.h,
            ),
            // ReusableButton(
            //     isBoxDecoration: false,
            //     hight: 43.h,
            //     width: 380.w,
            //     elevation: MaterialStatePropertyAll(0),
            //     shadowColor: MaterialStatePropertyAll(Colors.transparent),
            //     onPressed: () async {},
            //     text: "Verify Email Address with OTP",
            //     fontFamily: AppFont.poppins,
            //     fontSize: 16.sp,
            //     fontWeight: FontWeight.w600),
            // SizedBox(
            //   height: 15.h,
            // ),
            ReusablePhoneField(
              textFormFiledHeight: tablet.value ? 59.h : 47.h,
              initialCode: countryCode.value,
              controller: _contactNumber,
              onChanged: (value) {
                _form.value.mobNumber = value;
                _form.notifyListeners();
              },
              boderRadius: 12.r,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              onCodeChange: (value) {
                countryCode.value = value;
                countryCode.notifyListeners();
              },
            ),
            SizedBox(
              height: 15.h,
            ),
            Align(
              alignment: Alignment.topLeft,
              child: ReusableText(
                text: "Fabric Warehouse Location",
                textStyle: TextStyle(
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  color: Color(0xff242424),
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ListTile(
                contentPadding: EdgeInsets.zero,
                title: ReusableText(
                  text: 'Same as Store Details',
                  fontSize: tablet.value ? 14.sp : 12.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff000000).withValues(alpha: 0.5),
                ),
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
                    value: isChecked.value,
                    onChanged: (bool? value) {
                      isChecked.value = value!;
                    },
                  ),
                )),
            isChecked.value
                ? SizedBox.shrink()
                : Column(
                    children: [
                      ReusableTextField(
                        isLabelExcluded: true,
                        excludedLabelText: 'Warehouse Location Name',
                        excludedLabelStyle: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                        boderRadius: 15.w,
                        hintText: 'Enter Warehouse Location Name',
                        controller: _stockname,
                        onChanged: (value) {
                          _stockname.text = value;
                          _stockname.notifyListeners();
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
                          padding: EdgeInsets.only(right: 10.w),
                          child:
                              Container(height: 58.h, child: SizedBox.shrink()),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      ReusableTextField(
                        isLabelExcluded: true,
                        excludedLabelText: 'Warehouse Location Email',
                        excludedLabelStyle: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontSize: tablet.value ? 16.sp : 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                        boderRadius: 15.w,
                        hintText: 'Enter Warehouse Location Email',
                        controller: _stockEmail,
                        onChanged: (value) {
                          _stockEmail.text = value;
                          _stockEmail.notifyListeners();
                        },
                        // validator: (p0) => isEmailValid(email: p0),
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
                          padding: EdgeInsets.only(right: 10.w),
                          child:
                              Container(height: 58.h, child: SizedBox.shrink()),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      ReusableTextField(
                        isLabelExcluded: true,
                        excludedLabelText: 'Address Line #1',
                        excludedLabelStyle: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                        boderRadius: 15.w,
                        hintText: 'Flat, House no. ,Building',
                        controller: _addressLine,
                        onChanged: (value) {
                          _addressLine.text = value;
                          _addressLine.notifyListeners();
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
                          padding: EdgeInsets.only(right: 10.w),
                          child:
                              Container(height: 58.h, child: SizedBox.shrink()),
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      CscWidget(
                        // city: _form.value.ownerCityName,
                        // country: _form.value.country,
                        // pincode: _form.value.ownerAreaPinCode,
                        // state: _form.value.state,
                        onPincodeChange: (value) {
                          // _form.value.ownerAreaPinCode = value;
                          // _form.notifyListeners();
                        },
                        onCountryChange: (value) {
                          // _form.value.country = value;
                          // _form.notifyListeners();
                        },
                        onStateChange: (value) {
                          // _form.value.state = value;
                          // _form.notifyListeners();
                        },
                        onCityChange: (value) {
                          // _form.value.ownerCityName = value;
                          // _form.notifyListeners();
                        },
                      ),
                    ],
                  )
          ],
        ));
  }
}
