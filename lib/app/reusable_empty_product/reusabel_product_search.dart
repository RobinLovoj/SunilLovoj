import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ReusableProductSearch extends HookWidget {
  final String? message;
  const ReusableProductSearch({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 50.h,
        ),
        Center(
          child: Lottie.asset(
            'assets/json/empty_product.json',
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Center(
          child: ReusableText(
            text: message ?? "Search Some Products to Add to the List",
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w400,
            fontFamily: AppFont.poppins,
            color: AppColor.black.withValues(alpha: 0.6),
            fontSize: 16.sp,
            maxLines: 2,
          ),
        )
      ],
    );
  }
}
