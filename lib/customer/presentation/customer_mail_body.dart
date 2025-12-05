// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

enum CustomerMailType { birthday, festival, coupon }

class CustomerMailBody extends HookWidget with ValidationMixin {
  CustomerMailBody({
    required this.mailType,
  });
  final CustomerMailType mailType;

  @override
  Widget build(BuildContext context) {
    var _attachment = useState<String>('No');
    final _formkey = useFormKey();
    var _title = useCallback((CustomerMailType mailType) {
      switch (mailType) {
        case CustomerMailType.birthday:
          return 'Birthday Wishes';
        case CustomerMailType.festival:
          return 'Festival Wishes';
        case CustomerMailType.coupon:
          return 'Coupon Code';
      }
    });
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: _title(mailType),
          fontSize: 18.sp,
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w400,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 16.h,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    boderRadius: 10.w,
                    color: AppColor.pinkButton,
                    isLabelExcluded: true,
                    excludedLabelText: "Email ID",
                    hintText: "Enter Email ID",
                    hintStyle: TextStyle(
                      color: Color(0xff747474),
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    suffixIcon: Icon(
                      Icons.border_color_outlined,
                      color: AppColor.pinkButton,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  ReusableTextField(
                    boderRadius: 10.w,
                    color: AppColor.pinkButton,
                    isLabelExcluded: true,
                    excludedLabelText: "Email Subject",
                    hintText: "Enter Email Subject",
                    hintStyle: TextStyle(
                      color: Color(0xff747474),
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  ReusableTextField(
                    boderRadius: 10.w,
                    color: AppColor.pinkButton,
                    isLabelExcluded: true,
                    excludedLabelText: "Email Body",
                    hintText: "Enter Email Body",
                    maxLine: 10,
                    hintStyle: TextStyle(
                      color: Color(0xff747474),
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_attachment.value == "No" || _attachment.value.isEmpty) {
                        ReusableImagePicker().imagePicker(context: context).then((file) {
                          if (file != null) {
                            _attachment.value = file;
                            _attachment.notifyListeners();
                          }
                        });
                      }
                    },
                    child: Stack(children: [
                      Container(
                        width: double.maxFinite,
                        height: 98.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.w),
                          border: Border.all(
                            width: 1.w,
                            color: Colors.black.withAlpha(20),
                          ),
                        ),
                        child: _attachment.value == "No" || _attachment.value.isEmpty
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableSvg(
                                    imageName: SvgImages.camera,
                                    width: 32.w,
                                    height: 32.h,
                                  ),
                                  ReusableText(
                                    text: "Attachment File",
                                    color: Color(0xff4d4d4d),
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  )
                                ],
                              )
                            : ReusableImage(
                                reusableImageType: ReusableImageType.File,
                                imagePath: _attachment.value,
                                width: 360.w,
                                height: 98.h,
                                boxFit: BoxFit.cover,
                                borderRadius: BorderRadius.circular(10.w),
                              ),
                      ),
                      Positioned(
                        top: 5.h,
                        right: 5.w,
                        child: Container(
                          width: 20.w,
                          height: 24.h,
                          child: _attachment.value != "NO" || _attachment.value.isNotEmpty
                              ? InkWell(
                                  onTap: () {
                                    _attachment.value = "No";
                                    _attachment.notifyListeners();
                                  },
                                  child: Icon(
                                    MaterialIcons.cancel,
                                    color: AppColor.pinkButton,
                                    size: 24.w,
                                  ),
                                )
                              : SizedBox.shrink(),
                        ),
                      )
                    ]),
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  Center(
                    child: ReusableButton(
                      borderRadius: 15.w,
                      width: 190.w,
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
                  SizedBox(
                    height: 40.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
