// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class GenderDailouge {
  BuildContext context;
  Function(String gender)? onChange;
  List<String>? items;
  GenderDailouge({
    required this.context,
    this.onChange,
    this.items = const ['Female', 'Male'],
  });
  show() {
    ValueNotifier<String> _gender = ValueNotifier<String>(items![0]);
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32))),
          child: Container(
            width: ScreenUtil().setWidth(354),
            height: ScreenUtil().setHeight(255),
            alignment: Alignment.topCenter,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
            ),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: ScreenUtil().setHeight(40),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(),
                        ReusableText(
                          text: "Choose The Gender",
                          fontFamily: AppFont.poppins,
                          fontSize: ScreenUtil().setSp(18),
                          fontWeight: FontWeight.w600,
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 24.w),
                          child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Icon(
                                MaterialIcons.cancel,
                                color: AppColor.pinkButton,
                                size: 24.w,
                              )),
                        ),
                      ],
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: _gender,
                    builder: (context, value, child) => Container(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          GestureDetector(
                            onTap: () {
                              _gender.value = items![0];

                              if (onChange != null) {
                                onChange!(_gender.value);
                                Navigator.pop(context);
                              }
                            },
                            child: Container(
                              width: ScreenUtil().setWidth(138),
                              height: ScreenUtil().setHeight(148),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: ScreenUtil().setWidth(1),
                                  color: _gender.value == items![0] ? AppColor.pinkButton : Color(0xffcbcbcb),
                                ),
                                borderRadius: BorderRadius.circular(ScreenUtil().setWidth(16)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    SvgImages.female_svg,
                                    fit: BoxFit.none,
                                  ),
                                  SizedBox(
                                    height: ScreenUtil().setHeight(5),
                                  ),
                                  ReusableText(
                                    text: items![0],
                                    textAlign: TextAlign.center,
                                    color: AppColor.pinkButton,
                                    fontSize: ScreenUtil().setSp(14),
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _gender.value = items![1];
                              if (onChange != null) {
                                onChange!(_gender.value);
                                Navigator.pop(context);
                              }
                            },
                            child: Container(
                              width: ScreenUtil().setWidth(138),
                              height: ScreenUtil().setHeight(148),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: ScreenUtil().setWidth(1),
                                  color: _gender.value == items![1] ? AppColor.pinkButton : Color(0xffcbcbcb),
                                ),
                                borderRadius: BorderRadius.circular(ScreenUtil().setWidth(16)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    SvgImages.male_svg,
                                    fit: BoxFit.none,
                                  ),
                                  SizedBox(
                                    height: ScreenUtil().setHeight(5),
                                  ),
                                  ReusableText(
                                    text: items![1],
                                    textAlign: TextAlign.center,
                                    color: AppColor.pinkButton,
                                    fontSize: ScreenUtil().setSp(14),
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
