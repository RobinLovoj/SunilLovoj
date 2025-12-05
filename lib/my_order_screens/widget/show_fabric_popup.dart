import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

showFabricPopup(BuildContext context, {required String fabricName, required String fabricMaterial, required String fabricImage}) {
  ReusableDailog(
    context: context,
    backGroundCOlor: AppColor.white,
    barrierDismiss: true,
    borderRadius: 12.r,
    contentPadding: EdgeInsets.symmetric(horizontal: 24.w),
    child: SizedBox(
      width: double.maxFinite,
      height: 240.h,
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
                      width: 20.w,
                    ),
                    ReusableText(
                      text: "Fabric",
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
            SizedBox(
              height: 40.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 20.w,
                ),
                GestureDetector(
                  onTap: () {
                    if (fabricImage.isNotEmpty) {
                      displayLargeImage(
                        context,
                        path: fabricImage,
                        imageType: ReusableImageType.Network,
                      );
                    }
                  },
                  child: ReusableImage(
                    imageUrl: fabricImage,
                    width: 150.w,
                    height: 123.h,
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 120.w,
                      child: ReusableText(
                        text: fabricName,
                        maxLines: 2,
                        fontFamily: AppFont.jost,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                      width: 120.w,
                      child: ReusableText(
                        text: fabricMaterial,
                        maxLines: 2,
                        fontFamily: AppFont.jost,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff979797),
                      ),
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    ),
  ).simple();
}
