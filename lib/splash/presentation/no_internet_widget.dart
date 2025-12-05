import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class NoInternetWidget extends HookWidget {
  final VoidCallback onTryGain;
  const NoInternetWidget({super.key, required this.onTryGain});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableImage(
                assetsImageName: 'assets/images/no_net.png',
                width: 300.w,
                height: 300.h,
                boxFit: BoxFit.contain,
                reusableImageType: ReusableImageType.Assets,
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: 'Oops, No Internet Connection',
                color: Color(0xff000000),
                fontSize: 20.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 15.h,
              ),
              ReusableText(
                text: 'Make sure wifi or celluar data is turn on and then try again',
                color: Color(0xff000000),
                fontSize: 14.sp,
                fontFamily: AppFont.poppins,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.w400,
                maxLines: 2,
              ),
              SizedBox(
                height: 30.h,
              ),
              ReusableButton(
                hight: 53.h,
                width: 180.w,
                borderRadius: 24.r,
                text: 'Try Again',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColor.white,
                borderSideColor: AppColor.pinkText,
                buttonBackgroundColor: AppColor.pinkText,
                fontFamily: AppFont.poppins,
                onPressed: onTryGain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
