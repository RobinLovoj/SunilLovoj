import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

import '../event/forget_password_event.dart';
import '../state/forget_password_state.dart';

class ForgetPasswordPage extends HookWidget with ValidationMixin {
  ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final email = useTextEditingController();
    final _formKey = useFormKey();
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 25.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ReusableText(
                text: getTranslated('forgetpassword', context),
                fontSize: tablet.value ? 45.sp : 35.sp,
                fontWeight: FontWeight.w600,
                fontFamily: AppFont.poppins,
              ),
              SizedBox(
                height: 40.h,
              ),
              Form(
                key: _formKey,
                child: ReusableTextField(
                  boderRadius: 10.r,
                  isLabelExcluded: true,
                  textFormFiledHeight: 47.h,
                  textStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  excludedLabelText: "Your email id here",
                  excludedLabelStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                  ),
                  validator: (p0) => isEmailValid(email: p0),
                  controller: email,
                  keyboard: TextInputType.emailAddress,
                  hintText: getTranslated('examplegmailcom', context),
                  hintColor: Color(0xff8C8C8C),
                  prefixIcon: Icon(
                    Icons.person,
                    size: tablet.value ? 24.sp : 18.sp,
                    color: Color(0xffA4A4A4),
                  ),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              BlocBuilder<AuthBlocBloc, AuthBlocState>(
                builder: (context, state) => ReusableButton(
                  isBoxDecoration: true,
                  loadingColorLeftDot: AppColor.white,
                  borderRadius: 15.r,
                  loadingColorRightDot: AppColor.white,
                  isLoading: state is ForgetPasswordState
                      ? state.apiStatusEnum == ApiStatusEnum.loading
                          ? true
                          : false
                      : false,
                  onPressed: () {
                    debugPrint("${_formKey.currentState?.validate()}");
                    if ((_formKey.currentState?.validate() ?? false) == false) {
                      ReusableSnackbar(
                        message: "Please enter valid fields",
                        isDefault: false,
                        isError: true,
                      ).showSnackMessage();
                      return;
                    }
                    if ((email.text.isEmpty) || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.text)) {
                      ReusableSnackbar(
                        message: "Email-Id is Invalid.",
                        isDefault: false,
                        isError: true,
                      ).showSnackMessage();
                      return;
                    }
                    BlocProvider.of<AuthBlocBloc>(context).add(const ForgetPasswordEvent().copyWith(
                      context: context,
                      email: email.text.trim(),
                    ));
                  },
                  fontSize: tablet.value ? 24.sp : 16.sp,
                  text: getTranslated('submit', context),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Center(
                  child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Divider(
                    thickness: 1,
                    color: Colors.black,
                    height: 2,
                  ),
                  Divider(
                    thickness: 1,
                    color: Colors.black,
                    height: 2,
                  ),
                ],
              )),
              SizedBox(
                height: 20.h,
              ),
              RichText(
                overflow: TextOverflow.visible,
                text: TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => context.push(AppRouteName.html_viewer, extra: HtmlType.TERMS_OF_USE),
                    text: getTranslated('termsUse', context),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColor.pinkButton,
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      fontFamily: AppFont.poppins,
                    ),
                    children: [
                      TextSpan(
                        text: ' & ',
                        style: TextStyle(
                          color: Color(0xff000000),
                          fontSize: tablet.value ? 18.sp : 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()..onTap = () => context.push(AppRouteName.html_viewer),
                        text: ' ${getTranslated('privacy_policy', context)}.',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColor.pinkButton,
                          fontSize: tablet.value ? 18.sp : 14.sp,
                          fontFamily: AppFont.poppins,
                        ),
                      )
                    ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
