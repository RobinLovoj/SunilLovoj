import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:share_plus/share_plus.dart';

class BanckAccountWiget extends HookWidget {
  final List<Account> account;
  const BanckAccountWiget({required this.account});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: 'Select Payment Method',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableText(
                fontFamily: AppFont.poppins,
                text: 'Account Number',
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff252836),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: account.last.accNumber,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000).withValues(alpha: 0.5),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: 'Bank Name',
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff252836),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: account.last.bankName,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000).withValues(alpha: 0.5),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: 'IFSC/Routing Number',
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff252836),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: account.last.ifscCode,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000).withValues(alpha: 0.5),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: 'Account Holder Name',
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff252836),
              ),
              SizedBox(
                height: 21.h,
              ),
              ReusableText(
                fontFamily: AppFont.poppins,
                text: account.last.accHolderName,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000).withValues(alpha: 0.5),
              ),
              SizedBox(
                height: 40.h,
              ),
              Center(
                child: ReusableButton(
                  width: 129.w,
                  hight: 43.h,
                  onPressed: () {
                    Share.share(
                        'Account Details: ${account.last.accNumber} ,${account.last.bankName}, ${account.last.ifscCode}, ${account.last.accHolderName}');
                  },
                  text: 'Save',
                  suffixIcon: SizedBox(width: 50.w, child: ReusableSvg(imageName: SvgImages.shareForward)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
