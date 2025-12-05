import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';;
import '../../../../app/aap_validations/validation_mixin.dart';
import '../../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../../app/aap_widgets/reusable_text/reusable_rich_text.dart';
import '../../../../app/aap_widgets/reusable_text/reusable_text.dart';
import '../../../../app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import '../../../../app/app_bar/reusable_appbar.dart';
import '../../../../app/app_color/app_color.dart';
// import '../../../app/app_responsive/custom_responsive.dart';
import '../../../state/auth_bloc_state.dart';
import '../../password/event/update_password_event.dart';
import '../../password/state/update_password_state.dart';

final _formKey = GlobalKey<FormState>();

class UpdatePasswordPage extends StatelessWidget with ValidationMixin {
  UpdatePasswordPage({super.key});
  final TextEditingController firstPassword = TextEditingController();
  final TextEditingController secondPassword = TextEditingController();
  final TextEditingController otp = TextEditingController();
  final tablet = useListenable(isTablet);
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ReusableAppBar(
          onPressed: () => Navigator.of(context).pop(),
          title: ReusableText(
            text: getTranslated('updatepassword', context),
            fontSize: tablet.value ? 20.sp : 18.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        body: SingleChildScrollView(
          child: Expanded(
            child: Column(
              children: [
                Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: ReusableText(
                            text: getTranslated('enterotp', context),
                            fontWeight: FontWeight.w500,
                            fontSize: tablet.value ? 18.sp : 16.sp,
                          ),
                        ),
                        SizedBox(
                          height: ScreenUtil().setHeight(10),
                        ),
                        ReusableTextField(
                          textFormFiledHeight: tablet.value ? 68.h : 58.h,
                          validator: (p0) => isEmptyText(text: p0),
                          controller: otp,
                          hintText: getTranslated('******', context),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: ReusableText(
                            text: getTranslated('newpassword', context),
                            fontWeight: FontWeight.w500,
                            fontSize: tablet.value ? 18.sp : 16.sp,
                          ),
                        ),
                        SizedBox(
                          height: ScreenUtil().setHeight(10),
                        ),
                        ReusableTextField(
                          validator: (p0) => isEmptyText(text: p0),
                          controller: firstPassword,
                          hintText: getTranslated('******', context),
                          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        ),
                        SizedBox(
                          height: ScreenUtil().setHeight(25),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: ReusableText(
                            text: getTranslated('confirmpassword', context),
                            textStyle: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: tablet.value ? 18.sp : 16.sp,
                              fontFamily: AppFont.roboto,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: ScreenUtil().setHeight(10),
                        ),
                        ReusableTextField(
                          validator: (p0) {
                            if (p0 != firstPassword.text) {
                              return getTranslated('passworddoesnotmatch', context);
                            } else if (secondPassword.text.isEmpty) {
                              return getTranslated('passwordcannotempty', context);
                            }

                            return null;
                          },
                          controller: secondPassword,
                          hintText: getTranslated('******', context),
                          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        ),
                        ReusableRichText(
                          text: [
                            getTranslated('passwordmustcontain', context),
                            getTranslated('upperlower', context),
                          ],
                        ),
                        SizedBox(
                          height: ScreenUtil().setHeight(34),
                        ),
                        BlocBuilder<AuthBlocBloc, AuthBlocState>(
                          builder: (context, state) => ReusableButton(
                            isLoading: state is UpdatePasswordState
                                ? state.apiStatusEnum == ApiStatusEnum.loading
                                    ? true
                                    : false
                                : false,
                            onPressed: () {
                              if ((_formKey.currentState?.validate() ?? false) &&
                                  (firstPassword.text == secondPassword.text)) {
                                // Navigator.of(context).pop();
                                // Navigator.of(context).pop();
                                BlocProvider.of<AuthBlocBloc>(context).add(const UpdatePasswordEvent().copyWith(
                                  context: context,
                                  otp: otp.text,
                                  password: firstPassword.text,
                                ));
                              }
                            },
                            loadingColorLeftDot: AppColor.white,
                            loadingColorRightDot: AppColor.white,
                            text: getTranslated('updatepassword', context),
                          ),
                        ),
                        Spacer(),
                        ReusableText(
                          text: getTranslated('termsofuse', context),
                          color: AppColor.pinkText,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
