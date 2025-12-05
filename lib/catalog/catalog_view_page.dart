import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/catalog/catalog_flip_animation.dart';

class CatalogViewPage extends HookWidget {
  const CatalogViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Catalog",
          textStyle: TextStyle(
            fontSize: 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Hero(
                tag: "fgfds",
                child: FlipBook(
                  containerSize: Size(double.maxFinite.w, 700.h),
                  bookSize: Size(double.maxFinite.w, 700.h),
                  scaleAspect: 0.7,
                  bookOutColor: Color(0xff898EAB),
                  bookInColor: Color(0xffD9D9D9),
                  pages: [
                    Image.network(
                      'https://images.unsplash.com/photo-1601412436009-d964bd02edbc?q=80&w=2864',
                      fit: BoxFit.fitHeight,
                      width: double.maxFinite.w,
                      height: 700.h,
                    ),
                    Container(color: Colors.blue, width: double.maxFinite.w, height: 700.h),
                    Container(color: Colors.red, width: double.maxFinite.w, height: 700.h),
                    Container(color: Colors.yellow, width: double.maxFinite.w, height: 700.h),
                    Container(color: Colors.green, width: double.maxFinite.w, height: 700.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
