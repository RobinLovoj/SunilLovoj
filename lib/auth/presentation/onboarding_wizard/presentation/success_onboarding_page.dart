import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class SuccessOnboarding extends HookWidget {
  const SuccessOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    
    // Check if user is completing profile after login (has existing profile data) vs creating new account
    final loginModel = context.read<GlobalDataCubit>().loginModel;
    final hasExistingProfile = loginModel?.user?.personalProfileStatus == true || 
                               loginModel?.user?.businessProfileStatus == true;
    
    // Show different message based on whether user is completing profile or creating account
    final message = hasExistingProfile 
        ? "Congratulations, your profile setup has been completed."
        : "Congratulations, your account has been created.";
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      width: double.maxFinite,
      height: tablet.value ? 670.h : 570.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/json/success.json',
          ),
          // Icon(
          //   Feather.check_circle,
          //   size: 120.sp,
          //   color: Colors.green,
          // ),
          SizedBox(
            height: 30.h,
          ),
          ReusableText(
            text: "Success",
            textStyle: TextStyle(
              fontSize: tablet.value ? 34.sp : 30.sp,
              color: Color(0xff000000),
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          ReusableText(
            text: message,
            textAlign: TextAlign.center,
            textStyle: TextStyle(
              fontSize: tablet.value ? 18.sp : 16.sp,
              color: Color(0xff000000),
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
