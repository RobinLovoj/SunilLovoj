import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/profile/event/chaneg_password_event.dart';
import 'package:lovoj/profile/notifier/notifier.dart';
import 'package:lovoj/profile/state/change_password_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

final _data = Notifier();

class UpdatePasswordProfilePage extends HookWidget with ValidationMixin {
  UpdatePasswordProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final firstPassword = useTextEditingController();
    final secondPassword = useTextEditingController();
    final otp = useTextEditingController();
    var _oldPassword = useState<bool>(false);
    var _newPassword = useState<bool>(false);
    var _confirmPassword = useState<bool>(false);
    var _oldPassHasFocus = useState<bool>(false);
    var _newPassHasFocus = useState<bool>(false);
    var _confirmPassHasFocus = useState<bool>(false);
    final _formKey = useFormKey();

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: getTranslated('updatepassword', context),
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ChangePasswordDataState && state.apiStatusEnum == ApiStatusEnum.success) {
            ReusableSnackbar(
              message: "Password updated successfully",
              isDefault: false,
              isError: false,
            ).showSnackMessage();
            context.pop();
          }
          if (state is ChangePasswordDataState && state.apiStatusEnum == ApiStatusEnum.error) {
            ReusableSnackbar(
              message: state.changePasswordModel?.message ?? "Error Updating Password",
              isDefault: false,
              isError: true,
            ).showSnackMessage();
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 25.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: ReusableText(
                          text: getTranslated('oldpassword', context),
                          color: Color(0xff000000),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ValueListenableBuilder(
                        valueListenable: _data.oldPassword(),
                        builder: (context, value, child) {
                          return ReusableTextField(
                            validator: (p0) => isEmptyText(text: p0),
                            controller: otp,
                            hintText: 'Enter Old Password',
                            hintColor: Color(0xffA4A4A4),
                            boderRadius: 15,
                            color: Color(0xffA4A4A4),
                            prefixIcon: ReusableSvg(
                              imageName: SvgImages.password_key_icon,
                              fit: BoxFit.none,
                            ),
                            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                            obscureText: !_oldPassword.value,
                            suffixIcon: InkWell(
                              onTap: () {
                                _oldPassword.value = !_oldPassword.value;
                                _oldPassword.notifyListeners();
                              },
                              child: !_oldPassword.value
                                  ? Icon(
                                      Feather.eye_off,
                                      color: _oldPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                      size: 18.sp,
                                    )
                                  : Icon(
                                      Feather.eye,
                                      color: _oldPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                      size: 18.sp,
                                    ),
                            ),
                          );
                        }),
                    SizedBox(
                      height: 20.h,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: ReusableText(
                        text: getTranslated('newpassword', context),
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                        fontSize: 14,
                        color: Color(0xff000000),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ValueListenableBuilder(
                        valueListenable: _data.newPassword(),
                        builder: (context, value, child) {
                          return ReusableTextField(
                            validator: (p0) => isEmptyText(text: p0),
                            controller: firstPassword,
                            hintText: 'Enter New Password',
                            hintColor: Color(0xffA4A4A4),
                            boderRadius: 15,
                            prefixIcon: ReusableSvg(
                              imageName: SvgImages.password_key_icon,
                              fit: BoxFit.none,
                            ),
                            obscureText: !_newPassword.value,
                            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                            suffixIcon: InkWell(
                              onTap: () {
                                _newPassword.value = !_newPassword.value;
                                _newPassword.notifyListeners();
                              },
                              child: !_newPassword.value
                                  ? Icon(
                                      Feather.eye_off,
                                      color: _newPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                      size: 18.sp,
                                    )
                                  : Icon(
                                      Feather.eye,
                                      color: _newPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                      size: 18.sp,
                                    ),
                            ),
                          );
                        }),
                    SizedBox(
                      height: 20.h,
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: ReusableText(
                        text: getTranslated('confirmpassword', context),
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                        fontSize: 14,
                        color: Color(0xff000000),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableTextField(
                      validator: (p0) {
                        if (p0 != firstPassword.text) {
                          return "Passowrd doesn't match";
                        } else if (secondPassword.text.isEmpty) {
                          return "Password can't be empty";
                        }

                        return null;
                      },
                      controller: secondPassword,
                      hintText: 'Enter Confirm Password',
                      boderRadius: 16,
                      hintColor: Color(0xffA4A4A4),
                      prefixIcon: ReusableSvg(
                        imageName: SvgImages.password_key_icon,
                        fit: BoxFit.none,
                      ),
                      obscureText: !_confirmPassword.value,
                      suffixIcon: InkWell(
                        onTap: () {
                          _confirmPassword.value = !_confirmPassword.value;
                          _confirmPassword.notifyListeners();
                        },
                        child: !_confirmPassword.value
                            ? Icon(
                                Feather.eye_off,
                                color: _confirmPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                size: 18.sp,
                              )
                            : Icon(
                                Feather.eye,
                                color: _confirmPassHasFocus.value ? AppColor.pinkButton : Color(0xffABABAB),
                                size: 18.sp,
                              ),
                      ),
                      // suffixIcon: ReusableSvg(
                      //   imageName: SvgImages.hide_icon,
                      //   fit: BoxFit.none,
                      // ),
                    ),
                    ReusableRichText(
                      text: [
                        "Password must contain",
                        "Upper and Lower case",
                      ],
                    ),
                    SizedBox(
                      height: 34.h,
                    ),
                    ReusableButton(
                      isLoading: state.apiStatusEnum == ApiStatusEnum.loading,
                      onPressed: () async {
                        if ((_formKey.currentState?.validate() ?? false) == false) {
                          ReusableSnackbar(
                            message: "Please enter valid fields",
                            isDefault: false,
                            isError: true,
                          ).showSnackMessage();
                          return;
                        }
                        if (otp.text.trim().isEmpty || otp.text.trim().replaceAll(" ", "").length == 0) {
                          ReusableSnackbar(
                            message: "Old Password can't be empty",
                            isDefault: false,
                            isError: true,
                          ).showSnackMessage();
                          return;
                        }
                        if (firstPassword.text.trim().isEmpty ||
                            firstPassword.text.trim().replaceAll(" ", "").length < 6) {
                          ReusableSnackbar(
                            message: "Password must be at least 6 characters long",
                            isDefault: false,
                            isError: true,
                          ).showSnackMessage();
                          return;
                        }
                        if (secondPassword.text.trim().isEmpty ||
                            secondPassword.text.trim().replaceAll(" ", "").length < 6 ||
                            secondPassword.text != firstPassword.text) {
                          ReusableSnackbar(
                            message: "Password does not match",
                            isDefault: false,
                            isError: true,
                          ).showSnackMessage();
                          return;
                        }
                        BlocProvider.of<ProfileBloc>(context).add(
                          ChangePasswordProfileEvent(
                            currentPassword: otp.text,
                            newPassword: firstPassword.text,
                          ),
                        );
                      },
                      text: getTranslated('updatepassword', context),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            GoRouter.of(context).push(AppRouteName.termsOfUsePage);
                          },
                          child: ReusableText(
                            text: 'Terms of use & ',
                            color: AppColor.pinkText,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            GoRouter.of(context).push(AppRouteName.privacyePage);
                          },
                          child: ReusableText(
                            text: 'Privacy Policy',
                            color: AppColor.pinkText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
