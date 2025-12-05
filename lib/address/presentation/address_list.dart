// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/address/mockData/mock_data.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

class AddressList extends HookWidget {
  const AddressList({Key? key});

  @override
  Widget build(BuildContext context) {
    var selectedAddress = useState<Map<String, String>?>(addressData[0]);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Address',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
          child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: Column(
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadiusDirectional.circular(
                        32,
                      ),
                      border: Border.all(color: Color(0xffE0E0E0), width: 1),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 4),
                          color: Color.fromARGB(0, 0, 60, 0),
                        )
                      ]),
                  child: Column(
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        separatorBuilder: (context, index) => SizedBox(
                          height: 30.h,
                        ),
                        itemCount: addressData.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                ReusableText(
                                  text: addressData[index]["name"]!,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                ),
                                ReusableText(
                                  text: addressData[index]["street"]!,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF000000),
                                ),
                                ReusableText(
                                  text: addressData[index]["city"]!,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF000000),
                                )
                              ],
                            ),
                            trailing: Radio<Map<String, String>>(
                              value: addressData[index],
                              groupValue: selectedAddress.value,
                              onChanged: (Map<String, String>? value) {
                                selectedAddress.value = value;
                                selectedAddress.notifyListeners();
                              },
                              activeColor: AppColor.pinkButton,
                            ),
                          );
                        },
                      ),
                      ReusableButton(
                          isBoxDecoration: false,
                          hight: 48.h,
                          onPressed: () {
                            GoRouter.maybeOf(context)?.push(
                                "${AppRouteName.addAddress}?isEdit='true'");
                          },
                          text: 'Edit Address',
                          fontSize: 14.sp,
                             loadingColorLeftDot: AppColor.white,
                          loadingColorRightDot: AppColor.white,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          buttonBackgroundColor: Color(0xFFFFFFFF),
                          borderSideColor: Color(0xffF603D0),
                          boderWidth: 1),
                      SizedBox(
                        height: 20.h,
                      ),
                      ReusableButton(
                          isBoxDecoration: false,
                          hight: 48.h,
                          onPressed: () {
                            GoRouter.maybeOf(context)
                                ?.push(AppRouteName.addAddress);
                          },
                          text: 'Add a New Address',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                             loadingColorLeftDot: AppColor.white,
                          loadingColorRightDot: AppColor.white,
                          buttonBackgroundColor: Color(0xFFFFFFFF),
                          borderSideColor: Color(0xffF603D0),
                          boderWidth: 1),
                      SizedBox(
                        height: 20.h,
                      ),
                    ],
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
