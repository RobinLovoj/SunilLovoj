// ignore_for_file: public_member_api_docs, sort_constructors_first, unnecessary_null_comparison, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/sales_module/mock_data/sales_mock_data.dart';
import 'package:lovoj/sales_module/widget/sales_my_order_product_card.dart';

class SalesMyOrderPage extends HookWidget {
  final String? selectedDate;
  final Function(String) onDateSelected;
  final int curStep;
  final int totalSteps;
  final Color stepCompleteColor;
  SalesMyOrderPage({
    this.selectedDate,
    required this.onDateSelected,
    required this.curStep,
    required this.totalSteps,
    required this.stepCompleteColor,
  });

  @override
  Widget build(BuildContext context) {
    var _filterType = useState<String>('All Order');
    var selectedFromDateString = useState<String>(selectedDate ?? "");
    var selectedToDateString = useState<String>(selectedDate ?? "");

    Future<void> _selectDate(BuildContext context, String type) async {
      DateTime? firstDatePickerDate = DateTime(2000);
      DateTime initialDatePickerDate = DateTime.now();

      if (type == "to" && selectedFromDateString != null) {
        firstDatePickerDate = DateFormat('dd-MM-yyyy').parse(selectedFromDateString.value);

        if (initialDatePickerDate.isBefore(firstDatePickerDate)) {
          initialDatePickerDate = firstDatePickerDate;
        }
      } else if (selectedDate != null) {
        initialDatePickerDate = DateFormat("yyyy-MM-dd hh:mm:ss").parse(selectedDate!);
      }

      final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: initialDatePickerDate,
        firstDate: firstDatePickerDate,
        lastDate: DateTime(2101),
      );

      if (pickedDate != null) {
        String pickedDateString = DateFormat('dd-MM-yyyy').format(pickedDate);

        if (type == "from") {
          selectedFromDateString.value = pickedDateString;
          selectedFromDateString.notifyListeners();
          onDateSelected(selectedFromDateString.value);
        } else {
          selectedToDateString.value = pickedDateString;
          selectedToDateString.notifyListeners();
          onDateSelected(selectedToDateString.value);
        }
        ;
      }
    }

    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
          width: double.maxFinite,
          child: Column(
            children: [
              SizedBox(
                height: 20.h,
              ),
              ReusableSearchBox(
                searchHint: 'Search Customer',
                onSearchTap: (query) {},
                onSearchQuery: (value) {},
                onFilterTap: () {},
                isFilter: true,
              ),
              SizedBox(
                height: 16.h,
              ),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ReusableText(
                          text: "From",
                          fontFamily: AppFont.poppins,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 10.w,
                          ),
                          width: 50.w,
                          height: 50.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xffE8E8F7),
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(12),
                            ),
                          ),
                          child: InkWell(
                            onTap: () => _selectDate(context, 'from'),
                            child: SvgPicture.asset(
                              SvgImages.calenderIcon,
                              fit: BoxFit.none,
                            ),
                          ),
                        ),
                        ReusableText(
                          text: "To",
                          fontFamily: AppFont.poppins,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 10.w,
                          ),
                          height: 50.h,
                          width: 50.w,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xffE8E8F7),
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(12),
                            ),
                          ),
                          child: InkWell(
                            onTap: () => _selectDate(context, 'to'),
                            child: SvgPicture.asset(
                              SvgImages.calenderIcon,
                              fit: BoxFit.none,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: PopOverDropDown(
                            itemHeight: 55.h,
                            itemMenuWidth: 150.w,
                            items: <String>[
                              'All Order',
                              'Incomplete',
                              'Inprogress',
                              'Return request',
                              'Returned',
                            ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                            selectedColor: AppColor.pinkButton,
                            selectedTextColor: Colors.white,
                            borderRadius: 16.w,
                            value: _filterType.value,
                            onChange: (value) {
                              _filterType.value = value;
                              _filterType.notifyListeners();
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Row(
                      children: [
                        ReusableText(
                          text: selectedFromDateString.value,
                          fontSize: 12.sp,
                          color: Colors.black,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        ReusableText(
                          text: selectedToDateString.value,
                          fontSize: 12.sp,
                          color: Colors.black,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                // color: Colors.red,
                width: double.maxFinite,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: (7 * 9.2).w,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 15.w,
                            child: ReusableSvg(
                              imageName: SvgImages.deliverycar,
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          ReusableText(
                            text: "Urgent",
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: (6 * 9.2).w,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 15.w,
                            child: ReusableSvg(
                              imageName: SvgImages.Home,
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          ReusableText(
                            text: "Store",
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: (8 * 9.2).w,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 15.w,
                            child: ReusableSvg(
                              imageName: SvgImages.qcLang,
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                          ReusableText(
                            text: "Website",
                            fontFamily: AppFont.poppins,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 25.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                        text: "Total Result Found",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                    ReusableText(
                        text: "44",
                        fontFamily: AppFont.poppins,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black),
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Container(
                // padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: 10.h);
                  },
                  itemCount: salesmyOrderData.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return HookBuilder(
                      builder: (context) {
                        var isExpanded = useState<bool>(false);
                        var _isLess = useState<bool>(false);
                        return GestureDetector(
                          onTap: () {
                            isExpanded.value = !isExpanded.value;
                            isExpanded.notifyListeners();
                            _isLess.value = !_isLess.value;
                            _isLess.notifyListeners();
                          },
                          child: Stack(alignment: Alignment.topLeft, children: [
                            Container(
                              width: double.maxFinite,
                              margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                // color: Colors.red,
                                color: Color(0xffF6F6F9),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                              top: 10.h,
                                            ),
                                            child: ReusableText(
                                                text: "Order Id: ${salesmyOrderData[index].orderId}",
                                                fontFamily: AppFont.poppins,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87),
                                          ),
                                          SizedBox(
                                            height: 1.h,
                                          ),
                                          ReusableText(
                                            text: salesmyOrderData[index].userName,
                                            fontFamily: AppFont.poppins,
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 115.w,
                                        alignment: Alignment.centerRight,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            if (salesmyOrderData[index].orderStatus == 'Not Delivered') ...[
                                              Padding(
                                                padding: EdgeInsets.only(right: 20.0.w),
                                                child: SvgPicture.asset(
                                                  SvgImages.deliverycar,
                                                  fit: BoxFit.none,
                                                ),
                                              ),
                                            ],
                                            Container(
                                              height: 24.h,
                                              width: 77.w,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                color: salesmyOrderData[index].orderStatus == 'Delivered'
                                                    ? Color(0xff009F10)
                                                    : salesmyOrderData[index].orderStatus == 'Return Requested'
                                                        ? Color(0xFFFFAB07)
                                                        : salesmyOrderData[index].orderStatus == 'In-Progress'
                                                            ? Color(0xff000000)
                                                            : salesmyOrderData[index].orderStatus == 'Incomplete'
                                                                ? AppColor.pinkButton
                                                                : salesmyOrderData[index].orderStatus == 'Returned'
                                                                    ? Color(0xFFC80404)
                                                                    : Colors.transparent,
                                              ),
                                              child: Center(
                                                child: ReusableText(
                                                  text: salesmyOrderData[index].orderStatus,
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  isExpanded.value
                                      ? Container(
                                          width: double.maxFinite,
                                          child: SalesMyOrdercard(
                                            index: index,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Center(
                                    child: ReusableText(
                                      text: _isLess.value ? 'View Less' : 'View more',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 10.sp,
                                      color: Color(0xff000000),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xffF6F6F9),
                                ),
                                child: salesmyOrderData[index].orderStatus == 'Delivered'
                                    ? SvgPicture.asset(
                                        SvgImages.qcLang,
                                        fit: BoxFit.none,
                                      )
                                    : salesmyOrderData[index].orderStatus == "Return Requested"
                                        ? SvgPicture.asset(
                                            SvgImages.disputedIcon,
                                            fit: BoxFit.none,
                                          )
                                        : salesmyOrderData[index].orderStatus == "Return Requested"
                                            ? SvgPicture.asset(
                                                SvgImages.deliverycar,
                                                fit: BoxFit.none,
                                              )
                                            : salesmyOrderData[index].orderStatus == "In-Progress"
                                                ? SvgPicture.asset(
                                                    SvgImages.qcLang,
                                                    fit: BoxFit.none,
                                                  )
                                                : salesmyOrderData[index].orderStatus == "Incomplete"
                                                    ? SvgPicture.asset(
                                                        SvgImages.disputedIcon,
                                                        fit: BoxFit.none,
                                                      )
                                                    : salesmyOrderData[index].orderStatus == "Returned"
                                                        ? SvgPicture.asset(
                                                            SvgImages.disputedIcon,
                                                            fit: BoxFit.none,
                                                          )
                                                        : SizedBox(),
                              ),
                            ),
                            Positioned(
                                bottom: 0,
                                left: (MediaQuery.sizeOf(context).width - 80.w) / 2,
                                child: AnimatedBuilder(
                                  animation: isExpanded,
                                  builder: (context, child) => Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xffF6F6F9),
                                    ),
                                    child: Center(
                                      child: Transform.rotate(
                                        angle: !isExpanded.value ? 0 : math.pi,
                                        child: Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                          color: Color(0xff636363),
                                          size: 24.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ))
                          ]),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
