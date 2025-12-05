import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/product/style_without_fabric_widget.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class StylistProductListItemCardWidget extends HookWidget {
  final VoidCallback? onMeasurementTap;
  final VoidCallback? onContrastTap;
  final VoidCallback? onCardTap;
  final OrderProduct item;
  final bool showButton;

  StylistProductListItemCardWidget({
    super.key,
    this.onMeasurementTap,
    this.onContrastTap,
    this.onCardTap,
    required this.item,
    this.showButton = true,
  });

  @override
  Widget build(BuildContext context) {
    var _isStyle = useState<bool>(false);
    final animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    final tablet = useListenable(isTablet);
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23.w),
            border: Border.all(
              color: Color(0xffCBCBCB),
            ),
            color: Colors.white),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 11.w),
          child: Column(
            children: [
              SizedBox(
                height: 10.h,
              ),
              Container(
                width: double.maxFinite,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ReusableImage(
                        imageUrl: item.isSelf ? item.fabricImage : item.customerOwnFabricImage,
                        reusableImageType: ReusableImageType.Network,
                        gaplessPlayback: true,
                        borderRadius: BorderRadius.circular(16.r),
                        boxFit: BoxFit.fitHeight,
                        width: tablet.value ? 120.w : 100.w,
                        height: tablet.value ? 139.w : 110.w,
                      ),
                    ),
                    SizedBox(
                      width: 12.w,
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: tablet.value ? 150.w : 130.w,
                            decoration:
                                BoxDecoration(color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.r)),
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.w,
                            ),
                            child: ReusableText(
                              maxLines: 1,
                              textAlign: TextAlign.center,
                              text: item.category,
                              fontSize: item.category!.length > 8 ? 14.6.sp : 16.sp,
                              color: Colors.white,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableText(
                             text: 'Fabric: ${item.fabricName ?? item.customerfabricName ?? '??'}',
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          ReusableText(
                             text: 'Material: ${item.fabricMaterial ?? item.customerfabricMaterial ?? '??'}',
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Quantity:",
                                maxLines: 1,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              ReusableText(
                                text: " ${(item.fabricQuantiy?.isNotEmpty == true ? item.fabricQuantiy : item.customerfabricQuantiy ?? 'NA')}/${item.quanityType ?? '??'}",
                                maxLines: 1,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // if (showButton)
              SizedBox(
                height: 19.h,
              ),
              showButton
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            ReusableButton(
                              borderRadius: 10.r,
                              onPressed: onMeasurementTap,
                              hight: tablet.value ? 50.h : 40.h,
                              width: tablet.value ? 220.w : 155.w,
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              borderSideColor: AppColor.pinkButton,
                              buttonBackgroundColor: Colors.white,
                              textColor: AppColor.pinkButton,
                              text: '+ Measurement',
                            ),
                            ((item.orderProductMeasuremnet != null &&
                                    ((item.orderProductMeasuremnet!.custom != null &&
                                            item.orderProductMeasuremnet!.custom!.isNotEmpty) ||
                                        (item.orderProductMeasuremnet!.voiceNote != null &&
                                            item.orderProductMeasuremnet!.voiceNote!.isNotEmpty) ||
                                        (item.orderProductMeasuremnet!.readymade != null &&
                                            item.orderProductMeasuremnet!.readymade!.isNotEmpty))))
                                ? Positioned(
                                    top: 0,
                                    right: 0,
                                    child: ReusableSvg(imageName: SvgImages.done),
                                  )
                                : SizedBox.shrink()
                          ],
                        ),
                        Stack(
                          children: [
                            ReusableButton(
                              borderRadius: 10.r,
                              onPressed: onContrastTap,
                              hight: tablet.value ? 50.h : 40.h,
                              width: tablet.value ? 220.w : 155.w,
                              fontSize: tablet.value ? 16.sp : 14.sp,
                              borderSideColor: AppColor.pinkButton,
                              buttonBackgroundColor: Colors.white,
                              textColor: AppColor.pinkButton,
                              text: '+ Spl. Instruction',
                            ),
                            ((item.ordereProductSpeacialInstruction != null &&
                                    (item.ordereProductSpeacialInstruction!.isNotEmpty &&
                                        item.ordereProductSpeacialInstruction!.every((e) =>
                                            (e.pictures != null && e.pictures!.isNotEmpty) ||
                                            (e.voiceNotes != null && e.voiceNotes!.isNotEmpty) ||
                                            (e.notes != null && e.notes!.isNotEmpty) ||
                                            (e.drawings != null && e.drawings!.isNotEmpty)))))
                                ? Positioned(
                                    top: 0,
                                    right: 0,
                                    child: ReusableSvg(imageName: SvgImages.done),
                                  )
                                : SizedBox.shrink()
                          ],
                        ),
                      ],
                    )
                  : ReusableButton(
                      borderRadius: 10.r,
                      onPressed: onCardTap,
                      hight: tablet.value ? 50.h : 40.h,
                      width: double.maxFinite,
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      borderSideColor: AppColor.pinkButton,
                      buttonBackgroundColor: Colors.white,
                      textColor: AppColor.pinkButton,
                      text: 'View Contrast',
                    ),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  onExpansionChanged: (value) {
                    _isStyle.value = !_isStyle.value;
                    if (_isStyle.value) {
                      animationController.forward();
                    } else {
                      animationController.reverse();
                    }
                  },
                  title: ReusableText(
                    text: "Style Preview",
                    fontSize: tablet.value ? 20.sp : 18.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252836),
                  ),
                  trailing: AnimatedBuilder(
                    animation: animationController,
                    builder: (context, child) => Transform.rotate(
                      angle: animationController.value * 1.6,
                      child: Icon(
                        Icons.keyboard_arrow_right_outlined,
                        color: AppColor.pinkText,
                        size: tablet.value ? 24.sp : 20.sp,
                      ),
                    ),
                  ),
                  children: item.orderProductStyles != null && item.orderProductStyles!.isNotEmpty
                      ? item.orderProductStyles!.map((e) {
                          return Container(
                            margin: EdgeInsets.symmetric(vertical: 10.h),
                            child: ProductStyleWidget(
                              title: e.styleCategory ?? '',
                              type: e.styleName ?? '',
                              image: e.styleImage ?? '',
                              hideClose: false,
                              onRemove: () {
                                int i = item.orderProductStyles!.indexOf(e);
                                item.orderProductStyles!.removeAt(i);
                              },
                            ),
                          );
                        }).toList()
                      : [],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
