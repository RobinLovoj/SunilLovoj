import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableEmptyBox extends HookWidget {
  final String? productname;
  final String? productTitle;
  const ReusableEmptyBox({
    super.key,
    this.productTitle,
    this.productname,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40.h),
          ReusableText(
            text: productname,
            // "Hmm, it doesn't seem like you have added anything in Readymade",
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w400,
            fontFamily: AppFont.poppins,
            color: AppColor.black.withValues(alpha: 0.6),
            fontSize: tablet.value ? 20.sp : 16.sp,
            maxLines: 2,
          ),
          SizedBox(
            height: 200.w,
            width: 200.w,
            child: Transform.scale(
              scale: 2.4,
              child: Lottie.asset(
                'assets/json/empty_box.json',
                height: 200.w,
                width: 200.w,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          ReusableText(
            text: productTitle,
            // "To add new Product click on Add Button Above.",
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w400,
            fontFamily: AppFont.poppins,
            color: AppColor.black.withValues(alpha: 0.6),
            fontSize: tablet.value ? 20.sp : 16.sp,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
