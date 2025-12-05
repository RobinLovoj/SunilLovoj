import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';

showContrastPopup(BuildContext context, {required List<B2CContrast> contrast}) {
  Widget _buildButton(Color colr) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              width: 6.w,
              color: Colors.black,
            ),
            borderRadius: BorderRadius.circular(
              100.w,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                margin: EdgeInsets.only(left: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                margin: EdgeInsets.only(bottom: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  ReusableDailog(
    context: context,
    contentPadding: EdgeInsets.symmetric(
      horizontal: 24.w,
    ),
    child: SizedBox(
      width: double.maxFinite,
      height: 640.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 10.w,
                    ),
                    ReusableText(
                      text: "Contrast",
                      fontSize: 20.sp,
                    ),
                  ],
                ),
                ReusableCloseIcon(
                  iconColor: AppColor.pinkButton,
                  onTap: () {
                    context.pop();
                  },
                )
              ],
            ),
            Expanded(
              flex: 9,
              child: contrast.isNotEmpty
                  ? ListView.separated(
                      itemBuilder: (context, index) {
                        B2CContrast item = contrast[index];
                        return Container(
                          width: double.maxFinite,
                          margin: EdgeInsets.all(4.w),
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              width: 1.w,
                              color: AppColor.greyText.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10.h,
                            children: [
                              ReusableText(
                                text: "${item.name}" +
                                    (item.contrastType != null &&
                                            item.contrastType == 'Style Contrast' &&
                                            item.type != null
                                        ? " (${item.type})"
                                        : ""),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              Row(
                                spacing: 10.w,
                                children: [
                                  if (item.imageUrl != null)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.white,
                                        borderRadius: BorderRadius.circular(6.r),
                                        border: Border.all(
                                          width: 1.w,
                                          color: AppColor.greyText.withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: ReusableImage(
                                        imageUrl: item.imageUrl,
                                        reusableImageType: ReusableImageType.Network,
                                        width: 120.w,
                                        height: 120.w,
                                        boxFit: BoxFit.contain,
                                      ),
                                    ),
                                  if (item.contrastType != null &&
                                      item.contrastType != 'Style Contrast' &&
                                      item.type != null)
                                    ReusableText(text: item.type),
                                  if (item.fabricImageUrl != null)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.white,
                                        borderRadius: BorderRadius.circular(6.r),
                                        border: Border.all(
                                          width: 1.w,
                                          color: AppColor.greyText.withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: ReusableImage(
                                        imageUrl: item.fabricImageUrl,
                                        reusableImageType: ReusableImageType.Network,
                                        width: 120.w,
                                        height: 120.w,
                                        boxFit: BoxFit.fill,
                                      ),
                                    ),
                                  if (item.name == 'Button Holes' && item.colorCode != null)
                                    Container(
                                      height: 60.w,
                                      width: 80.w,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            height: 48.w,
                                            width: 80.w,
                                            alignment: Alignment.center,
                                            child: Container(
                                              height: 13.h,
                                              width: double.maxFinite,
                                              decoration: BoxDecoration(
                                                color:
                                                    Color(int.parse(item.colorCode.toString().replaceAll("#", "0xff"))),
                                                borderRadius: BorderRadius.circular(
                                                  16.r,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 60.w,
                                            height: 2.5.h,
                                            color: AppColor.white,
                                          ),
                                          Container(
                                            height: 55.w,
                                            width: 55.w,
                                            alignment: Alignment.center,
                                            child: Container(
                                              width: 42.w,
                                              height: 42.w,
                                              alignment: Alignment.center,
                                              child: _buildButton(
                                                Colors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                        height: 10.h,
                      ),
                      itemCount: contrast.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                    )
                  : Text("No Contrast for This Product"),
            ),
          ],
        ),
      ),
    ),
  ).simple();
}
