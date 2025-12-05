import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

class CustomerMeasurementPage extends HookWidget {
  final MeasurementDatumProduct? item;
  const CustomerMeasurementPage({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: EdgeInsets.all(0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 38.h,
                      width: 96.w,
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.w), color: Color(0xffFFAB07), border: Border.all(width: 1.w, color: Color(0xffFFAB07))),
                      child: Center(
                        child: ReusableText(
                          text: item?.name ?? '',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.whiteText,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ),
                  ],
                ),
                ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(
                    height: 10.h,
                  ),
                  itemCount: item != null && item!.mesurments != null && item!.mesurments!.isNotEmpty ? (item!.mesurments?.length ?? 0) : 0,
                  addAutomaticKeepAlives: false,
                  addRepaintBoundaries: false,
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return HookBuilder(
                      builder: (context) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: item!.mesurments![index].mesurmentName ?? '',
                              color: Color(0xff252836),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Card(
                                  margin: EdgeInsets.only(top: 13),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.w),
                                    side: BorderSide(
                                      color: Color(0xffc1c5d6),
                                      width: 1.w,
                                    ),
                                  ),
                                  child: ReusableImage(
                                    imageUrl: item!.mesurments![index].mesurmentImage ?? item!.mesurments![index].customerOwnMeasurmentImage ?? '',
                                    reusableImageType: ReusableImageType.Network,
                                    height: 79.h,
                                    width: 79.w,
                                    boxFit: BoxFit.cover,
                                    borderRadius: BorderRadius.circular(16.w),
                                  ),
                                ),
                                SizedBox(
                                  width: 4.5.w,
                                ),
                                Container(
                                  height: 42.h,
                                  width: 69.w,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.w), border: Border.all(color: Color.fromARGB(30, 0, 0, 0))),
                                  child: Center(
                                    child: ReusableText(
                                      text: item!.mesurments![index].size ?? '',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.black,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 4.5.w,
                                ),
                                Container(
                                  height: 42.h,
                                  width: 69.w,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.w), border: Border.all(color: Color.fromARGB(30, 0, 0, 0))),
                                  child: Center(
                                    child: ReusableText(
                                      text: item!.mesurments![index].alt1 ?? '',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.black,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 4.5.w,
                                ),
                                Container(
                                  height: 42.h,
                                  width: 69.w,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.w), border: Border.all(color: Color.fromARGB(30, 0, 0, 0))),
                                  child: Center(
                                    child: ReusableText(
                                      text: item!.mesurments![index].alt2 ?? '',
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.black,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: 10.h),
              ],
            ),
          )
        ],
      ),
    );
  }
}
