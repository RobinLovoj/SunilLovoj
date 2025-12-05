import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/ready_made/mock_data/ready_made_mock_data.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReadyMadeDetailsTable extends HookWidget {
  const ReadyMadeDetailsTable({super.key, required this.tableData});
  final List<ShowReadyMadeDetails> tableData;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(
        horizontal: tablet.value ? 24.w : 80.w,
        vertical: tablet.value ? 10.h : 20.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 15.h,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: Color(0xff333333),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
                bottomLeft: Radius.zero,
                bottomRight: Radius.zero,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: 70.w,
                  child: ReusableText(
                    text: "Size",
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                SizedBox(
                  width: 100.w,
                  child: ReusableText(
                    text: "Quantity",
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 18.sp : 16.sp,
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
                border: Border.all(width: 1.w, color: Color(0xfff1f1f1)),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10.w),
                  bottomRight: Radius.circular(10.w),
                )),
            child: ListView.builder(
              itemCount: tableData.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: index % 2 == 0 ? Color(0xffF1F1F1) : Colors.white,
                    border: Border.all(color: Color(0xffCCCCCC).withValues(alpha: 0.5)),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: 70.w,
                        child: ReusableText(
                          text: tableData[index].size,
                          textAlign: TextAlign.center,
                          textStyle: TextStyle(
                            fontFamily: AppFont.manrope,
                            color: Color(0xff4D4D4D),
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 100.w,
                        child: ReusableText(
                          text: tableData[index].quantity,
                          textAlign: TextAlign.center,
                          textStyle: TextStyle(
                            fontFamily: AppFont.manrope,
                            color: Color(0xff4D4D4D),
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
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
    );
  }
}
