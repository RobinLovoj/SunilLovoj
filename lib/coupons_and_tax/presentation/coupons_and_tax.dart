// library animated_button_bar;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/coupons_and_tax/presentation/coupons_tab_page.dart';
import 'package:lovoj/coupons_and_tax/presentation/tax_tab_page.dart';

class AnimatedButtonBar extends HookWidget {
  AnimatedButtonBar({super.key});

  @override
  Widget build(BuildContext context) {
    final _tabController = useTabController(initialLength: 2);

    List<Widget> _pages = [
      CouponsTab(),
      TaxTab(),
    ];
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        centerTitle: true,
        title: ReusableText(
          text: 'Coupons & Tax',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                border: Border.all(
                  color: AppColor.pinkButton,
                  width: 1.w,
                ),
                color: Colors.white,
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColor.pinkButton,
                  borderRadius: BorderRadius.circular(15.r),
                ),
                unselectedLabelColor: Colors.black,
                labelColor: Colors.white,
                labelStyle: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
                tabs: [
                  Text("Coupons"),
                  Text("Tax"),
                ],
              ),
            ),
            SizedBox(
              height: 15.h,
            ),
            Expanded(
              child: TabBarView(
                physics: ClampingScrollPhysics(),
                controller: _tabController,
                children: _pages.map((e) => e).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
