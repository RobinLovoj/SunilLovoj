// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class RollStockCard extends HookWidget {
  final VoidCallback onTap;
  final String? length;
  final String? price;
  final bool isSelected;
  final String? image;

  RollStockCard({
    super.key,
    required this.onTap,
    required this.length,
    required this.price,
    required this.isSelected,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    return InkWell(
      onTap: onTap,
      child: Container(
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: tablet.value ? 28.h : 10.h),
          child: Column(
            children: [
              SizedBox(
                height: 5.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onTap,
                    child: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.only(right: 4.w),
                      width: tablet.value ? 55.w : 30.w,
                      height: tablet.value ? 55.w : 30.w,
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
                  Container(
                    width: tablet.value ? 489.w : 269.5.w,
                    height: tablet.value ? 22.h : 19.h,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0XFFEDEDED), width: 1),
                      color: Color(0XFFEDEDED),
                      borderRadius: BorderRadius.all(
                        Radius.circular(68),
                      ),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          image ?? AppConstData.defaultImageUrl,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(left: 34.h),
                child: SizedBox(
                  width: tablet.value ? 469.w : 267.5.w,
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "${length}",
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                      ReusableText(
                        text: "\u{20B9} ${price}",
                        fontSize: tablet.value ? 17.sp : 15.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
