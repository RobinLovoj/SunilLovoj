import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/csc_list/bloc/csc_bloc.dart';
import 'package:lovoj/app/csc_list/bloc/csc_event.dart';
import 'package:lovoj/app/csc_list/bloc/csc_state.dart';
import 'package:lovoj/app/csc_list/widget/csc_widget.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/reusable_phone_field/reusable_phone_field.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/otp/state/check_mail_state.dart';
import 'package:lovoj/auth/presentation/sign_up/event/check_mail_event.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class StylitSignUpPage extends HookWidget with ValidationMixin {
  final Function()? onTap;
  final String storeType;
  StylitSignUpPage({
    required this.onTap,
    required this.storeType,
  });

  @override
  Widget build(BuildContext context) {
    var _country = useState<String>('India');
    var _state = useState<String>('Delhi');
    var _city = useState<String>('New Delhi');
    var isVisible = useState<bool>(false);
    var countryCode = useState<String>('91');
    final fullName = useTextEditingController();
    final email = useTextEditingController();
    final phoneNumber = useTextEditingController();
    var _isVisible = useState<List<bool>>([false, false, false, false, false]);
    final password = useTextEditingController();
    var isEnable = useState<bool>(false);
    final _formKey = useFormKey();
    var _cityList = useState<List>([]);

    final _fullNameFocus = useFocusNode();
    final _emailFocus = useFocusNode();
    final _passwordFocus = useFocusNode();

    useEffect(() {
      BlocProvider.of<CscBloc>(context).add(CscListEvent());

      return () {};
    }, []);
    return BlocConsumer<CscBloc, CscState>(
      listener: (context, state) {
        if (state is CscListState) {
          _cityList.value = state.cscModel;
          _cityList.notifyListeners();
        }
      },
      builder: (context, state) {
        return Container(
          // width: 346.w,
          // height: 515.h,
          margin: EdgeInsets.symmetric(horizontal: 24.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: Color(0xffD9D9D9),
              width: 2,
            ),
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              20,
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                color: Colors.white,
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    height: 40.h,
                    alignment: Alignment.center,
                    child: FittedBox(
                      child: Align(
                        alignment: Alignment.center,
                        child: ReusableText(
                          text: 'Stylist',
                          color: AppColor.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 30.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 30.h,
                    alignment: Alignment.center,
                    child: FittedBox(
                      child: Align(
                        alignment: Alignment.center,
                        child: ReusableText(
                          text: getTranslated('create_account', context),
                          fontWeight: FontWeight.w500,
                          fontSize: 24.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 17.h,
                  ),
                  ReusableTextField(
                    controller: fullName,
                    textFormFiledHeight: 47.h,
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
                    suffixIcon: Icon(
                      EvilIcons.user,
                      color: _isVisible.value[0] ? AppColor.pinkButton : AppColor.greyText,
                      size: 24.sp,
                    ),
                    onFieldSubmitted: (_) {
                      _fullNameFocus.requestFocus();
                    },
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  CscWidget(
                    axis: Axis.vertical,
                    showPincode: false,
                    gap: 10.h,
                    borderRadius: 6.r,
                    city: _city.value,
                    state: _state.value,
                    country: _country.value,
                    onCityChange: (value) {
                      _city.value = value;
                    },
                    onCountryChange: (value) {
                      _country.value = value;
                    },
                    onStateChange: (value) {
                      _state.value = value;
                    },
                  ),
                  // PopOverDropDown(
                  //   itemHeight: 47.h,
                  //   itemMenuWidth: 302.w,
                  //   height: 47.h,
                  //   borderDecoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(
                  //       5.r,
                  //     ),
                  //     border: Border.all(
                  //       width: 1.w,
                  //       color: Colors.black.withAlpha(70),
                  //     ),
                  //   ),
                  //   horizontalMargin: 0,
                  //   items: [
                  //     'Delhi',
                  //     'Noida',
                  //     'Kochi',
                  //     'Goa',
                  //   ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                  //   selectedColor: AppColor.pinkButton,
                  //   selectedTextColor: Colors.white,
                  //   value: _location.value,
                  //   onChange: (roles) {
                  //     _location.value = roles;
                  //     _location.notifyListeners();
                  //   },
                  // ),
                  SizedBox(
                    height: 10.h,
                  ),
                  ReusableTextField(
                    onFocusChange: (p0) {
                      _isVisible.value[1] = !_isVisible.value[1];
                      _isVisible.notifyListeners();
                    },
                    controller: email,
                    textFormFiledHeight: 47.h,
                    hintText: getTranslated('enter_your_email', context),
                    hintStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff747474),
                    ),
                    validator: (p0) => isEmailValid(email: p0),
                    suffixIcon: Icon(
                      Fontisto.email,
                      color: _isVisible.value[1] ? AppColor.pinkButton : AppColor.greyText,
                      size: 18.sp,
                    ),
                    focusNode: _fullNameFocus,
                    onFieldSubmitted: (_) {
                      _emailFocus.requestFocus();
                    },
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  ReusablePhoneField(
                    initialCode: '91',
                    controller: phoneNumber,
                    onFocusChange: (p0) {
                      _isVisible.value[2] = !_isVisible.value[2];
                      _isVisible.notifyListeners();
                    },
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    focusNode: _emailFocus,
                    boderRadius: 5.r,
                    onFieldSubmitted: (_) {
                      _passwordFocus.requestFocus();
                    },
                    validator: (p0) => validateMobile(p0 ?? ''),
                    onCodeChange: (value) {
                      countryCode.value = value;
                      countryCode.notifyListeners();
                    },
                    suffixIcon: Icon(
                      Feather.smartphone,
                      color: _isVisible.value[2] ? AppColor.pinkButton : AppColor.greyText,
                      size: 18.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  ReusableTextField(
                    controller: password,
                    obscureText: isVisible.value,
                    inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                    textFormFiledHeight: 47.h,
                    onFocusChange: (p0) {
                      _isVisible.value[3] = !_isVisible.value[3];
                      _isVisible.notifyListeners();
                    },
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
                      child: Icon(
                        _isVisible.value[3] ? Feather.eye : Feather.eye_off,
                        color: isVisible.value ? AppColor.pinkButton : AppColor.greyText,
                        size: 18.sp,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 12.w,
                          height: 12.h,
                          child: FittedBox(
                            child: SvgPicture.asset(
                              SvgImages.passwordInfoSvg,
                              fit: BoxFit.none,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Container(
                          width: 250.w,
                          height: 20.h,
                          child: FittedBox(
                            child: ReusableText(
                              text: getTranslated('password_characters', context),
                              fontSize: 12,
                              maxLines: 2,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    width: 320.w,
                    height: 30.h,
                    alignment: Alignment.center,
                    child: ReusableCheckBox(
                      itemPadding: EdgeInsets.zero,
                      value: isEnable.value ? getTranslated('term_conditions', context) : '',
                      checkBoxScale: 0.8,
                      leadingSpace: 5.w,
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
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  BlocBuilder<AuthBlocBloc, AuthBlocState>(
                    builder: (context, state) => ReusableButton(
                      fontSize: 16.sp,
                      hight: 47.h,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                      textColor: isEnable.value ? AppColor.whiteText : AppColor.white,
                      buttonBackgroundColor: isEnable.value ? AppColor.pinkButton : Color(0xff979797),
                      isBoxDecoration: false,
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                      boxShadowColor: AppColor.pinkButton.withAlpha(30),
                      width: MediaQuery.sizeOf(context).width,
                      isLoading: state is CheckMailState
                          ? state.apiStatusEnum == ApiStatusEnum.loading
                              ? true
                              : false
                          : false,
                      onPressed: state is CheckMailState && state.apiStatusEnum == ApiStatusEnum.loading
                          ? null
                          : () {
                              if (!isEnable.value) {
                                ReusableSnackbar(message: getTranslated('accepttermandconditions', context))
                                    .showSnackMessage();
                              }
                              if ((_formKey.currentState?.validate() ?? false) && isEnable.value) {
                                BlocProvider.of<AuthBlocBloc>(context).add(CheckMailEvent().copyWith(
                                  fullName: fullName.text,
                                  email: email.text,
                                  role: storeType,
                                  number: phoneNumber.text,
                                  password: password.text,
                                  context: context,
                                  storeType: storeType,
                                  countryCode: countryCode.value,
                                  stylishLocation: _state.value,
                                  stylishFulladdress: "${_city.value},${_state.value},${_country.value}",
                                  stylishType: 'FreelancerStylish',
                                ));
                              }
                            },
                      text: getTranslated('signup', context),
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  SizedBox(
                    width: 320.w,
                    height: 20.h,
                    child: FittedBox(
                      child: Center(
                        child: GestureDetector(
                          onTap: onTap,
                          child: ReusableRichText(
                            richData: [
                              RichTextModel(
                                  text: getTranslated('have_an_account', context),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  textColor: AppColor.black),
                              RichTextModel(
                                  text: ' ${getTranslated('signinnow', context)}',
                                  textColor: AppColor.pinkText,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 290.w,
                        child: RichText(
                          overflow: TextOverflow.visible,
                          text: TextSpan(
                              text: getTranslated('bycreating', context),
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                TextSpan(
                                  recognizer: TapGestureRecognizer()
                                    ..onTap =
                                        () => GoRouter.maybeOf(context)!.push(AppRouteName.privacyPolicyRouteName),
                                  text: ' ${getTranslated('privacy_policy', context)}.',
                                  style: TextStyle(
                                    color: Color(0xffEE03C9),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ]),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
