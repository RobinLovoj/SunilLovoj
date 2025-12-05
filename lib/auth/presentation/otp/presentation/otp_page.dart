import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/one_signal/one_signal_init.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/presentation/sign_up/event/check_mail_event.dart';
import 'package:lovoj/auth/presentation/sign_up/event/sign_up_event.dart';
import 'package:lovoj/auth/presentation/sign_up/state/sign_up_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/widget/cancel_edit_popup.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

class OtpPage extends HookWidget with ValidationMixin {
  final String? userEmail;
  final String? fullName;
  final String? number;
  final String? password;
  final String? storeType;
  final String? role;
  final String? otp;
  final String? countryCode;
  final String? stylishLocation;
  final String? stylishFulladdress;
  final String? stylistType;
  final String loginType;

  OtpPage(
      {this.userEmail,
      this.fullName,
      this.number,
      this.password,
      this.storeType,
      this.role,
      this.otp,
      this.countryCode,
      this.stylishLocation,
      this.stylishFulladdress,
      this.stylistType,
      this.loginType = 'password'});

  @override
  Widget build(BuildContext context) {
    var resendOtp = useState<bool>(false);
    var _showOtp = useState<bool>(true);
    final _formKey = useFormKey();
    var smsRetriever = useMemoized(() => SmsRetrieverImpl(SmartAuth.instance));
    final tablet = useListenable(isTablet);

    final defaultOtpPinTheme = PinTheme(
      width: tablet.value ? 80.w : 50.w,
      height: tablet.value ? 80.w : 50.w,
      textStyle: TextStyle(
        fontSize: tablet.value ? 32.sp : 18.sp,
        color: AppColor.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.pinkButton,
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
      extendBodyBehindAppBar: true,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: BlocConsumer<AuthBlocBloc, AuthBlocState>(
          listener: (context, state) async {
            if (state is SignUpState && state.apiStatusEnum == ApiStatusEnum.success) {
              _showOtp.value = false;
              _showOtp.notifyListeners();
              if (storeType?.toLowerCase() == 'stylish') {
                GoRouter.of(context).go('${AppRouteName.stylistPage}/${storeType.toString().toTitleCase()}');
              } else {
                String? _playId = await SecureStorage().readSecureData(key: StorageKey.ONE_SIGNAL_PLAYER_ID);
                BlocProvider.of<AuthBlocBloc>(context).add(const LoginEvent().copyWith(
                  email: userEmail,
                  storeType: storeType,
                  password: password,
                  storeId: '',
                  role: 'admin',
                  context: context,
                  fcmToken: _playId != null ? _playId : 'not found',
                ));
              }
            }
            if (state is LoginState && state.apiStatusEnum == ApiStatusEnum.success) {
              if (state.loginModel != null && state.loginModel!.user != null) {
                OneSignalNoti().Login(
                  userId: state.loginModel!.user?.id ?? null,
                  role: state.loginModel!.user?.storeType ?? null,
                  username: state.loginModel!.user?.name ?? null,
                );
                OneSignalNoti().addEmailandPhone(
                  email: state.loginModel!.user?.email ?? null,
                  phone: state.loginModel!.user?.mobileNumber ?? null,
                );
                final loginModel = state.loginModel!;
                final user = loginModel.user!;
                final userType = user.storeType;
                String? deepHistory = deep_history.value;
                if (deepHistory != null) {
                  Uri link = Uri.parse(deepHistory);
                  Map<String, dynamic> path = link.queryParameters;
                  if (path['deffer'].toString().startsWith('VSTR')) {
                    debugPrint("Redirect to home Page");
                    context.go('${AppRouteName.homeRouteName}/$userType');
                    context
                        .push(
                            "${AppRouteName.visitStoreRouteName}?id=${path['deffer'].toString().replaceAll('VSTR', "")}")
                        .then((res) => deep_history.value = null);
                  } else if (path['deffer'].toString().startsWith('SPPR')) {
                    String pId = path['deffer'].toString().replaceAll('SPPR', '');
                    String dashNumber = path['dN'].toString();
                    String storeNumber = path['sN'].toString();
                    debugPrint("Redirect to home Page");
                    context.go('${AppRouteName.homeRouteName}/$userType');
                    context
                        .push(
                            '${AppRouteName.shopProductRoute}?dashNumber=${dashNumber}&storeNumber=${storeNumber}&id=${pId}')
                        .then((res) => deep_history.value = null);
                  }
                } else {
                  if (userType == 'Designer') {
                    SecureStorage().readSecureData(key: StorageKey.PROFILE_SKIP).then((value) {
                      if (!(user.personalProfileStatus || user.businessProfileStatus)) {
                        debugPrint("Profile Status false");
                        if (value != null && DateTime.now().difference(DateTime.parse(value)).inDays < 7) {
                          debugPrint("Profile Skiped");
                          context.go('${AppRouteName.homeRouteName}/$userType');
                        } else {
                          debugPrint("Onboarding Wizard");
                          context.push(AppRouteName.areYouPage);
                        }
                      } else if (!user.productStatus ||
                          !user.measurmentStatus ||
                          !user.fabricStatus ||
                          user.specialist.isEmpty ||
                          !user.websitePermission) {
                        debugPrint("Onboarding Wizard");
                        final profession = "${context.read<GlobalDataCubit>().profession ?? 'Both Ladies & Gents'}";
                        context.push(
                            "${AppRouteName.onboardingWizardPage}?job=$profession");
                      } else {
                        debugPrint("Redirect to home Page");
                        context.go('${AppRouteName.homeRouteName}/$userType');
                      }
                    });
                  } else if (userType == 'Factory') {
                    context.go(AppRouteName.factoryHomeRouteName);
                  } else if (userType == 'Fabric') {
                    context.go('${AppRouteName.homeRouteName}/$userType');
                  } else if (user.role == "stylish") {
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
                  } else {
                    debugPrint("UserType --> ${user.toJson()}");
                    context.go(AppRouteName.aboutUsPage);
                  }
                }
              }
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 24.w, right: 24.w),
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(
                            child: Container(
                              height: tablet.value ? 340.h : 240.h,
                              width: tablet.value ? 340.w : 240.w,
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
                              resendOtp.value == false && _showOtp.value
                                  ? SizedBox(
                                      width: tablet.value ? 205.w : 105.w,
                                      child: ReusableTimerWidget(
                                        countDown: true,
                                        countDownStartAt: Duration(seconds: 60),
                                        enableAlert: true,
                                        showDay: false,
                                        showHour: false,
                                        showMilliseconds: false,
                                        backroundColor: AppColor.pinkButton,
                                        timerColor: AppColor.pinkButton,
                                        onAlert: (timer) {
                                          if (timer.seconds == 0) {
                                            resendOtp.value = true;
                                            resendOtp.notifyListeners();
                                          }
                                        },
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        resendOtp.value = false;
                                        BlocProvider.of<AuthBlocBloc>(context).add(CheckMailEvent(
                                          context: context,
                                          email: userEmail,
                                          fullName: fullName,
                                          number: number,
                                          password: password,
                                          storeType: storeType,
                                          countryCode: countryCode,
                                          isResend: true,
                                        ));
                                      },
                                      child: ReusableText(
                                        fontSize: tablet.value ? 24.sp : 18.sp,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                        text: 'Send again',
                                        color: AppColor.pinkButton,
                                      ),
                                    ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ReusableText(
                                text: "Type the verification code",
                                fontSize: tablet.value ? 28.sp : 18.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff000000).withValues(alpha: 0.70),
                              ),
                              ReusableText(
                                text: "We've Sent on",
                                fontSize: tablet.value ? 28.sp : 18.sp,
                                textAlign: TextAlign.center,
                                maxLines: 4,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff000000).withValues(alpha: 0.70),
                              ),
                              loginType == "password"
                                  ? ReusableText(
                                      text: "+${countryCode ?? ''} $number",
                                      fontSize: tablet.value ? 28.sp : 18.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                      color: AppColor.pinkButton,
                                    )
                                  : SizedBox.shrink(),
                              loginType == "password"
                                  ? ReusableText(
                                      text: "OR",
                                      fontSize: tablet.value ? 32.sp : 20.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppFont.poppins,
                                      color: AppColor.black,
                                    )
                                  : SizedBox.shrink(),
                              ReusableText(
                                text: "$userEmail",
                                fontSize: tablet.value ? 28.sp : 18.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                                color: AppColor.pinkButton,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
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
                              if (loginType == "password") {
                                if (pin.isNotEmpty && pin.length > 5) {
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
                                      stylistLocation: stylishLocation,
                                      stylistFullAddress: stylishFulladdress,
                                      stylistType: stylistType,
                                    ),
                                  );
                                }
                              } else {
                                if (pin.isNotEmpty && pin.length > 5) {
                                  BlocProvider.of<AuthBlocBloc>(context).add(
                                    LoginWithOtpEvent(
                                      email: userEmail ?? '',
                                      context: context,
                                      role: role ?? 'admin',
                                      otp: pin,
                                      storeType: storeType,
                                      stylistType: stylistType,
                                      stylistFullAddress: stylishFulladdress,
                                      stylistLocation: stylishLocation,
                                    ),
                                  );
                                }
                              }
                            },
                          ),
                          SizedBox(
                            height: 80.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                state is SingingLoadingState
                    ? Container(
                        width: double.maxFinite,
                        height: 840.h,
                        color: Colors.black.withValues(alpha: 0.7),
                        child: Center(
                          child: ReusableCircularProgress.dotProgressIndicator(
                            size: 48.w,
                          ),
                        ))
                    : SizedBox.shrink(),
              ],
            );
          },
        ),
      ),
    );
  }
}
