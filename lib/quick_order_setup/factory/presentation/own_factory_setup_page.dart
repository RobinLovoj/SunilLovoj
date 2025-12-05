// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable, deprecated_member_use, unused_element

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_urls/custom_urls.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:url_launcher/url_launcher.dart';

class OwnFactorySetupPage extends HookWidget with ValidationMixin {
  OwnFactorySetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    var isVisible = useState<bool>(false);

    final fullName = useTextEditingController();
    final email = useTextEditingController();
    final phoneNumber = useTextEditingController();
    var _isVisible = useState<List<bool>>([false, false, false, false]);
    final password = useTextEditingController();
    var isEnable = useState<bool>(false);

    var _fullNameFocus = useFocusNode();
    var _emailFocus = useFocusNode();
    var _passwordFocus = useFocusNode();
    Future<void> _launchUrlTerm() async {
      if (!await launchUrl(
        CustomUrl().urlTerm,
      )) {
        throw Exception('Could not launch ${CustomUrl().urlTerm}');
      }
    }

    Future<void> __launchUrlPrivacy() async {
      if (!await launchUrl(
        CustomUrl().urlPrivacy,
      )) {
        throw Exception('Could not launch ${CustomUrl().urlPrivacy}');
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 24),
        width: double.maxFinite,
        height: double.maxFinite,
        decoration: BoxDecoration(
            image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(
            PngImages.loginBackground,
          ),
        )),
        child: Column(
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusablebackButton(),
                        ReusableSvg(
                          imageName: SvgImages.appLogo,
                          height: 50.h,
                          fit: BoxFit.fitHeight,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 27.h,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusDirectional.circular(20.w),
                        border: Border.all(color: Color(0xffD9D9D9), width: 2.w),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: ReusableText(
                              text: getTranslated('factory', context),
                              color: AppColor.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 30.sp,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: ReusableText(
                              text: getTranslated('create_account', context),
                              fontWeight: FontWeight.w500,
                              fontSize: 24.sp,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            height: 17.h,
                          ),
                          ReusableTextField(
                            controller: fullName,
                            hintText: getTranslated('fullname', context),
                            hintStyle: TextStyle(
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff747474),
                            ),
                            onFocusChange: (p0) {
                              _isVisible.value[0] = !_isVisible.value[0];
                              _isVisible.notifyListeners();
                            },
                            validator: (p0) => isEmptyText(text: p0),
                            suffixIcon: SvgPicture.asset(
                              SvgImages.person,
                              color: _isVisible.value[0] ? AppColor.pinkButton : AppColor.greyText,
                              fit: BoxFit.none,
                            ),
                            onFieldSubmitted: (_) {
                              _fullNameFocus.requestFocus();
                            },
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            onFocusChange: (p0) {
                              _isVisible.value[1] = !_isVisible.value[1];
                              _isVisible.notifyListeners();
                            },
                            controller: email,
                            hintText: getTranslated('enter_your_email', context),
                            hintStyle: TextStyle(
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff747474),
                            ),
                            validator: (p0) => isEmailValid(email: p0),
                            suffixIcon: Icon(
                              Zocial.email,
                              color: _isVisible.value[1] ? AppColor.pinkButton : AppColor.greyText,
                              size: 14.sp,
                            ),
                            focusNode: _fullNameFocus,
                            onFieldSubmitted: (_) {
                              _emailFocus.requestFocus();
                            },
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            textFormFiledHeight: 52.w,
                            controller: phoneNumber,
                            hintText: getTranslated('mobilenumber', context),
                            hintStyle: TextStyle(
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff747474),
                            ),
                            onFocusChange: (p0) {
                              _isVisible.value[2] = !_isVisible.value[2];
                              _isVisible.notifyListeners();
                            },
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            focusNode: _emailFocus,
                            onFieldSubmitted: (_) {
                              _passwordFocus.requestFocus();
                            },
                            validator: (p0) => validateMobile(p0 ?? ''),
                            suffixIcon: SvgPicture.asset(
                              SvgImages.mobileSvg,
                              color: _isVisible.value[2] ? AppColor.pinkButton : AppColor.greyText,
                              fit: BoxFit.none,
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
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableTextField(
                            controller: password,
                            obscureText: isVisible.value,
                            onFocusChange: (p0) {
                              _isVisible.value[3] = !_isVisible.value[3];
                              _isVisible.notifyListeners();
                            },
                            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                            focusNode: _passwordFocus,
                            hintText: getTranslated('enter_your_password', context),
                            hintStyle: TextStyle(
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff747474),
                            ),
                            validator: (p0) => isEmptyText(text: p0),
                            suffixIcon: InkWell(
                              onTap: () => isVisible.value = !isVisible.value,
                              child: SvgPicture.asset(
                                color: _isVisible.value[3] ? AppColor.pinkButton : AppColor.greyText,
                                isVisible.value ? SvgImages.hidePassword : SvgImages.showPassword,
                                fit: BoxFit.none,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  SvgImages.passwordInfoSvg,
                                  fit: BoxFit.none,
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: getTranslated('password_characters', context),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),
                          ReusableCheckBox(
                            itemPadding: EdgeInsets.zero,
                            value: isEnable.value ? getTranslated('term_conditions', context) : '',
                            onSelected: (value) async {
                              if (isEnable.value == false) {
                                isEnable.value = await Navigator.push(
                                        context,
                                        MaterialPageRoute<bool>(
                                          builder: (context) => HtmlViewerPage(
                                            htmlType: HtmlType.TERMS_OF_USE,
                                            showNextButton: true,
                                          ),
                                        )) ??
                                    false;
                                isEnable.notifyListeners();
                              }
                            },
                            optionList: [
                              getTranslated('term_conditions', context),
                            ],
                            titleFontColor: Colors.black,
                            titleFontFamily: AppFont.poppins,
                            titleFontSize: 12.sp,
                            titleFontWeight: FontWeight.w400,
                          ),
                          ReusableButton(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                            textColor: isEnable.value ? AppColor.whiteText : AppColor.white,
                            buttonBackgroundColor: isEnable.value ? AppColor.pinkButton : Color(0xff979797),
                            isBoxDecoration: false,
                            boxShadowColor: AppColor.pinkButton.withAlpha(30),
                            width: MediaQuery.sizeOf(context).width,
                            onPressed: () {
                              if (isEnable.value) {
                                GoRouter.maybeOf(context)?.push(AppRouteName.factoryOtpPage);
                              }
                            },
                            text: getTranslated('create_factory', context),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 266.w,
                                child: RichText(
                                  overflow: TextOverflow.visible,
                                  text: TextSpan(
                                      text: getTranslated('bycreating', context),
                                      style: TextStyle(
                                          color: Color(0xff000000), fontSize: 12.0, fontWeight: FontWeight.w400),
                                      children: [
                                        TextSpan(
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () =>
                                                  GoRouter.maybeOf(context)!.push(AppRouteName.privacyPolicyRouteName),
                                            text: ' ${getTranslated('privacy_policy', context)}.',
                                            style: const TextStyle(
                                              color: Color(0xffEE03C9),
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.w400,
                                            ))
                                      ]),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 22.h,
            )
          ],
        ),
      )),
    );
  }
}

class ChangeValue extends ChangeNotifier {
  ChangeValue();
  final ValueNotifier<List<bool>> isVisible = ValueNotifier<List<bool>>([false, false, false, false]);
  changeValue({required int index}) {
    isVisible.value[index] = !isVisible.value[index];
    isVisible.notifyListeners();
    return isVisible.value[index];
  }
}

class isEnable extends ChangeNotifier {
  final ValueNotifier<bool> isChange = ValueNotifier<bool>(false);

  isChangeValuie() {
    isChange.value = !isChange.value;
    notifyListeners();
  }
}
