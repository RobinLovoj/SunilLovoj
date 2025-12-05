import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AlterationProductCard extends HookWidget {
  final VoidCallback? onMeasurementTap;
  final VoidCallback? onInstructionTap;
  final OrderAlterationProduct item;
  final bool showButton;
  const AlterationProductCard({
    this.onMeasurementTap,
    this.onInstructionTap,
    required this.item,
    this.showButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xffCBCBCB),
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: tablet.value ? 12.h : 8.h,
                ),
                width: 220.w,
                decoration: BoxDecoration(
                  color: Color(0xffFFAB07),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ReusableText(
                  text: item.alterProductName,
                  fontSize: item.alterProductName!.length > 8 ? 14.6.sp : 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFont.poppins,
                  color: Color(0xffFFFFFF),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              item.alterfrontImages != null && item.alterfrontImages!.isNotEmpty
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: 'Front',
                              fontSize: tablet.value ? 18.sp : 16.sp,
                              textAlign: TextAlign.start,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                              maxLines: 1,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableImage(
                              fullScreen: true,
                              imageUrl: item.alterfrontImages![0],
                              boxFit: BoxFit.cover,
                              height: tablet.value ? 157.h : 97.h,
                              width: tablet.value ? 157.w : 97.w,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        if (item.alterfrontImages!.length > 1)
                          Column(
                            children: [
                              SizedBox(
                                height: 27.h,
                              ),
                              ReusableImage(
                                imageUrl: item.alterfrontImages![1],
                                boxFit: BoxFit.cover,
                                height: 46.h,
                                width: 47.w,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              if (item.alterfrontImages!.length > 2)
                                Stack(
                                  children: [
                                    ReusableImage(
                                      fullScreen: true,
                                      imageUrl: item.alterfrontImages![2],
                                      boxFit: BoxFit.cover,
                                      height: 46.h,
                                      width: 47.w,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    if (item.alterfrontImages!.length > 3)
                                      Container(
                                        height: 46.h,
                                        width: 47.w,
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.5),
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        child: Center(
                                          child: ReusableText(
                                            text: '+${item.alterfrontImages!.length - 3}',
                                            color: AppColor.white,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16.sp,
                                          ),
                                        ),
                                      )
                                  ],
                                ),
                            ],
                          ),
                      ],
                    )
                  : SizedBox.shrink(),
              SizedBox(
                width: item.alterfrontImages != null && item.alterfrontImages!.isNotEmpty ? 10.w : 0,
              ),
              item.alterbackImages != null && item.alterbackImages!.isNotEmpty
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: 'Back',
                              fontSize: 16.sp,
                              textAlign: TextAlign.start,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                              maxLines: 1,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            ReusableImage(
                              fullScreen: true,
                              imageUrl: item.alterbackImages![0],
                              boxFit: BoxFit.cover,
                              height: 97.h,
                              width: 97.w,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        if (item.alterbackImages!.length > 1)
                          Column(
                            children: [
                              SizedBox(
                                height: 27.h,
                              ),
                              ReusableImage(
                                imageUrl: item.alterbackImages![1],
                                boxFit: BoxFit.cover,
                                height: 46.h,
                                width: 47.w,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              if (item.alterbackImages!.length > 2)
                                Stack(
                                  children: [
                                    ReusableImage(
                                      imageUrl: item.alterbackImages![2],
                                      boxFit: BoxFit.cover,
                                      height: 46.h,
                                      width: 47.w,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    if (item.alterbackImages!.length > 3)
                                      Container(
                                        height: 46.h,
                                        width: 47.w,
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.5),
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        child: Center(
                                          child: ReusableText(
                                            text: '+${item.alterbackImages!.length - 3}',
                                            color: AppColor.white,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16.sp,
                                          ),
                                        ),
                                      )
                                  ],
                                ),
                            ],
                          ),
                      ],
                    )
                  : SizedBox.shrink(),
            ],
          ),
          if (showButton)
            SizedBox(
              height: 19.h,
            ),
          if (showButton)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stack(
                  children: [
                    ReusableButton(
                      borderRadius: 10.r,
                      onPressed: onMeasurementTap,
                      hight: tablet.value ? 48.h : 40.h,
                      width: tablet.value ? 228.w : 155.w,
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      borderSideColor: AppColor.pinkButton,
                      buttonBackgroundColor: Colors.white,
                      textColor: AppColor.pinkButton,
                      text: '+ Measurement',
                    ),
                    ((item.alterProductMeasuremnet != null &&
                            ((item.alterProductMeasuremnet!.custom != null &&
                                    item.alterProductMeasuremnet!.custom!.isNotEmpty) ||
                                (item.alterProductMeasuremnet!.voiceNote != null &&
                                    item.alterProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                                (item.alterProductMeasuremnet!.readymade != null &&
                                    item.alterProductMeasuremnet!.readymade!.isNotEmpty))))
                        ? Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16.sp,
                              ),
                            ),
                          )
                        : SizedBox.shrink()
                  ],
                ),
                Stack(
                  children: [
                    ReusableButton(
                      borderRadius: 10.r,
                      onPressed: onInstructionTap,
                      hight: tablet.value ? 48.h : 40.h,
                      width: tablet.value ? 228.w : 155.w,
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      borderSideColor: AppColor.pinkButton,
                      buttonBackgroundColor: Colors.white,
                      textColor: AppColor.pinkButton,
                      text: '+ Instruction',
                    ),
                    ((item.alterProductSpeacialInstruction != null &&
                            (item.alterProductSpeacialInstruction!.isNotEmpty &&
                                item.alterProductSpeacialInstruction!.every((e) =>
                                    (e.pictures != null && e.pictures!.isNotEmpty) ||
                                    (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                                    (e.notes != null && e.notes!.isNotEmpty) ||
                                    (e.drawings != null && e.drawings!.isNotEmpty)))))
                        ? Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16.sp,
                              ),
                            ),
                          )
                        : SizedBox.shrink()
                  ],
                ),
              ],
            ),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    );
  }
}
