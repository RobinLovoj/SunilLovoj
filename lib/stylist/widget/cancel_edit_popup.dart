import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

final defaultPinTheme = PinTheme(
  width: 40.w,
  height: 45.h,
  textStyle: TextStyle(
    fontSize: 20.sp,
    color: Color.fromRGBO(30, 60, 87, 1),
    fontWeight: FontWeight.w600,
  ),
  decoration: BoxDecoration(
    border: Border.all(
      color: Colors.grey[500]!,
      width: 1.w,
    ),
    borderRadius: BorderRadius.circular(6.r),
  ),
);

final focusedPinTheme = defaultPinTheme.copyDecorationWith(
  border: Border.all(
    color: AppColor.pinkButton,
  ),
  borderRadius: BorderRadius.circular(6.r),
);

final submittedPinTheme = defaultPinTheme.copyWith(
  decoration: defaultPinTheme.decoration?.copyWith(
    color: AppColor.white,
  ),
);

Future<String?> cancelEditPop(BuildContext context) async {
  String? result = await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
          ),
          height: 191.h,
          width: 286.w,
          child: Column(
            children: [
              SizedBox(
                height: 15.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Cancel or Edit",
                      fontFamily: AppFont.poppins,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    ReusableCloseIcon(
                      size: 20.w,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 21.h,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ReusableButton(
                    shadowColor: WidgetStatePropertyAll(Colors.transparent),
                    buttonBackgroundColor: Color(0xffffffff),
                    borderSideColor: AppColor.pinkButton,
                    borderRadius: 10.w,
                    hight: 47.h,
                    width: 232.w,
                    loadingColorLeftDot: AppColor.white,
                    loadingColorRightDot: AppColor.white,
                    isBoxDecoration: false,
                    fontSize: 16.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w600,
                    textColor: Color(0xff000000),
                    onPressed: () {
                      Navigator.pop(context);

                      showModalBottomSheet(
                        context: context,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        isDismissible: false,
                        showDragHandle: true,
                        builder: (_) {
                          return Container(
                            padding: EdgeInsets.all(20.w),
                            height: 300.h,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableTextField(
                                  maxLine: 6,
                                  isLabelExcluded: true,
                                  // validator: (p0) => isEmptyText(text: p0),
                                  // controller: _descriptionController,
                                  excludedLabelText: 'Reason for Cancellation',
                                  excludedLabelStyle: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.black,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  boderRadius: 10.w,
                                  hintText: 'Enter Reason for Cancellation',
                                  hintStyle: TextStyle(
                                    fontSize: 14.sp,
                                    color: Color(0xff747474),
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppFont.poppins,
                                  ),
                                  focusedBorderColor: AppColor.pinkButton,
                                  // color: Colors.black.withValues(alpha: 0.3),
                                  onChanged: (value) {},
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                ReusableButton(
                                  hight: 47.h,
                                  width: 329.w,
                                  onPressed: () {
                                    context.pop("Not Avaialble");
                                  },
                                  text: "Cancel Appointment",
                                  textColor: AppColor.white,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                  spreadRadius: 1.r,
                                  isBoxDecoration: true,
                                  buttonBackgroundColor: AppColor.black,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    text: "Cancel Appointment",
                  ),
                  SizedBox(
                    height: 17.w,
                  ),
                  Center(
                    child: ReusableButton(
                      shadowColor: WidgetStatePropertyAll(Colors.transparent),
                      borderRadius: 10.w,
                      hight: 47.h,
                      width: 232.w,
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                      isBoxDecoration: false,
                      fontSize: 16.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w600,
                      textColor: Color(0xffffffff),
                      onPressed: () {
                        context.pop();
                        verifyOtpPop(context);
                      },
                      text: "Edit Appointment",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  return result;
}

Future<String?> verifyOtpPop(BuildContext context) async {
  String? result = await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
        child: HookBuilder(builder: (context) {
          var smsRetriever = useMemoized(() => SmsRetrieverImpl(SmartAuth.instance));
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
            ),
            height: 215.h,
            width: 286.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 14.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Edit Appointment",
                      fontFamily: AppFont.poppins,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    ReusableCloseIcon(
                      size: 20.w,
                      onTap: () {
                        context.pop();
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 16.h,
                ),
                ReusableText(
                  text: "Enter OTP Generated During Order",
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  maxLines: 2,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Pinput(
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  length: 6,
                  smsRetriever: smsRetriever,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.send,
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
                  cursor: Container(
                    width: 1.w,
                    height: 25.h,
                    color: AppColor.pinkButton,
                  ),
                  validator: (s) {
                    return (s?.length ?? 0) < 6 ? 'Incorrect Otp' : '';
                  },
                  pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                  showCursor: true,
                  onCompleted: (pin) {
                    context.pop(pin);
                  },
                ),
                SizedBox(
                  height: 10.w,
                ),
              ],
            ),
          );
        }),
      );
    },
  );
  return result;
}

Future<String?> verifyAppointmentPop(BuildContext context) async {
  String? result = await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
        child: HookBuilder(builder: (context) {
          var smsRetriever = useMemoized(() => SmsRetrieverImpl(SmartAuth.instance));
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
            ),
            height: 200.h,
            width: 286.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 14.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Verify Appointment",
                      fontFamily: AppFont.poppins,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    ReusableCloseIcon(
                      size: 20.w,
                      onTap: () {
                        context.pop();
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 16.h,
                ),
                ReusableText(
                  text: "Enter OTP Generated During Order",
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  maxLines: 2,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Pinput(
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.send,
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
                  onCompleted: (pin) {
                    context.pop(pin);
                  },
                ),
                SizedBox(
                  height: 10.w,
                ),
              ],
            ),
          );
        }),
      );
    },
  );
  return result;
}

class SmsRetrieverImpl implements SmsRetriever {
  const SmsRetrieverImpl(this.smartAuth);

  final SmartAuth smartAuth;

  @override
  Future<void> dispose() {
    return smartAuth.removeSmsRetrieverApiListener();
  }

  @override
  Future<String?> getSmsCode() async {
    final signature = await smartAuth.getAppSignature();
    debugPrint('App Signature: $signature');
    final res = await smartAuth.getSmsWithRetrieverApi();
    if (res.data != null && res.data!.code != null) {
      return res.data!.code!;
    }
    return null;
  }

  @override
  bool get listenForMultipleSms => false;
}
