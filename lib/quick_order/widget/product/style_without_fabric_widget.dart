import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ProductStyleWidget extends HookWidget {
  const ProductStyleWidget({
    required this.onRemove,
    required this.title,
    required this.type,
    required this.image,
    this.hideClose = false,
  });
  final VoidCallback onRemove;
  final String title;
  final String type;
  final String image;
  final bool hideClose;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            width: 1.w,
            color: Color(0xffe8e6ea),
          ),
          color: Color(0xffFFFFFF)),
      child: Container(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: Container(
                height: tablet.value ? 68.h : 60.h,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 10.w),
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  direction: Axis.horizontal,
                  children: [
                    ReusableText(
                      text: title,
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    ReusableText(
                      text: ' "${type}"',
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      maxLines: 2,
                      color: AppColor.pinkButton,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 1,
              child: Container(
                height: tablet.value ? 65.h : 60.h,
                child: Center(
                  child: ReusableImage(
                    fullScreen: true,
                    imageUrl: image,
                    reusableImageType: ReusableImageType.Network,
                    width: tablet.value ? 88.w : 82.w,
                    height: tablet.value ? 67.h : 56.h,
                    boxFit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ),
            Container(
              width: 32.w,
              height: 32.h,
              alignment: Alignment.topRight,
              child: hideClose
                  ? SizedBox.shrink()
                  : GestureDetector(
                      onTap: () {
                        onRemove();
                      },
                      child: Image.asset(
                        "assets/icon/cancel.png",
                        width: 36.w,
                        height: 36.h,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
