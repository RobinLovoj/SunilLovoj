import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/fabric/mock_data/mock_data.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ShowRollsTable extends HookWidget {
  const ShowRollsTable({super.key, required this.rollDetails});
  final List<ShowFabRollDetails> rollDetails;

  @override
  Widget build(BuildContext context) {
    double getParentHeight() {
      double height = 0;
      height = 70.h + (70.h * rollDetails.length);
      return height;
    }

    final tablet = useListenable(isTablet);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: ClampingScrollPhysics(),
      child: Container(
        width: tablet.value ? 90.w * 6.3 : 90.w * 4,
        height: getParentHeight(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 15.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                color: Color(0xff333333),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  topRight: Radius.circular(10.r),
                  bottomLeft: Radius.zero,
                  bottomRight: Radius.zero,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 80.w,
                    child: ReusableText(
                      text: "Warehouse Location",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: tablet.value ? 80.w : 70.w,
                    child: ReusableText(
                      text: "Roll Length (Mtr/Yard)",
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 70.w,
                    child: ReusableText(
                      text: "Price",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 70.w,
                    child: ReusableText(
                      text: "Discount",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1.w,
                  color: Color(0xfff1f1f1),
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.zero,
                  topRight: Radius.zero,
                  bottomLeft: Radius.circular(10.r),
                  bottomRight: Radius.circular(10.r),
                ),
              ),
              child: ListView.builder(
                itemCount: rollDetails.length,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: index % 2 == 0 ? Color(0xffF1F1F1) : Colors.white,
                      border: Border.all(color: Color(0xffCCCCCC).withValues(alpha: 0.5)),
                      borderRadius: (index + 1) == rollDetails.length
                          ? BorderRadius.only(
                              topLeft: Radius.zero,
                              topRight: Radius.zero,
                              bottomLeft: Radius.circular(10.r),
                              bottomRight: Radius.circular(10.r),
                            )
                          : null,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 80.w,
                          child: ReusableText(
                            text: "${rollDetails[index].stockLocation}",
                            textAlign: TextAlign.center,
                            textStyle: TextStyle(
                              fontFamily: AppFont.manrope,
                              color: Color(0xff4D4D4D),
                              fontWeight: FontWeight.w500,
                              fontSize: tablet.value ? 14.sp : 12.sp,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 70.w,
                          child: ReusableText(
                            text: rollDetails[index].rollLength,
                            textAlign: TextAlign.center,
                            textStyle: TextStyle(
                              fontFamily: AppFont.manrope,
                              color: Color(0xff4D4D4D),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 70.w,
                          child: ReusableText(
                            text: "₹${rollDetails[index].fabPrice}",
                            textAlign: TextAlign.center,
                            textStyle: TextStyle(
                              fontFamily: AppFont.manrope,
                              color: Color(0xff4D4D4D),
                              fontWeight: FontWeight.w500,
                              fontSize: tablet.value ? 14.sp : 12.sp,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 70.w,
                          child: ReusableText(
                            text: "${rollDetails[index].disPrice}%",
                            textAlign: TextAlign.center,
                            textStyle: TextStyle(
                              fontFamily: AppFont.manrope,
                              color: Color(0xff4D4D4D),
                              fontWeight: FontWeight.w500,
                              fontSize: tablet.value ? 14.sp : 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
