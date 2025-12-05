// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/master_tailor/mock_data/master_tailor_mock_data.dart';

class PatternsWidget extends HookWidget {
  PatternsWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (context, index) => SizedBox(height: 15.h),
          itemCount: cutPatternsList.length,
          itemBuilder: (context, index) {
            return HookBuilder(builder: (context) {
              return Container(
                margin: EdgeInsets.symmetric(
                  horizontal: 15.w,
                ),
                child: Column(
                  children: [
                    ReusableText(
                      text: cutPatternsList[index].title,
                      fontFamily: AppFont.poppins,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff0000000).withValues(alpha: 0.50),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 22.h),
                      width: double.infinity,
                      height: 164.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadiusDirectional.circular(10.w),
                          color: Color(0xffF7F7F7),
                          image: DecorationImage(
                            image: NetworkImage(
                              cutPatternsList[index].imageUrl,
                            ),
                          )),
                    ),
                  ],
                ),
              );
            });
          },
        ),
      ],
    );
  }
}
