// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';

class StylistClearStockRollCard extends HookWidget {
  StylistClearStockRollCard({
    required this.onTap,
    required this.isSelected,
    required this.combinations,
    this.fabImage,
    required this.requiredUnit,
  });
  final VoidCallback onTap;
  final bool isSelected;
  final StylistCombinedRollList combinations;
  final String? fabImage;
  final String requiredUnit;

  @override
  Widget build(BuildContext context) {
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
                    Transform.translate(
                      offset: Offset(0, 0),
                      child: Container(
                        width: 80.w,
                        height: 28.h,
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
                                    text: 'Combo',
                                    fontSize: 15.sp,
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
                        width: 30.w,
                        height: 30.w,
                        child: Checkbox(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                          activeColor: AppColor.pinkButton,
                          checkColor: Colors.white,
                          value: isSelected,
                          onChanged: (value) {
                            onTap();
                          },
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
                  padding: EdgeInsets.zero,
                  itemCount: (combinations.selectedRolls?.length ?? 0) > 3 ? 3 : combinations.selectedRolls?.length,
                  itemBuilder: (context, childIndex) {
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 10.h,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 300.w,
                                height: 19.h,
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
                                width: 300.w,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ReusableText(
                                      text:
                                          "${combinations.selectedRolls?[childIndex].roll?.rollLength} ${combinations.selectedRolls?[childIndex].roll?.unit ?? 'mtr'} ",
                                      fontSize: 16.sp,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    ReusableText(
                                      text:
                                          "Deduct: ${combinations.selectedRolls?[childIndex].roll?.deductLength} ${combinations.selectedRolls?[childIndex].roll?.unit ?? 'mtr'}",
                                      fontSize: 14.sp,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                              childIndex == (combinations.selectedRolls?.length ?? 0)
                                  ? SizedBox(
                                      height: 10.h,
                                    )
                                  : SizedBox.shrink(),
                              childIndex + 1 == (combinations.selectedRolls?.length ?? 0)
                                  ? Align(
                                      alignment: Alignment.centerRight,
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 6.w),
                                        child: ReusableRichText(
                                          richData: [
                                            RichTextModel(
                                              text: 'Total:  ',
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                              textColor: AppColor.pinkButton,
                                            ),
                                            RichTextModel(
                                              text: requiredUnit +
                                                  " ${combinations.selectedRolls?[childIndex].roll?.unit ?? 'mtr'}",
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w600,
                                              textColor: AppColor.black,
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : SizedBox.shrink(),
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
