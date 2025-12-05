import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

class EditCustomerPage extends HookWidget {
  const EditCustomerPage({super.key, required this.customerNumber, required this.gender, required this.customerId});
  final String customerNumber;
  final String gender;
  final String customerId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Customers',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 24.h,
        ),
        child: Column(
          children: [
            ListTile(
              onTap: () {
                GoRouter.maybeOf(context)?.push('${AppRouteName.customerAddpage}?isEdit="true"&number=$customerNumber');
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.w),
                side: BorderSide(
                  width: 1.w,
                  color: Color(0xfff1f1f1),
                ),
              ),
              iconColor: AppColor.pinkButton,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              leading: Container(
                width: 45.w,
                height: 45.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColor.pinkButton,
                ),
                child: Icon(
                  Feather.user,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
              title: ReusableText(
                text: "Profile Edit",
                color: Color(0xFF000000),
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
              trailing: Transform.rotate(
                angle: 0,
                child: Container(
                  height: 32.h,
                  width: 32.w,
                  decoration: BoxDecoration(
                    color: Color(0xffFDDEF8),
                    borderRadius: BorderRadius.circular(32.w),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.pinkButton,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 14.h,
            ),
            ListTile(
              onTap: () {
                GoRouter.maybeOf(context)?.push('${AppRouteName.customeMeasurementListpage}/${gender}/${customerId}');
                print('${gender}, ${customerId}');
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.w),
                side: BorderSide(
                  width: 1.w,
                  color: Color(0xfff1f1f1),
                ),
              ),
              iconColor: AppColor.pinkButton,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              leading: Container(
                width: 45.w,
                height: 45.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColor.pinkButton,
                ),
                child: Icon(
                  Feather.database,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
              title: ReusableText(
                text: "Measurement Data",
                color: Color(0xFF000000),
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
              trailing: Transform.rotate(
                angle: 0,
                child: Container(
                  height: 32.h,
                  width: 32.w,
                  decoration: BoxDecoration(
                    color: Color(0xffFDDEF8),
                    borderRadius: BorderRadius.circular(32.w),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.pinkButton,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 14.h,
            ),
            ListTile(
              onTap: () {
                GoRouter.of(context).push(AppRouteName.addressList);
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.w),
                side: BorderSide(
                  width: 1.w,
                  color: Color(0xfff1f1f1),
                ),
              ),
              iconColor: AppColor.pinkButton,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              leading: Container(
                width: 45.w,
                height: 45.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColor.pinkButton,
                ),
                child: Icon(
                  Feather.truck,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
              title: ReusableText(
                text: "Delivery Address",
                color: Color(0xFF000000),
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
              trailing: Transform.rotate(
                angle: 0,
                child: Container(
                  height: 32.h,
                  width: 32.w,
                  decoration: BoxDecoration(
                    color: Color(0xffFDDEF8),
                    borderRadius: BorderRadius.circular(32.w),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.pinkButton,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 14.h,
            ),
            ListTile(
              onTap: () {
                GoRouter.maybeOf(context)?.push('${AppRouteName.orderHistoryCustomer}/${customerId}');
                print('${customerId}');
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.w),
                side: BorderSide(
                  width: 1.w,
                  color: Color(0xfff1f1f1),
                ),
              ),
              iconColor: AppColor.pinkButton,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              leading: Container(
                width: 45.w,
                height: 45.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColor.pinkButton,
                ),
                child: Icon(
                  Feather.clipboard,
                  color: Colors.white,
                  size: 18.sp,
                ),
              ),
              title: ReusableText(
                text: "Order History",
                color: Color(0xFF000000),
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
              ),
              trailing: Transform.rotate(
                angle: 0,
                child: Container(
                  height: 32.h,
                  width: 32.w,
                  decoration: BoxDecoration(
                    color: Color(0xffFDDEF8),
                    borderRadius: BorderRadius.circular(32.w),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.pinkButton,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
