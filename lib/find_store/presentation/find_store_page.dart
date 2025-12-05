import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class FindStorePage extends StatelessWidget {
  const FindStorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          dragStartBehavior: DragStartBehavior.down,
          primary: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ReusableRichText(
                          richData: [
                            RichTextModel(
                                text: 'Let’s',
                                textColor: AppColor.black,
                                fontSize: 21.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1),
                            RichTextModel(
                                text: ' find',
                                textColor: AppColor.pinkText,
                                fontSize: 21.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1),
                            RichTextModel(
                              text: ' You The Right',
                              textColor: AppColor.black,
                              fontSize: 21.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ],
                        ),
                        ReusableRichText(
                          richData: [
                            RichTextModel(
                                text: 'Store',
                                textColor: AppColor.pinkText,
                                fontSize: 21.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1),
                            RichTextModel(
                                text: '!',
                                textColor: AppColor.black,
                                fontSize: 21.sp,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1),
                          ],
                        ),
                      ]),
                  Spacer(),
                  ReusableSvg(imageName: SvgImages.notificationIcon)
                ],
              ),
              Row(
                children: [
                  Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(
                              0xFFE7E7F6,
                            ),
                          ),
                          borderRadius: BorderRadius.circular(16)),
                      margin: EdgeInsets.symmetric(vertical: 21.h),
                      height: 52.h,
                      width: 282.w,
                      child: TextFormField(
                        maxLines: 1,
                        showCursor: true,
                        cursorColor: AppColor.pinkAuthBackground,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(13.w),
                          hintText: 'Search by Store number',
                          hintStyle: TextStyle(
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF000000).withValues(alpha: 0.3),
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          suffixIcon: ReusableSvg(onTap: () {}, imageName: SvgImages.search),
                        ),
                      )),
                  Spacer(),
                  InkWell(onTap: () {}, child: ReusableSvg(imageName: SvgImages.filterIcon)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
