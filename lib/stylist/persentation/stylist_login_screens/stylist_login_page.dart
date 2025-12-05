import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/one_signal/one_signal_init.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/model/login_model.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/presentation/password/presentation/forget_password_page.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

final _bloc = sl<AuthBlocBloc>();

class StylistLoginPage extends HookWidget with ValidationMixin {
  final Function()? onTap;
  final bool isLovoj;
  StylistLoginPage({
    required this.onTap,
    this.isLovoj = false,
  });

  @override
  Widget build(BuildContext context) {
    final email = useTextEditingController();

    var _showPassword = useState<bool>(false);
    var _emailHasFocus = useState<bool>(false);

    var _passwordHasFocus = useState<bool>(false);
    final password = useTextEditingController();
    final _passwordFocus = useFocusNode();
    final _emailFocus = useFocusNode();

    final _formKey = useFormKey();
    var signinWitOtpEnabled = useState<bool>(false);
    final tablet = useListenable(isTablet);

    return Container(
      width: 346.w,
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xffD9D9D9),
          width: 2,
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          20.r,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 5.r,
            spreadRadius: 0,
            offset: Offset(0, 1),
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ],
      ),
      margin: EdgeInsets.only(left: 0, right: 0),
      child: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.h,
              ),
              Container(
                height: 50.h,
                alignment: Alignment.center,
                child: FittedBox(
                  child: Align(
                    alignment: Alignment.center,
                    child: ReusableText(
                      text: "Stylist",
                      color: AppColor.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 40.sp,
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
                      textAlign: TextAlign.center,
                      text: 'Welcome Back!',
                      fontWeight: FontWeight.w500,
                      fontSize: 24.sp,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 33.h,
              ),
              ReusableTextField(
                controller: email,
                textFormFiledHeight: tablet.value ? 52.h : 47.h,
                focusNode: _emailFocus,
                suffixIcon: Icon(
                  Fontisto.email,
                  color: _emailFocus.hasFocus ? AppColor.pinkButton : AppColor.greyText,
                  size: 18.sp,
                ),
                hintText: getTranslated(
                  'enter_your_email',
                  context,
                ),
                onFieldSubmitted: (_) {
                  _passwordFocus.requestFocus();
                },
                onFocusChange: (p0) {
                  _emailHasFocus.value = p0;
                  _emailHasFocus.notifyListeners();
                },
                validator: (p0) => isEmailValid(email: p0),
              ),
              SizedBox(
                height: !signinWitOtpEnabled.value ? 20.h : 0,
              ),
              !signinWitOtpEnabled.value
                  ? ReusableTextField(
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      keyboard: TextInputType.text,
                      controller: password,
                      onFocusChange: (p0) {
                        _passwordHasFocus.value = p0;
                        _passwordHasFocus.notifyListeners();
                      },
                      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                      obscureText: !_showPassword.value,
                      suffixIcon: InkWell(
                        onTap: () {
                          _showPassword.value = !_showPassword.value;
                          _showPassword.notifyListeners();
                        },
                        child: !_showPassword.value
                            ? Icon(
                                Feather.eye_off,
                                color: _passwordHasFocus.value ? AppColor.pinkButton : AppColor.greyText,
                                size: 18.sp,
                              )
                            : Icon(
                                Feather.eye,
                                color: _passwordHasFocus.value ? AppColor.pinkButton : AppColor.greyText,
                                size: 18.sp,
                              ),
                      ),
                      focusNode: _passwordFocus,
                      hintText: getTranslated('enter_your_password', context),
                      validator: (p0) => isEmptyText(text: p0),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: 10.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      signinWitOtpEnabled.value = !signinWitOtpEnabled.value;
                    },
                    child: ReusableText(
                      text: !signinWitOtpEnabled.value ? "Sign-In With Otp" : "Sign-In With Password",
                      color: AppColor.pinkAuthBackground,
                      fontSize: tablet.value ? 14.sp : 12.sp,
                    ),
                  ),
                  !isLovoj
                      ? InkWell(
                          onTap: () => Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => ForgetPasswordPage(),
                          )),
                          child: ReusableText(
                            text: getTranslated('forget_password', context),
                            color: AppColor.pinkButton,
                            fontSize: tablet.value ? 14.sp : 12.sp,
                          ),
                        )
                      : SizedBox.shrink()
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              BlocConsumer<AuthBlocBloc, AuthBlocState>(
                  bloc: _bloc,
                  listener: (context, state) {
                    if (state is LoginState && state.apiStatusEnum == ApiStatusEnum.success) {
                      if (state.loginModel != null &&
                          state.loginModel!.user != null &&
                          state.loginModel!.user!.role == 'stylish') {
                        User user = state.loginModel!.user ?? User();
                        OneSignalNoti().Login(
                          userId: user.id ?? null,
                          role: user.role ?? null,
                          username: user.name ?? null,
                        );
                        OneSignalNoti().addEmailandPhone(
                          email: user.email ?? null,
                          phone: user.mobileNumber ?? null,
                        );

                        if (user.typeOfStylist == 'FreelancerStylish') {
                          if (state.loginModel!.user!.websitePermission == false ||
                              state.loginModel!.user!.superAdminPermission == false) {
                            // GoRouter.of(context).go(AppRouteName.stylistpermissionsetup);
                            GoRouter.of(context).go(AppRouteName.stylistQuestionneir);
                          } else {
                            // GoRouter.of(context).go(AppRouteName.stylistHomePage);

                            // GoRouter.of(context).go(AppRouteName.stylistAppointmentPage);
                            GoRouter.of(context).go(AppRouteName.uploadDesignStylist);
                          }
                        } else {
                          // GoRouter.of(context).go(AppRouteName.stylistHomePage);

                          // GoRouter.of(context).go(AppRouteName.stylistAppointmentPage);
                          GoRouter.of(context).go(AppRouteName.stylistHomePage);
                        }
                      }
                    }
                  },
                  builder: (context, state) {
                    return ReusableButton(
                      text: getTranslated('signin', context),
                      width: double.maxFinite,
                      isLoading: state is AuthLoadinState,
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                      onPressed: () async {
                        String? _playId = await SecureStorage().readSecureData(key: StorageKey.ONE_SIGNAL_PLAYER_ID);

                        if (_formKey.currentState?.validate() ?? false) {
                          _bloc.add(LoginEvent(
                            email: email.text.toLowerCase(),
                            password: password.text,
                            role: "stylish",
                            withOtp: signinWitOtpEnabled.value,
                            context: context,
                            fcmToken: _playId != null ? _playId : 'not found',
                          ));
                        }
                      },
                    );
                  }),
              SizedBox(
                height: !isLovoj ? 15.h : 0,
              ),
              !isLovoj
                  ? Center(
                      child: InkWell(
                        onTap: onTap,
                        child: ReusableRichText(
                          richData: [
                            RichTextModel(
                                text: getTranslated('dont_have_an', context),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                textColor: AppColor.black),
                            RichTextModel(
                                text: " ${getTranslated('sign_up_now', context)}",
                                textColor: AppColor.pinkText,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700)
                          ],
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: tablet.value ? 20.h : 40.h,
              ),
              SizedBox(
                width: double.maxFinite,
                child: RichText(
                  overflow: TextOverflow.visible,
                  text: TextSpan(
                      text: getTranslated('bycreating', context),
                      style: TextStyle(color: Color(0xff000000), fontSize: 12.sp, fontWeight: FontWeight.w400),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => GoRouter.maybeOf(context)!.push(AppRouteName.privacyPolicyRouteName),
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
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
