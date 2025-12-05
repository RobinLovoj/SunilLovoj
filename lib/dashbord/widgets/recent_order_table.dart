import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/dashbord/mock_data/dashboard_ui_list_modal.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class RecentOrderTable extends HookWidget {
  const RecentOrderTable({super.key, required this.recentOrderDetails});
  final List<RecentOrderDetails> recentOrderDetails;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
        width: double.infinity,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: ClampingScrollPhysics(),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.w),
            child: DataTable(
              dividerThickness: 0,
              headingRowColor: WidgetStatePropertyAll(Colors.black),
              dataRowColor: WidgetStatePropertyAll(AppColor.white),
              columns: [
                DataColumn(
                  label: ReusableText(
                    text: "Order ID",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Email ID",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Date",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Customer",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Total Amount",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Status",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                DataColumn(
                  label: ReusableText(
                    text: "Invoice",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: tablet.value ? 16.sp : 11.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
              ],
              rows: recentOrderDetails
                  .map((order) => DataRow(
                        cells: [
                          DataCell(
                            Container(
                              child: ReusableText(
                                text: order.orderId,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: Color(0xff4D4D4D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              child: ReusableText(
                                text: order.emailId,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: Color(0xff4D4D4D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              child: ReusableText(
                                text: order.date,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: Color(0xff4D4D4D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              child: ReusableText(
                                text: order.customerName,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: Color(0xff4D4D4D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              child: ReusableText(
                                text: "${AppConstData.formatIndianCurrency(double.parse(order.totalAmount))}",
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: Color(0xff4D4D4D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                color: order.color,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: ReusableText(
                                text: order.status,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontFamily: AppFont.manrope,
                                  color: order.status == 'In-Progress' ? AppColor.black : AppColor.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              width: 60.w,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    Icons.download,
                                    color: Colors.grey.withValues(alpha: 0.7),
                                    size: tablet.value ? 20.sp : 18.sp,
                                  ),
                                  Icon(
                                    Icons.visibility,
                                    color: Colors.grey.withValues(alpha: 0.7),
                                    size: tablet.value ? 20.sp : 18.sp,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ))
                  .toList(),
            ),
          ),
        ));
  }
}
