// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/shop_product/model/product_role_model.dart';

class ClearStockRollCard extends HookWidget {
  ClearStockRollCard({
    required this.onTap,
    required this.isSelected,
    required this.combinations,
    this.fabImage,
    required this.finalLength,
    required this.showDiscount,
    required this.discount,
    required this.fabValue,
    required this.permeterPrice,
    required this.discountedPrice,
  });
  final VoidCallback onTap;
  final bool isSelected;
  final CombinedRollList combinations;
  final String? fabImage;
  final num finalLength;
  final bool showDiscount;
  final String discount;
  final String fabValue;
  final String permeterPrice;
  final String discountedPrice;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Color(0xFF009F10).withValues(alpha: 0.8),
                        offset: Offset(0, 0),
                        blurRadius: 18.0,
                        spreadRadius: 0.5,
                      ), //BoxShadow
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(0.0, 0.0),
                        blurRadius: 0.0,
                        spreadRadius: 0.0,
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: AppColor.pinkButton.withValues(alpha: 0.2),
                        offset: Offset(0, 0),
                        blurRadius: 10.0,
                        spreadRadius: 0.5,
                      ), //BoxShadow
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(0.0, 0.0),
                        blurRadius: 0.0,
                        spreadRadius: 0.0,
                      ),
                    ],
              borderRadius: BorderRadius.all(
                Radius.circular(15.r),
              ),
              border: Border.all(
                color: Color(0xffE8E6EA),
              ),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    (!showDiscount)
                        ? SizedBox.shrink()
                        : Transform.translate(
                            offset: Offset(0, 0),
                            child: Container(
                              width: tablet.value ? 100.w : 80.w,
                              height: tablet.value ? 30.h : 28.h,
                              decoration: BoxDecoration(
                                color: AppColor.pinkButton,
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(4.r),
                                  topLeft: Radius.circular(15.r),
                                  topRight: Radius.circular(4.r),
                                  bottomLeft: Radius.zero,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 6.w),
                                    child: ReusableRichText(
                                      richData: [
                                        RichTextModel(
                                          text: '${discount}%',
                                          fontSize: tablet.value ? 17.sp : 15.sp,
                                          fontWeight: FontWeight.w600,
                                          textColor: AppColor.white,
                                        ),
                                        RichTextModel(
                                          text: ' ',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          textColor: Colors.white,
                                        ),
                                        RichTextModel(
                                          text: 'OFF',
                                          fontSize: tablet.value ? 13.sp : 11.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w600,
                                          textColor: AppColor.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Transform.translate(
                                    offset: Offset(1.w, 0),
                                    child: RotatedBox(
                                      quarterTurns: 3,
                                      child: CustomPaint(
                                        painter: TrianglePainter(
                                          strokeColor: Colors.white,
                                          strokeWidth: 10.w,
                                          paintingStyle: PaintingStyle.fill,
                                        ),
                                        child: SizedBox(
                                          width: 40.w,
                                          height: 14.w,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                    GestureDetector(
                      onTap: onTap,
                      child: Container(
                        color: Colors.transparent,
                        padding: EdgeInsets.only(right: 4.w),
                        width: tablet.value ? 40.w : 30.w,
                        height: tablet.value ? 40.h : 30.w,
                        child: Transform.scale(
                          scale: tablet.value ? 1.5 : 1.0,
                          child: Checkbox(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                            materialTapTargetSize: MaterialTapTargetSize.padded,
                            activeColor: AppColor.pinkButton,
                            checkColor: Colors.white,
                            value: isSelected,
                            onChanged: (value) {
                              onTap();
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: (combinations.selectedRolls?.length ?? 0) > 3 ? 3 : combinations.selectedRolls?.length,
                  itemBuilder: (context, childIndex) {
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: tablet.value ? 28.h : 10.h,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: tablet.value ? 489.w : 300.w,
                                height: tablet.value ? 22.h : 19.h,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0XFFEDEDED), width: 1),
                                  color: Color(0XFFEDEDED),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(68),
                                  ),
                                  image: DecorationImage(
                                    image: CachedNetworkImageProvider(
                                      fabImage ?? AppConstData.defaultImageUrl,
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: tablet.value ? 479.w : 300.w,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text: "${combinations.selectedRolls?[childIndex].roll?.rollLength} ${fabValue}",
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        ReusableRichText(
                                          richData: [
                                            RichTextModel(
                                              decoration: TextDecoration.lineThrough,
                                              text:
                                                  "\u{20B9} ${(double.parse(permeterPrice) * double.parse((combinations.selectedRolls?[childIndex].roll?.rollLength ?? '0'))).toStringAsFixed(2)}",
                                              textColor: Color.fromARGB(124, 46, 45, 45),
                                              fontSize: tablet.value ? 16.sp : 14.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            RichTextModel(
                                              text: "  \u{20B9} ",
                                              fontSize: tablet.value ? 16.sp : 15.sp,
                                              textColor: Colors.black,
                                            ),
                                            RichTextModel(
                                                text:
                                                    "${(double.parse(discountedPrice) * double.parse((combinations.selectedRolls?[childIndex].roll?.rollLength ?? '0'))).toStringAsFixed(2)}",
                                                fontSize: tablet.value ? 17.sp : 15.sp,
                                                fontWeight: FontWeight.w700,
                                                textColor: Colors.black)
                                          ],
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color strokeColor;
  final PaintingStyle paintingStyle;
  final double strokeWidth;

  TrianglePainter({this.strokeColor = Colors.black, this.strokeWidth = 3, this.paintingStyle = PaintingStyle.stroke});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = paintingStyle;

    canvas.drawPath(getTrianglePath(size.width, size.height), paint);
  }

  Path getTrianglePath(double x, double y) {
    return Path()
      ..moveTo(0, y)
      ..lineTo(x / 2, 0)
      ..lineTo(x, y)
      ..lineTo(0, y);
  }

  @override
  bool shouldRepaint(TrianglePainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.paintingStyle != paintingStyle ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
