// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/help_and_support/mock_data/help_support_mock_data.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPage extends HookWidget {
  SupportPage();

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        onPressed: () {
          Navigator.pop(context);
        },
        title: ReusableText(
          text: 'Contact Us',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 10.h,
              ),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: supportExpandedList.length,
                itemBuilder: (context, index) {
                  return HookBuilder(
                    builder: (context) {
                      final _animationController =
                          useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                      var _isStyleCustomerDetails = useState<bool>(false);

                      return Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                                border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
                                borderRadius: BorderRadius.circular(12.w)),
                            child: ExpansionTile(
                              initiallyExpanded: true,
                              onExpansionChanged: (value) {
                                _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                                if (_isStyleCustomerDetails.value) {
                                  _animationController.forward();
                                } else {
                                  _animationController.reverse();
                                }
                              },
                              leading: supportExpandedList[index].icon,
                              title: ReusableText(
                                text: supportExpandedList[index].title,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff0E0E0E),
                                fontFamily: AppFont.poppins,
                              ),
                              trailing: AnimatedBuilder(
                                animation: _animationController,
                                builder: (context, child) => Transform.rotate(
                                  angle: _animationController.value * 3.2,
                                  child: Icon(
                                    Icons.keyboard_arrow_down_outlined,
                                    color: AppColor.pinkText,
                                    size: tablet.value ? 32.sp : 30.sp,
                                  ),
                                ),
                              ),
                              children: [
                                Container(
                                  width: double.maxFinite,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      supportExpandedList[index].customerItem != null
                                          ? Container(
                                              child: ListView.builder(
                                                itemCount: supportExpandedList[index].customerItem!.length,
                                                shrinkWrap: true,
                                                itemBuilder: (context, itemIndex) {
                                                  return ListTile(
                                                    onTap: () {
                                                      if (itemIndex == 1) {
                                                        GoRouter.maybeOf(context)?.push(AppRouteName.chatPage);
                                                      }
                                                    },
                                                    leading: supportExpandedList[index].customerItem![itemIndex].icon,
                                                    title: ReusableText(
                                                      text: supportExpandedList[index].customerItem![itemIndex].title,
                                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                                      fontWeight: FontWeight.w500,
                                                      color: Color(0xff0E0E0E),
                                                      fontFamily: AppFont.poppins,
                                                    ),
                                                  );
                                                },
                                              ),
                                            )
                                          : Column(
                                              children: [
                                                Divider(
                                                  height: 2.h,
                                                  color: Colors.grey,
                                                ),
                                                Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          height: 6.h,
                                                          width: 6.w,
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(50),
                                                              color: Color(0xffF603D0)),
                                                        ),
                                                        SizedBox(
                                                          width: 25.w,
                                                        ),
                                                        GestureDetector(
                                                          onTap: () async {
                                                            String phoneNumber = '+91 8800325124';
                                                            String androidUrl =
                                                                "whatsapp://send?phone=$phoneNumber&text=Hi, I need some help";
                                                            String iosUrl =
                                                                "https://wa.me/$phoneNumber?text=${Uri.parse('Hi, I need some help')}";

                                                            try {
                                                              if (Platform.isIOS) {
                                                                if (await canLaunchUrl(Uri.parse(iosUrl))) {
                                                                  await launchUrl(Uri.parse(iosUrl));
                                                                } else {
                                                                  ReusableSnackbar(
                                                                          message: 'Something Wrong',
                                                                          isDefault: false,
                                                                          isError: true)
                                                                      .showSnackMessage();
                                                                }
                                                              } else {
                                                                if (await canLaunchUrl(Uri.parse(androidUrl))) {
                                                                  await launchUrl(Uri.parse(androidUrl));
                                                                } else {
                                                                  ReusableSnackbar(
                                                                          message: 'Something Wrong',
                                                                          isDefault: false,
                                                                          isError: true)
                                                                      .showSnackMessage();
                                                                }
                                                              }
                                                            } on Exception {
                                                              ReusableSnackbar(
                                                                      message: 'WhatsApp is not installed.',
                                                                      isDefault: false,
                                                                      isError: true)
                                                                  .showSnackMessage();
                                                            }
                                                          },
                                                          child: ReusableText(
                                                            text: '+91 8800325124',
                                                            fontSize: 14.sp,
                                                            fontWeight: FontWeight.w400,
                                                            color: Color(0xff000000).withValues(alpha: 0.7),
                                                            fontFamily: AppFont.poppins,
                                                          ),
                                                        ),
                                                      ],
                                                    )),
                                              ],
                                            )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ));
                    },
                  );
                },
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
