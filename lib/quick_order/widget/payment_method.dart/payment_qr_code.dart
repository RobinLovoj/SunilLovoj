import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/payment_setup/model/payment_method_model.dart';
import 'package:share_plus/share_plus.dart';

class PaymentQrCodeWidget extends HookWidget {
  final List<QrCode> qrCode;
  const PaymentQrCodeWidget({required this.qrCode});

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
        child: Center(
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(
                horizontal: 24.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ReusableText(
                  fontFamily: AppFont.poppins,
                  text: 'Payment QR Code',
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff252836),
                ),
                SizedBox(
                  height: 21.h,
                ),

                ReusableImage(
                  reusableImageType: ReusableImageType.Network,
                  imageUrl: qrCode.last.qrCodeImage,
                  height: 275.h,
                  width: 275.w,
                ),
                // Icon(
                //   Icons.qr_code_2,
                //   size: 200,
                // ),
                SizedBox(
                  height: 30.h,
                ),
                ReusableButton(
                  width: 129.w,
                  hight: 43.h,
                  onPressed: () {
                    Share.share('Qr Code: ${qrCode.last.qrCodeImage}');
                  },
                  text: 'Share',
                  suffixIcon: SizedBox(
                      width: 50.w,
                      child: ReusableSvg(imageName: SvgImages.shareForward)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
