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

class ProductListItemCardWidget extends HookWidget {
  final VoidCallback? onMeasurementTap;
  final VoidCallback? onInstructionTap;
  final OrderProduct item;
  final bool showButton;
  final bool enable3d;

  ProductListItemCardWidget({
    super.key,
    this.onMeasurementTap,
    this.onInstructionTap,
    required this.item,
    this.showButton = true,
    this.enable3d = true,
  });

  @override
  Widget build(BuildContext context) {
    var _isStyle = useState<bool>(false);
    final animationController = useAnimationController(
        duration: Duration(milliseconds: 300), initialValue: 0);
    final tablet = useListenable(isTablet);

    return Container(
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
                      imageUrl: item.isSelf
                          ? item.fabricImage
                          : item.customerOwnFabricImage,
                      reusableImageType: ReusableImageType.Network,
                      gaplessPlayback: true,
                      borderRadius: BorderRadius.circular(16.r),
                      boxFit: BoxFit.fitHeight,
                      width: tablet.value ? 200.w : 100.w,
                      height: tablet.value ? 180.w : 110.w,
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
                        SizedBox(
                          width: double.maxFinite,
                          child: Row(
                            spacing: 10.w,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: Color(0xffffab07),
                                    borderRadius: BorderRadius.circular(10.r)),
                                padding: EdgeInsets.symmetric(
                                  horizontal: tablet.value ? 64.w : 12.w,
                                  vertical: 8.h,
                                ),
                                child: ReusableText(
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                  text: item.category,
                                  fontSize: item.category!.length > 8
                                      ? (tablet.value ? 18.6.sp : 14.6.sp)
                                      : (tablet.value ? 20.sp : 16.sp),
                                  color: Colors.white,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ReusableText(
                          text: 'Fabric Name: ${item.fabricName ?? '??'}',
                          fontSize: tablet.value ? 18.sp : 14.sp,
                          maxLines: 2,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        ReusableText(
                          text:
                              'Fabric Material: ${item.fabricMaterial ?? '??'}',
                          fontSize: tablet.value ? 18.sp : 14.sp,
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
                              text: "Fabric Quantity:",
                              maxLines: 1,
                              fontSize: tablet.value ? 18.sp : 14.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            ReusableText(
                              text:
                                  " ${item.fabricQuantiy ?? 'NA'}/${item.quanityType ?? '??'}",
                              maxLines: 1,
                              fontSize: tablet.value ? 18.sp : 14.sp,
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
                        hight: tablet.value ? 46.h : 40.h,
                        width: tablet.value ? 255.w : 155.w,
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        borderSideColor: AppColor.pinkButton,
                        buttonBackgroundColor: Colors.white,
                        textColor: AppColor.pinkButton,
                        text: '+ Measurement',
                      ),
                      ((item.orderProductMeasuremnet != null &&
                              ((item.orderProductMeasuremnet!.custom != null &&
                                      item.orderProductMeasuremnet!.custom!
                                          .isNotEmpty) ||
                                  (item.orderProductMeasuremnet!.voiceNote !=
                                          null &&
                                      item.orderProductMeasuremnet!.voiceNote!
                                          .isNotEmpty) ||
                                  (item.orderProductMeasuremnet!.readymade !=
                                          null &&
                                      item.orderProductMeasuremnet!.readymade!
                                          .isNotEmpty))))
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
                        onPressed: onInstructionTap,
                        hight: tablet.value ? 46.h : 40.h,
                        width: tablet.value ? 255.w : 155.w,
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        borderSideColor: AppColor.pinkButton,
                        buttonBackgroundColor: Colors.white,
                        textColor: AppColor.pinkButton,
                        text: '+ Instruction',
                      ),
                      ((item.ordereProductSpeacialInstruction != null &&
                              (item.ordereProductSpeacialInstruction!
                                      .isNotEmpty &&
                                  item.ordereProductSpeacialInstruction!.every(
                                      (e) =>
                                          (e.pictures != null &&
                                              e.pictures!.isNotEmpty) ||
                                          (e.voiceNotes != null &&
                                              e.voiceNotes!.isNotEmpty) ||
                                          (e.notes != null &&
                                              e.notes!.isNotEmpty) ||
                                          (e.drawings != null &&
                                              e.drawings!.isNotEmpty)))))
                          ? Positioned(
                              top: 0,
                              right: 0,
                              child: ReusableSvg(imageName: SvgImages.done),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
                ],
              ),
            if (showButton)
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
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
                    fontSize: tablet.value ? 22.sp : 18.sp,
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
                        size: tablet.value ? 28.sp : 24.sp,
                      ),
                    ),
                  ),
                  children: item.orderProductStyles != null &&
                          item.orderProductStyles!.isNotEmpty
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
    );
  }
}
