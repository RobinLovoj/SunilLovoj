import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/reusable_phone_field/reusable_phone_field.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/otp/state/check_mail_state.dart';
import 'package:lovoj/auth/presentation/sign_up/event/check_mail_event.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class SignUpAuthenticationBox extends HookWidget with ValidationMixin {
  final VoidCallback? onTap;
  final String storeType;
  final bool isTablet;

  const SignUpAuthenticationBox({
    super.key,
    required this.onTap,
    required this.storeType,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    // Use ValueNotifier for better performance with fewer rebuilds
    final isPasswordVisible = useState<bool>(false);
    final countryCode = useState<String>('91');
    final isTermsAccepted = useState<bool>(false);
    final fieldFocusStates = useState<List<bool>>([false, false, false, false]);

    // Controllers with automatic disposal
    final fullNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final phoneNumberController = useTextEditingController();
    final passwordController = useTextEditingController();

    final formKey = useFormKey();

    // Focus nodes with automatic disposal
    final fullNameFocus = useFocusNode();
    final emailFocus = useFocusNode();
    final passwordFocus = useFocusNode();

    void _handleSignUp(
      BuildContext context,
      GlobalKey<FormState> formKey,
      TextEditingController fullName,
      TextEditingController email,
      TextEditingController phoneNumber,
      TextEditingController password,
      ValueNotifier<bool> isTermsAccepted,
      ValueNotifier<String> countryCode,
      String storeType,
    ) {
      if (!(formKey.currentState?.validate() ?? false)) return;

      if (fullName.text.isEmpty) {
        ReusableSnackbar(
          message: "Name field can't be empty",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.text)) {
        ReusableSnackbar(
          message: "Email field can't be empty or Invalid",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if (phoneNumber.text.length < 9) {
        ReusableSnackbar(
          message: "Phone number field can't be empty or Invalid",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if (password.text.length < 6) {
        ReusableSnackbar(
          message: 'Password must be at least 6 characters.',
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if (!isTermsAccepted.value) {
        ReusableSnackbar(
          message: getTranslated('accepttermandconditions', context),
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      BlocProvider.of<AuthBlocBloc>(context).add(
        CheckMailEvent().copyWith(
          fullName: fullName.text,
          email: email.text,
          number: phoneNumber.text,
          password: password.text,
          context: context,
          storeType: storeType,
          countryCode: countryCode.value,
        ),
      );
    }

    Widget _buildHeaderSection(BuildContext context, bool isTablet) {
      return Column(
        children: [
          SizedBox(
            width: double.maxFinite,
            height: isTablet ? 80.h : 50.h,
            child: FittedBox(
              child: ReusableText(
                text: getTranslated(storeType.toLowerCase(), context),
                color: AppColor.black,
                fontWeight: FontWeight.w500,
                fontSize: 40.sp,
                fontFamily: AppFont.poppins,
              ),
            ),
          ),
          SizedBox(
            height: isTablet ? 40.h : 30.h,
            child: FittedBox(
              child: ReusableText(
                text: getTranslated('create_account', context),
                fontWeight: FontWeight.w500,
                fontSize: 24.sp,
                fontFamily: AppFont.poppins,
              ),
            ),
          ),
        ],
      );
    }

    Widget _buildNameField(
      TextEditingController controller,
      FocusNode focusNode,
      ValueNotifier<List<bool>> focusStates,
      bool isTablet,
    ) {
      return ReusableTextField(
        controller: controller,
        textFormFiledHeight: 47.h,
        hintText:
            storeType.toLowerCase() == "fabric" ? "Fabric Supplier Name" : getTranslated('designers_name', context),
        hintStyle: TextStyle(
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xff747474),
        ),
        onFocusChange: (hasFocus) {
          focusStates.value = List.from(focusStates.value)..[0] = hasFocus;
          focusStates.notifyListeners();
        },
        validator: (value) => isEmptyText(text: value),
        suffixIcon: Icon(
          EvilIcons.user,
          color: focusStates.value[0] ? AppColor.pinkButton : AppColor.greyText,
          size: isTablet ? 32.sp : 24.sp,
        ),
        onFieldSubmitted: (_) => focusNode.requestFocus(),
      );
    }

    Widget _buildEmailField(
      TextEditingController controller,
      FocusNode currentFocus,
      FocusNode nextFocus,
      ValueNotifier<List<bool>> focusStates,
      bool isTablet,
    ) {
      return ReusableTextField(
        onFocusChange: (hasFocus) {
          focusStates.value = List.from(focusStates.value)..[1] = hasFocus;
          focusStates.notifyListeners();
        },
        controller: controller,
        textFormFiledHeight: 47.h,
        hintText: getTranslated('enter_your_email', context),
        hintStyle: TextStyle(
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xff747474),
        ),
        validator: (value) => isEmailValid(email: value),
        suffixIcon: Icon(
          Fontisto.email,
          color: focusStates.value[1] ? AppColor.pinkButton : AppColor.greyText,
          size: isTablet ? 24.sp : 18.sp,
        ),
        focusNode: currentFocus,
        validationType: TextFormFieldInputValidationType.Email,
        onFieldSubmitted: (_) => nextFocus.requestFocus(),
      );
    }

    Widget _buildPhoneField(
      TextEditingController controller,
      FocusNode currentFocus,
      FocusNode nextFocus,
      ValueNotifier<String> countryCode,
      ValueNotifier<List<bool>> focusStates,
      bool isTablet,
    ) {
      return ReusablePhoneField(
        initialCode: '91',
        textFormFiledHeight: 47.h,
        controller: controller,
        onFocusChange: (hasFocus) {
          focusStates.value = List.from(focusStates.value)..[2] = hasFocus;
          focusStates.notifyListeners();
        },
        textStyle: TextStyle(
          color: AppColor.black,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
        ),
        hintColor: const Color(0xff747474),
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
        focusNode: currentFocus,
        boderRadius: 5.r,
        onFieldSubmitted: (_) => nextFocus.requestFocus(),
        validator: (value) => validateMobile(value ?? ''),
        onCodeChange: (value) {
          countryCode.value = value;
          countryCode.notifyListeners();
        },
        dailcodeSize: isTablet ? 28.sp : 24.sp,
        dialCodeWidth: isTablet ? 120.w : 95.w,
        suffixIcon: Icon(
          Feather.smartphone,
          color: focusStates.value[2] ? AppColor.pinkButton : AppColor.greyText,
          size: isTablet ? 24.sp : 18.sp,
        ),
      );
    }

    Widget _buildPasswordField(
      TextEditingController controller,
      FocusNode focusNode,
      ValueNotifier<bool> isVisible,
      ValueNotifier<List<bool>> focusStates,
      bool isTablet,
    ) {
      return ReusableTextField(
        controller: controller,
        obscureText: !isVisible.value,
        textFormFiledHeight: 47.h,
        onFocusChange: (hasFocus) {
          focusStates.value = List.from(focusStates.value)..[3] = hasFocus;
          focusStates.notifyListeners();
        },
        focusNode: focusNode,
        hintText: getTranslated('set_your_password', context),
        hintStyle: TextStyle(
          fontFamily: AppFont.poppins,
          fontSize: isTablet ? 18.sp : 14.sp,
          fontWeight: FontWeight.w400,
          color: const Color(0xff747474),
        ),
        validator: (value) => isEmptyText(text: value),
        validationType: TextFormFieldInputValidationType.Email,
        suffixIcon: GestureDetector(
          onTap: () {
            isVisible.value = !isVisible.value;
          },
          child: Icon(
            isVisible.value ? Feather.eye : Feather.eye_off,
            color: focusStates.value[3] ? AppColor.pinkButton : AppColor.greyText,
            size: isTablet ? 24.sp : 18.sp,
          ),
        ),
      );
    }

    Widget _buildPasswordInfo() {
      return Align(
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
            SizedBox(width: 5.w),
            SizedBox(
              width: 250.w,
              height: 20.h,
              child: FittedBox(
                child: ReusableText(
                  text: getTranslated('password_characters', context),
                  fontSize: isTablet ? 14.sp : 12.sp,
                  maxLines: 2,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget _buildTermsCheckbox(BuildContext context, ValueNotifier<bool> isEnabled, bool isTablet) {
      return SizedBox(
        width: 320.w,
        height: 30.h,
        child: ReusableCheckBox(
          itemPadding: EdgeInsets.zero,
          value: isEnabled.value ? getTranslated('term_conditions', context) : '',
          checkBoxScale: 0.8,
          leadingSpace: 5.w,
          onSelected: (value) async {
            if (!isEnabled.value) {
              isEnabled.value = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HtmlViewerPage(
                        htmlType: HtmlType.TERMS_OF_USE,
                        showNextButton: true,
                      ),
                    ),
                  ) ??
                  false;
            } else {
              isEnabled.value = false;
            }
          },
          optionList: [getTranslated('term_conditions', context)],
          titleFontColor: Colors.black,
          titleFontFamily: AppFont.poppins,
          titleFontSize: isTablet ? 14.sp : 12.sp,
          titleFontWeight: FontWeight.w400,
        ),
      );
    }

    Widget _buildSignUpButton(
      BuildContext context,
      GlobalKey<FormState> formKey,
      TextEditingController fullNameController,
      TextEditingController emailController,
      TextEditingController phoneNumberController,
      TextEditingController passwordController,
      ValueNotifier<bool> isTermsAccepted,
      ValueNotifier<String> countryCode,
      String storeType,
      bool isTablet,
    ) {
      return BlocBuilder<AuthBlocBloc, AuthBlocState>(
        builder: (context, state) {
          final isLoading = state is CheckMailState && state.apiStatusEnum == ApiStatusEnum.loading;

          return ReusableButton(
            fontSize: isTablet ? 20.sp : 16.sp,
            hight: 47.h,
            fontWeight: FontWeight.w700,
            fontFamily: AppFont.poppins,
            borderRadius: isTablet ? 10.r : 12.r,
            textColor: isTermsAccepted.value ? AppColor.whiteText : AppColor.white,
            buttonBackgroundColor: isTermsAccepted.value ? AppColor.pinkButton : const Color(0xff979797),
            isBoxDecoration: false,
            loadingColorLeftDot: AppColor.white,
            loadingColorRightDot: AppColor.white,
            boxShadowColor: AppColor.pinkButton.withAlpha(30),
            width: MediaQuery.sizeOf(context).width,
            isLoading: isLoading,
            onPressed: isLoading
                ? null
                : () => _handleSignUp(
                      context,
                      formKey,
                      fullNameController,
                      emailController,
                      phoneNumberController,
                      passwordController,
                      isTermsAccepted,
                      countryCode,
                      storeType,
                    ),
            text: getTranslated('signup', context),
          );
        },
      );
    }

    Widget _buildSignInPrompt(BuildContext context, bool isTablet) {
      return GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ReusableText(
              text: getTranslated('have_an_account', context),
              fontSize: isTablet ? 16.sp : 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColor.black,
            ),
            SizedBox(width: 10.w),
            Animate(
              effects: [
                ShimmerEffect(
                  delay: const Duration(seconds: 1),
                  duration: const Duration(milliseconds: 600),
                )
              ],
              onPlay: (controller) => controller.repeat(),
              child: ReusableButton(
                width: isTablet ? 160.w : 120.w,
                hight: isTablet ? 40.h : 30.h,
                isBoxDecoration: true,
                boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.2),
                blurRadius: 60,
                spreadRadius: 0,
                borderRadius: 12.r,
                fontSize: isTablet ? 16.sp : 12.sp,
                fontWeight: FontWeight.w500,
                onPressed: onTap,
                text: '${getTranslated('signinnow', context)}',
              ),
            )
          ],
        ),
      );
    }

    Widget _buildPrivacyPolicyText(BuildContext context, bool isTablet) {
      return Row(
        children: [
          SizedBox(
            width: isTablet ? 400.w : 300.w,
            child: RichText(
              overflow: TextOverflow.visible,
              text: TextSpan(
                text: getTranslated('bycreating', context),
                style: TextStyle(
                  color: const Color(0xff000000),
                  fontSize: isTablet ? 14.sp : 12.sp,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    recognizer: TapGestureRecognizer()..onTap = () => context.push(AppRouteName.html_viewer),
                    text: ' ${getTranslated('privacy_policy', context)}.',
                    style: TextStyle(
                      color: const Color(0xffEE03C9),
                      fontSize: isTablet ? 16.sp : 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(horizontal: isTablet ? 64.w : 24.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
          width: 1.w,
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 10.r,
            color: Colors.white,
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              _buildHeaderSection(context, isTablet),
              SizedBox(height: 17.h),
              _buildNameField(fullNameController, fullNameFocus, fieldFocusStates, isTablet),
              SizedBox(height: 10.h),
              _buildEmailField(emailController, fullNameFocus, emailFocus, fieldFocusStates, isTablet),
              SizedBox(height: 10.h),
              _buildPhoneField(
                  phoneNumberController, emailFocus, passwordFocus, countryCode, fieldFocusStates, isTablet),
              SizedBox(height: 10.h),
              _buildPasswordField(passwordController, passwordFocus, isPasswordVisible, fieldFocusStates, isTablet),
              SizedBox(height: 10.h),
              _buildPasswordInfo(),
              SizedBox(height: 10.h),
              _buildTermsCheckbox(context, isTermsAccepted, isTablet),
              SizedBox(height: 15.h),
              _buildSignUpButton(
                context,
                formKey,
                fullNameController,
                emailController,
                phoneNumberController,
                passwordController,
                isTermsAccepted,
                countryCode,
                storeType,
                isTablet,
              ),
              SizedBox(height: 25.h),
              _buildSignInPrompt(context, isTablet),
              SizedBox(height: 15.h),
              _buildPrivacyPolicyText(context, isTablet),
              SizedBox(height: 15.h),
            ],
          ),
        ),
      ),
    );
  }
}
