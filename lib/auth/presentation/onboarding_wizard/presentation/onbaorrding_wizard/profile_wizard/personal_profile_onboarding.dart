// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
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
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_bloc.dart';
import 'package:lovoj/auth/presentation/onboarding_wizard/bloc/onboarding_wizard_event.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/model/profile_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class PersonalProfileOnboarding extends HookWidget with ValidationMixin {
  const PersonalProfileOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(profileOnboardingForm);
    var _shop = useListenable(shopName);
    final _ownerName = useTextEditingController();
    final _shopName = useTextEditingController();
    final _adminEmail = useTextEditingController();
    final _contactNumber = useTextEditingController();
    var countryCode = useState<String>('+91');
    var _selectedImage = useState<String>("");
    useEffect(() {
      _ownerName.text = (_form.value.name ?? context.read<GlobalDataCubit>().storeName) ?? '';
      _adminEmail.text = (_form.value.email ?? context.read<GlobalDataCubit>().storeEmail) ?? '';
      _contactNumber.text = (_form.value.phoneNumber ?? context.read<GlobalDataCubit>().storeMobile) ?? '';
      _shopName.text = _shop.value ?? context.read<GlobalDataCubit>().shopName ?? '';
      _form.value.email = _adminEmail.text;
      _form.value.name = _ownerName.text;
      countryCode.value = context.read<GlobalDataCubit>().loginModel!.user!.countryCode ?? '+91';
      _form.value.phoneNumber = _contactNumber.text;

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
              BlocConsumer<ProfileBloc, ProfileState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return Container(
                    alignment: Alignment.topLeft,
                    height: 80.h,
                    width: 80.w,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 36.r,
                          backgroundColor: AppColor.pinkButton,
                          child: state.apiStatusEnum == ApiStatusEnum.loading
                              ? Center(
                                  child: ReusableCircularProgress.dotProgressIndicator(),
                                )
                              : ReusableImage(
                                  height: 80.h,
                                  imageUrl: context.read<GlobalDataCubit>().storeImage,
                                  assetsImageName: PngImages.quesMarkImg,
                                  imagePath: _selectedImage.value,
                                  width: 80.w,
                                  borderRadius: BorderRadius.circular(100.r),
                                  boxFit: BoxFit.cover,
                                  gaplessPlayback: true,
                                  reusableImageType: _selectedImage.value.isNotEmpty
                                      ? ReusableImageType.File
                                      : (context.read<GlobalDataCubit>().storeImage == null)
                                          ? ReusableImageType.Assets
                                          : ReusableImageType.Network,
                                ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: InkWell(
                            onTap: () {
                              ReusableImagePicker().imagePicker(context: context, isPDF: false).then((file) {
                                if (file != null) {
                                  _selectedImage.value = file.toString();

                                  BlocProvider.of<OnBoardingWizardBloc>(context).add(OnBoardingProfileUpdateEvent(
                                    imagePath: file,
                                    forUpdate:
                                        context.read<GlobalDataCubit>().loginModel!.user!.profilePhotoStatus == true,
                                    context: context,
                                  ));
                                }
                              }).catchError((e) {
                                print("Error capturing image $e");
                              });
                            },
                            child: Container(
                              width: 30.w,
                              height: 30.w,
                              decoration:
                                  BoxDecoration(borderRadius: BorderRadius.circular(100.r), color: Colors.white),
                              child: ReusableSvg(imageName: SvgImages.camera),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(
                width: 20.w,
              ),
              ReusableText(
                text: "Personal Profile",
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
            controller: _ownerName,
            onChanged: (value) {
              _form.value.name = value;
              _form.notifyListeners();
            },
            isLabelExcluded: true,
            excludedLabelText: 'Name',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            boderRadius: 15.w,
            hintText: 'Name',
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
            controller: _shopName,
            onChanged: (value) {
              _shop.value = value;
              _shop.notifyListeners();
            },
            isLabelExcluded: true,
            excludedLabelText: 'Store Name',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            boderRadius: 15.w,
            hintText: 'Store Name',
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
          // ReusableTextField(
          //   controller: _adminEmail,
          //   readOnly: true,
          //   onChanged: (value) {
          //     _form.value.email = value;
          //     _form.notifyListeners();
          //   },
          //   isLabelExcluded: true,
          //   excludedLabelText: 'Admin Email',
          //   excludedLabelStyle: TextStyle(
          //     fontFamily: AppFont.poppins,
          //     fontSize: 14.sp,
          //     fontWeight: FontWeight.w500,
          //     color: Color(0xff000000).withValues(alpha: 0.2),
          //   ),
          //   validator: (p0) => isEmailValid(email: p0),
          //   boderRadius: 15.w,
          //   hintText: 'abc@gmail.com',
          //   onFieldSubmitted: (p0) {},
          //   focusedBorderColor: AppColor.pinkButton,
          //   color: Color(0xffe8e6ea).withValues(alpha: 0.4),
          //   enableBorderColor: Color(0xffe8e6ea).withValues(alpha: 0.5),
          //   hintColor: Color(0xff8C8C8C).withValues(alpha: 0.4),
          //   borderWidth: 1.w,
          //   border: OutlineInputBorder(
          //     borderRadius: BorderRadius.circular(15.w),
          //     borderSide: BorderSide(
          //       width: 1.w,
          //       color: Color(0xffe8e6ea).withValues(alpha: 0.4),
          //     ),
          //   ),
          //   suffixIcon: Padding(
          //     padding: EdgeInsets.only(right: 10),
          //     child: Container(height: 58.h, child: SizedBox.shrink()),
          //   ),
          // ),

          ReusableTextField(
            controller: _adminEmail,
            readOnly: true,
            onChanged: (value) {
              _form.value.email = value;
              _form.notifyListeners();
            },
            isLabelExcluded: true,
            excludedLabelText: 'Admin Email',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            validator: (p0) => isEmailValid(email: p0),
            boderRadius: 15.w,
            hintText: 'abc@gmail.com',
            onFieldSubmitted: (p0) {},
            focusedBorderColor: Color(0xffc4c4c4),
            color: Color(0xfff0f0f0),
            enableBorderColor: Color(0xffe0e0e0),
            hintColor: Color(0xff8C8C8C).withValues(alpha: 0.6),
            borderWidth: 1.w,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.w),
              borderSide: BorderSide(
                width: 1.w,
                color: Color(0xffe0e0e0),
              ),
            ),
            textStyle: TextStyle(
              color: Color(0xff8C8C8C).withValues(alpha: 0.6),
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
            suffixIcon: Padding(
              padding: EdgeInsets.only(right: 10),
              child: Container(
                height: 58.h,
                child: SizedBox.shrink(),
              ),
            ),
          ),

          SizedBox(
            height: 15.h,
          ),
          Align(
            alignment: Alignment.topLeft,
            child: ReusableText(
              text: "Contact Number",
              textStyle: TextStyle(
                fontSize: 14.sp,
                color: Color(0xff252836),
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(
            height: 15.h,
          ),
          ReusablePhoneField(
            initialCode: countryCode.value,
            isReadOnly: true,
            controller: _contactNumber,
            onChanged: (value) {
              _form.value.phoneNumber = value;
              _form.notifyListeners();
            },
            boderRadius: 12.r,
            enableBorderColor: Color(0xffe0e0e0),
            hintColor: Color(0xff8C8C8C).withValues(alpha: 0.6),
            textStyle: TextStyle(
              color: Color(0xff252836).withValues(alpha: 0.4),
            ),
            focusedBorderColor: Color(0xffc4c4c4),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (p0) => validateMobile(p0 ?? ''),
            onCodeChange: (value) {
              countryCode.value = value;
              countryCode.notifyListeners();
            },
          ),
        ],
      ),
    );
  }
}
