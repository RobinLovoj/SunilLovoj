// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/presentation/login/event/login_event.dart';
import 'package:lovoj/auth/presentation/login/state/login_state.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/worker/login/event/worker_login_event.dart';
import 'package:lovoj/worker/login/state/worker_login_state.dart';

class AccountStatusPage extends HookWidget {
  const AccountStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    void showpop() {
      showDialog(
        barrierDismissible: true,
        context: context,
        builder: (_) {
          return HookBuilder(builder: (context) {
            final _storeController = useTextEditingController();
            final _emailController = useTextEditingController();
            final _passwordController = useTextEditingController();
            var _isLoading = useState<bool>(false);
            final tablet = useListenable(isTablet);
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
              child: AnimatedContainer(
                duration: Duration.zero,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(32.w),
                ),
                height: (388.h + 45),
                width: 327.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "Confirm De-Activation",
                          fontFamily: AppFont.poppins,
                          fontSize: tablet.value ? 20.sp : 18.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff242424),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ReusableCloseIcon(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          size: 18.sp,
                          iconColor: AppColor.pinkButton,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      controller: _storeController,
                      excludedLabelText: "Store Id",
                      hintText: "Enter Store Id",
                      enableBorderColor: Colors.black.withAlpha(20),
                      disabledBorderColor: Colors.black.withAlpha(20),
                      focusedBorderColor: AppColor.pinkButton,
                      boderRadius: 8.w,
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: "Email",
                      hintText: "Enter Email",
                      controller: _emailController,
                      enableBorderColor: Colors.black.withAlpha(20),
                      disabledBorderColor: Colors.black.withAlpha(20),
                      focusedBorderColor: AppColor.pinkButton,
                      boderRadius: 8.w,
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      obscureText: true,
                      controller: _passwordController,
                      excludedLabelText: "Password",
                      enableBorderColor: Colors.black.withAlpha(20),
                      disabledBorderColor: Colors.black.withAlpha(20),
                      focusedBorderColor: AppColor.pinkButton,
                      hintText: "Enter Password",
                      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                      boderRadius: 8.w,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    BlocConsumer<AuthBlocBloc, AuthBlocState>(
                      listener: (context, state) {
                        if (state is LoginState) {
                          if (state.loginModel != null && state.loginModel!.user != null) {
                            BlocProvider.of<AuthBlocBloc>(context).add(RemoveAccountEvent(context: context));
                          }
                        }
                        if (state is WorkerLoginState) {
                          if (state.workerLoginModel != null && state.workerLoginModel!.worker != null) {
                            BlocProvider.of<AuthBlocBloc>(context).add(RemoveAccountEvent(context: context));
                          }
                        }
                      },
                      builder: (context, state) {
                        return Align(
                          alignment: Alignment.center,
                          child: ReusableButton(
                            borderRadius: 15.r,
                            hight: 47.h,
                            width: 190.w,
                            text: 'De-Activate Account',
                            fontSize: 16.sp,
                            isBoxDecoration: true,
                            isLoading: _isLoading.value,
                            loadingColorLeftDot: AppColor.white,
                            loadingColorRightDot: AppColor.white,
                            boxShadowColor: AppColor.pinkButton.withAlpha(60),
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.white,
                            borderSideColor: AppColor.pinkText,
                            buttonBackgroundColor: AppColor.pinkButton,
                            fontFamily: AppFont.poppins,
                            onPressed: () {
                              if (_storeController.text.trim().toLowerCase() ==
                                  context.read<GlobalDataCubit>().storeNumber.toString().trim().toLowerCase()) {
                                _isLoading.value = true;
                                _isLoading.notifyListeners();
                                String? storeType = context.read<GlobalDataCubit>().loginModel!.user != null
                                    ? context.read<GlobalDataCubit>().loginModel!.user?.storeType
                                    : context.read<GlobalDataCubit>().loginModel!.worker?.storeType;
                                String? role = context.read<GlobalDataCubit>().loginModel!.user != null
                                    ? context.read<GlobalDataCubit>().loginModel!.user!.role
                                    : context.read<GlobalDataCubit>().loginModel!.worker!.role;
                                if (role == 'admin') {
                                  BlocProvider.of<AuthBlocBloc>(context).add(LoginEvent(
                                    email: _emailController.text,
                                    password: _passwordController.text,
                                    storeType: storeType,
                                    context: context,
                                    role: role,
                                  ));
                                } else {
                                  BlocProvider.of<AuthBlocBloc>(context).add(WorkerLoginEvent(
                                    email: _emailController.text,
                                    password: _passwordController.text,
                                    storeNumber: _storeController.text,
                                    context: context,
                                    role: role,
                                  ));
                                }
                              } else {
                                Navigator.pop(context);
                                ReusableSnackbar(message: "InValid Store Id", isDefault: false, isError: true)
                                    .showSnackMessage();
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          });
        },
      );
    }

    void showDeletePopup() {
      ReusableDailog(
        titlePadding: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
        alertTitle: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: "Delete Account",
              color: AppColor.pinkButton,
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
            ),
            ReusableCloseIcon(
              size: 18.sp,
              onTap: () {
                GoRouter.of(context).pop();
              },
            ),
          ],
        ),
        context: context,
        contentPadding: EdgeInsets.only(
          left: 12.w,
          right: 12.w,
          top: 6.h,
          bottom: 12.h,
        ),
        alertContent: ReusableText(
          text:
              "Are you sure, you want to de-activate your account.\nBy doing this you won't be able to use this account further",
          maxLines: 6,
          fontSize: 14.sp,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
        alertActions: [
          ReusableButton(
            width: 60.w,
            hight: 37.h,
            borderRadius: 12.r,
            buttonBackgroundColor: AppColor.white,
            borderSideColor: AppColor.pinkButton,
            onPressed: () {
              GoRouter.of(context).pop();
            },
            text: "No",
            textColor: AppColor.pinkButton,
            fontSize: 12.sp,
          ),
          SizedBox(
            width: 5.w,
          ),
          ReusableButton(
            width: 60.w,
            hight: 37.h,
            borderRadius: 12.r,
            loadingColorLeftDot: AppColor.white,
            loadingColorRightDot: AppColor.white,
            onPressed: () {
              GoRouter.of(context).pop();
              showpop();
            },
            text: "Yes",
            textColor: AppColor.white,
            fontSize: 12.sp,
          )
        ],
      ).alert();
    }

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        centerTitle: true,
        title: ReusableText(
          text: "Account Status",
          textStyle: TextStyle(
            fontSize: 18.sp,
            color: Color(0xff252836),
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: Column(
          children: [
            ReusableImage(
              assetsImageName: PngImages.account_access,
              reusableImageType: ReusableImageType.Assets,
              boxFit: BoxFit.fitHeight,
              height: 250.h,
              width: double.maxFinite,
            ),
            SizedBox(
              height: 10.h,
            ),
            ReusableButton(
              hight: 47.h,
              borderRadius: 12.r,
              fontSize: 14.sp,
              width: double.maxFinite,
              textColor: AppColor.black,
              buttonBackgroundColor: AppColor.white,
              borderSideColor: AppColor.pinkButton,
              onPressed: () {
                showDeletePopup();
              },
              text: 'De-Activate Account',
            )
          ],
        ),
      )),
    );
  }
}
