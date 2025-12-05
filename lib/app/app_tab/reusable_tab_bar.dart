// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ReusableTabBar extends HookWidget {
  final Widget? text;
  final List<String> tabTitles;
  final List<Widget> tabViews;
  final double? height;
  final double? tabBarWidth;
  final double? tabBarHeight;

  const ReusableTabBar({
    super.key,
    this.text,
    required this.tabTitles,
    required this.tabViews,
    this.height,
    this.tabBarWidth,
    this.tabBarHeight,
  });

  @override
  Widget build(BuildContext context) {
    final _tabController = useTabController(initialLength: tabTitles.length);

    return SizedBox(
      child: Column(
        children: [
          Container(
            height: tabBarHeight ?? 40.h,
            width: tabBarWidth ?? double.maxFinite,
            margin: EdgeInsets.symmetric(horizontal: 24.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: Color(0xffEEEEEE),
            ),
            child: TabBar(
              controller: _tabController,
              labelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Color(0xff636363),
              unselectedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
              ),
              tabAlignment: TabAlignment.fill,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColor.pinkButton,
              ),
              tabs: tabTitles.map((title) => Center(child: Text(title, textScaler: TextScaler.linear(1.0)))).toList(),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: tabViews,
            ),
          ),
        ],
      ),
    );
  }
}
