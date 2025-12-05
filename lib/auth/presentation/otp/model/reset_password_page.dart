import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

import '../../../../app/aap_validations/validation_mixin.dart';
import '../../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../../app/aap_widgets/reusable_text/reusable_rich_text.dart';
import '../../../../app/aap_widgets/reusable_text/reusable_text.dart';
import '../../../../app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import '../../../../app/app_bar/reusable_appbar.dart';
import '../../../../app/app_color/app_color.dart';
import '../../../../root/api_status_enum/api_status_enum.dart';
import '../../../bloc/auth_bloc_bloc.dart';
import '../../../state/auth_bloc_state.dart';
import '../../password/event/update_password_event.dart';
import '../../password/state/update_password_state.dart';

class ResetPasswordPage extends HookWidget with ValidationMixin {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final firstPasswordController = useTextEditingController();
    final secondPasswordController = useTextEditingController();
    final otpController = useTextEditingController();

    final tablet = useListenable(isTablet);

    // Use hooks for form key
    final formKey = useFormKey();

    // Use hooks for visibility states
    final isPasswordVisible = useState(false);
    final isPasswordConfirmVisible = useState(false);

    // Memoized input formatters to prevent recreation
    final inputFormatters = useMemoized(
      () => [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
    );

    // Memoized validation function for confirm password
    final confirmPasswordValidator = useCallback(
      (String? value) {
        if (value != firstPasswordController.text) {
          return getTranslated('passworddoesnotmatch', context);
        } else if (value?.isEmpty ?? true) {
          return getTranslated('passwordmustcontain', context);
        }
        return null;
      },
      [firstPasswordController.text],
    );

    // Memoized button press handler
    final handleResetPassword = useCallback(() {
      // Validate form first
      if (!(formKey.currentState?.validate() ?? false)) {
        _showErrorSnackbar("Please enter valid fields");
        return;
      }

      final otpText = otpController.text.trim();
      final firstPasswordText = firstPasswordController.text.trim();
      final secondPasswordText = secondPasswordController.text.trim();

      // Validate OTP
      if (otpText.isEmpty) {
        _showErrorSnackbar("Otp is Required");
        return;
      }

      // Validate password length
      if (firstPasswordText.isEmpty || firstPasswordText.length < 6) {
        _showErrorSnackbar("Password must be at least 6 characters long");
        return;
      }

      // Validate password confirmation
      if (secondPasswordText.isEmpty || secondPasswordText.length < 6 || secondPasswordText != firstPasswordText) {
        _showErrorSnackbar("Password does not match");
        return;
      }

      // Dispatch event
      context.read<AuthBlocBloc>().add(
            const UpdatePasswordEvent().copyWith(
              context: context,
              otp: otpText,
              password: firstPasswordText,
            ),
          );
    }, [
      otpController.text,
      firstPasswordController.text,
      secondPasswordController.text,
    ]);

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: getTranslated('resetpassword', context),
          fontSize: tablet.value ? 34.sp : 20.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 25.h),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                ReusableTextField(
                  controller: otpController,
                  hintText: 'Enter Otp',
                  excludedLabelText: "One Time Password",
                  isRequired: true,
                  isLabelExcluded: true,
                  excludedLabelStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  inputType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  textFormFiledHeight: 47.h,
                  textStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 25.h),
                ReusableTextField(
                  validator: (value) => isEmptyText(text: value),
                  controller: firstPasswordController,
                  excludedLabelText: "New Password",
                  isRequired: true,
                  isLabelExcluded: true,
                  excludedLabelStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  hintText: 'Enter New Password',
                  obscureText: !isPasswordVisible.value,
                  textFormFiledHeight: 47.h,
                  textStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      color: Colors.black,
                      size: tablet.value ? 24.sp : 18.sp,
                      isPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      isPasswordVisible.value = !isPasswordVisible.value;
                    },
                  ),
                  inputFormatters: inputFormatters,
                ),
                SizedBox(height: 25.h),

                ReusableTextField(
                  validator: confirmPasswordValidator,
                  controller: secondPasswordController,
                  excludedLabelText: "Confirm Password",
                  isRequired: true,
                  isLabelExcluded: true,
                  excludedLabelStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  hintText: 'Enter Confirm Password',
                  textFormFiledHeight: 47.h,
                  textStyle: TextStyle(
                    fontSize: tablet.value ? 18.sp : 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w400,
                  ),
                  obscureText: !isPasswordConfirmVisible.value,
                  suffixIcon: IconButton(
                    icon: Icon(
                      color: Colors.black,
                      size: tablet.value ? 24.sp : 18.sp,
                      isPasswordConfirmVisible.value ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      isPasswordConfirmVisible.value = !isPasswordConfirmVisible.value;
                    },
                  ),
                  inputFormatters: inputFormatters,
                ),

                // Password requirements
                ReusableRichText(
                  text: [
                    getTranslated('passwordmustcontain', context),
                    getTranslated('upperlower', context),
                  ],
                ),
                SizedBox(height: 34.h),

                // Submit Button
                BlocBuilder<AuthBlocBloc, AuthBlocState>(
                  builder: (context, state) {
                    final isLoading = state is UpdatePasswordState && state.apiStatusEnum == ApiStatusEnum.loading;

                    return ReusableButton(
                      isLoading: isLoading,
                      onPressed: handleResetPassword,
                      hight: 47.h,
                      borderRadius: 10.r,
                      fontSize: tablet.value ? 20.sp : 14.sp,
                      text: getTranslated('updatepassword', context),
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                    );
                  },
                ),
                SizedBox(height: 10.h),

                // Terms
                ReusableText(
                  text: getTranslated('termsofuse', context),
                  color: AppColor.pinkButton,
                  fontSize: tablet.value ? 18.sp : 14.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    ReusableSnackbar(
      message: message,
      isDefault: false,
      isError: true,
    ).showSnackMessage();
  }
}
