import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AboutUsPage extends HookWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        centerTitle: true,
        title: ReusableText(
          text: "About Us",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Color(0xff252836),
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              Center(
                child: Container(
                  child: ReusableText(
                    textAlign: TextAlign.center,
                    text: "About Lovoj Business",
                    textStyle: TextStyle(
                      fontSize: 30.sp,
                      color: Color(0xff000000),
                      fontFamily: AppFont.jost,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 10.h),
                child: ReusableImage(
                  height: 10.h,
                  assetsImageName: PngImages.styleImg,
                  reusableImageType: ReusableImageType.Assets,
                ),
              ),
              SizedBox(
                height: 35.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: ReusableText(
                  maxLines: 7,
                  textAlign: TextAlign.center,
                  text:
                      "“Omni-Channel Order Management System which manage Retail Shop and E-commerce business at the same time for Designers, Tailor/Boutiques, Fabrics, Factories and Accessories.”",
                  textStyle: TextStyle(
                    fontSize: 18.sp,
                    color: Color(0xff797979),
                    fontFamily: AppFont.nunito,
                    fontWeight: FontWeight.w400,
                    height: 1.5.h,
                  ),
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              ReusableImage(
                assetsImageName: PngImages.aboutImg1,
                reusableImageType: ReusableImageType.Assets,
              ),
              SizedBox(
                height: 30.h,
              ),
              ReusableImage(
                assetsImageName: PngImages.aboutImg2,
                reusableImageType: ReusableImageType.Assets,
              ),
              SizedBox(
                height: 30.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
