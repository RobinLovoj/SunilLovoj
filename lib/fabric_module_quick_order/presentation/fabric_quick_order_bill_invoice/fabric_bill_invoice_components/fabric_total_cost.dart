// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class FabricTotalCost extends HookWidget {
  const FabricTotalCost({super.key});

  @override
  Widget build(BuildContext context) {
    var _isRadio = useState<String>('');
    var _deliveryCostNotEdit = useState<bool>(true);
    var _couponNotEdit = useState<bool>(true);
    var _paymentAdvanceNotEdit = useState<bool>(true);
    // ValueNotifier<BillInvoiceForm> _formValue = ValueNotifier<BillInvoiceForm>(BillInvoiceForm(
    //   aternateDateController: TextEditingController(),
    //   deliveryDateController: TextEditingController(),
    // ));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableCheckBox(
          isRadio: true,
          value: _isRadio.value,
          onSelected: (value) {
            _isRadio.value = value;
          },
          optionList: [
            'Pickup from Store',
            'Delivery Address',
          ],
          titleFontColor: Color(0xff252836),
          titleFontFamily: AppFont.poppins,
          titleFontSize: 16.sp,
          titleFontWeight: FontWeight.w500,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 5,
              child: ReusableText(
                text: 'Delivery Cost',
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff0E0E0E),
                fontFamily: AppFont.poppins,
              ),
            ),
            Expanded(
              flex: 7,
              child: ReusableTextField(
                readOnly: _deliveryCostNotEdit.value,
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: '₹150',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  _deliveryCostNotEdit.value = !_deliveryCostNotEdit.value;
                  _deliveryCostNotEdit.notifyListeners();
                },
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _deliveryCostNotEdit.value = !_deliveryCostNotEdit.value;
                    _deliveryCostNotEdit.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 48.h,
                        child: Icon(
                          !_deliveryCostNotEdit.value ? Icons.check : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 5,
              child: ReusableText(
                text: 'Coupon',
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff0E0E0E),
                fontFamily: AppFont.poppins,
              ),
            ),
            Expanded(
              flex: 7,
              child: ReusableTextField(
                readOnly: _couponNotEdit.value,
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'FIRST ORDER',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  _couponNotEdit.value = !_couponNotEdit.value;
                  _couponNotEdit.notifyListeners();
                },
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _couponNotEdit.value = !_couponNotEdit.value;
                    _couponNotEdit.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 48.h,
                        child: Icon(
                          !_couponNotEdit.value ? Icons.check : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Sub Total',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '₹4450',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Delivery Charges',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '₹150',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Coupon',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '-₹100',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff01AE12),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'CGST',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '₹450',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'SGST',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '₹450',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Total Amount',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
            ReusableText(
              text: '₹5850',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff272728),
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 7,
              child: ReusableText(
                text: 'Payment Advance',
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff0E0E0E),
                fontFamily: AppFont.poppins,
              ),
            ),
            Expanded(
              flex: 6,
              child: ReusableTextField(
                readOnly: _paymentAdvanceNotEdit.value,
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: '₹150',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  _paymentAdvanceNotEdit.value = !_paymentAdvanceNotEdit.value;
                  _paymentAdvanceNotEdit.notifyListeners();
                },
                inputType: TextInputType.name,
                focusedBorderColor: AppColor.pinkButton,
                color: Color(0xffe8e6ea),
                enableBorderColor: Color(0xffe8e6ea),
                hintColor: Color(0xff8C8C8C),
                borderWidth: 1.w,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.w),
                    borderSide: BorderSide(
                      width: 1.w,
                      color: Color(0xffe8e6ea),
                    )),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _paymentAdvanceNotEdit.value = !_paymentAdvanceNotEdit.value;
                    _paymentAdvanceNotEdit.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 48.h,
                        child: Icon(
                          !_paymentAdvanceNotEdit.value ? Icons.check : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Container(
          height: 58.h,
          width: 342.w,
          decoration: BoxDecoration(
            border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.all(18),
            child: Align(
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: 'Pending Amount',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                    textAlign: TextAlign.center,
                  ),
                  ReusableText(
                    text: '₹3000.00',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        ReusableDatePicker(
          hintText: 'Delivery Date: DD/MM/YYYY',
          onDateChange: (date) {},
          onDateChangeComplete: () {},
        ),
        SizedBox(
          height: 20.h,
        ),
        ReusableDatePicker(
          hintText: 'Alteration Date: DD/MM/YYYY',
          onDateChange: (date) {},
          onDateChangeComplete: () {},
        ),
      ],
    );
  }
}
