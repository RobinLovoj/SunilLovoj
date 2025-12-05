// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/sign_up/event/check_mail_event.dart';
import 'package:lovoj/auth/presentation/sign_up/event/sign_up_event.dart';
import 'package:lovoj/auth/presentation/sign_up/state/sign_up_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/stylist/widget/cancel_edit_popup.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

late Timer _timer;

class FactoryOtpPage extends HookWidget with ValidationMixin {
  final String? userEmail;
  final String? fullName;
  final String? number;
  final String? password;
  final String? storeType;
  final String? role;
  final String? otp;
  final String? countryCode;

  FactoryOtpPage({
    this.userEmail,
    this.fullName,
    this.number,
    this.password,
    this.storeType,
    this.role,
    this.otp,
    this.countryCode,
  });

  @override
  Widget build(BuildContext context) {
    var resendOtp = useState<int>(0);
    final _formKey = useFormKey();

    Future<void> countDownTimer() async {
      if (resendOtp != 0) {
        _timer = new Timer.periodic(Duration(seconds: 1), (timer) {
          resendOtp.value--;
          if (resendOtp.value == 0) {
            _timer.cancel();
          }
        });
      }
    }

    useEffect(() {
      if (resendOtp.value == 0) {
        resendOtp.value = 30;
        countDownTimer();
      }
      return () {};
    }, []);

    var smsRetriever = useMemoized(() => SmsRetrieverImpl(SmartAuth.instance));

    final defaultOtpPinTheme = PinTheme(
      width: 50.w,
      height: 50.w,
      textStyle: TextStyle(
        fontSize: 16.sp,
        color: AppColor.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey[500]!,
          width: 1.w,
        ),
        color: AppColor.pinkButton,
        borderRadius: BorderRadius.circular(6.r),
      ),
    );

    final focusedOtpPinTheme = defaultOtpPinTheme.copyWith(
        textStyle: defaultOtpPinTheme.textStyle?.copyWith(
          color: AppColor.pinkButton,
        ),
        decoration: defaultOtpPinTheme.decoration?.copyWith(
          border: Border.all(
            color: AppColor.pinkButton,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(6.r),
          color: AppColor.white,
        ));

    final submittedOtpPinTheme = defaultOtpPinTheme.copyWith(
      decoration: defaultOtpPinTheme.decoration?.copyWith(
        color: AppColor.pinkButton,
      ),
    );
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: ReusablebackButton(),
                  ),
                  Center(
                    child: Container(
                      height: 240.h,
                      width: 240.w,
                      child: SvgPicture.asset(
                        SvgImages.chat,
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 9.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ValueListenableBuilder(
                        valueListenable: resendOtp,
                        builder: (context, value, child) => InkWell(
                          onTap: resendOtp.value != 0
                              ? null
                              : () {
                                  resendOtp.value = 30;
                                  countDownTimer();
                                  BlocProvider.of<AuthBlocBloc>(context).add(const CheckMailEvent().copyWith(
                                    context: context,
                                    email: userEmail,
                                    fullName: fullName,
                                    number: number,
                                    password: password,
                                    storeType: storeType,
                                  ));
                                },
                          child: resendOtp.value != 0
                              ? ReusableText(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: AppFont.poppins,
                                  text: resendOtp.value == 0 ? '00 : 30' : '${resendOtp.value} sec',
                                  color: Colors.black,
                                )
                              : GestureDetector(
                                  onTap: () {
                                    resendOtp.value = 30;
                                    countDownTimer();
                                    BlocProvider.of<AuthBlocBloc>(context).add(const CheckMailEvent().copyWith(
                                      context: context,
                                      email: userEmail,
                                      fullName: fullName,
                                      number: number,
                                      password: password,
                                      storeType: storeType,
                                    ));
                                  },
                                  child: ReusableText(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: AppFont.poppins,
                                    text: 'Send again',
                                    color: Color(0xffF603D0),
                                  ),
                                ),
                        ),
                      ),
                      ReusableText(
                        text: "Type the verification",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                        color: Color(0xff000000).withValues(alpha: 0.70),
                      ),
                      ReusableText(
                        text: "Code",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                        color: Color(0xff000000).withValues(alpha: 0.70),
                      ),
                      ReusableText(
                        text: "We've Sent You on E-Mail",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                        color: Color(0xff000000).withValues(alpha: 0.70),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  BlocBuilder<AuthBlocBloc, AuthBlocState>(
                    builder: (context, state) => Column(
                      children: [
                        Pinput(
                          defaultPinTheme: defaultOtpPinTheme,
                          focusedPinTheme: focusedOtpPinTheme,
                          submittedPinTheme: submittedOtpPinTheme,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r"[0-9]")),
                            TextInputFormatter.withFunction((oldValue, newValue) {
                              final text = newValue.text;
                              return text.isEmpty
                                  ? newValue
                                  : double.tryParse(text) == null
                                      ? oldValue
                                      : newValue;
                            }),
                          ],
                          length: 6,
                          cursor: Container(
                            width: 1.w,
                            height: 25.h,
                            color: AppColor.pinkButton,
                          ),
                          validator: (s) {
                            return (s?.length ?? 0) < 6 ? 'Incorrect Otp' : '';
                          },
                          smsRetriever: smsRetriever,
                          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          showCursor: true,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.send,
                          onCompleted: (pin) {
                            if (pin.isNotEmpty && pin.length > 3) {
                              BlocProvider.of<AuthBlocBloc>(context).add(
                                SignUpEvent(
                                  fullName: fullName,
                                  email: userEmail,
                                  number: number,
                                  password: password,
                                  context: context,
                                  storeType: storeType,
                                  role: role,
                                  otp: pin,
                                  countryCode: countryCode,
                                ),
                              );
                            }
                          },
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        state is SignUpState && state.apiStatusEnum == ApiStatusEnum.loading
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: AppColor.pinkButton,
                                ),
                              )
                            : SizedBox.shrink()
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 80.h,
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
