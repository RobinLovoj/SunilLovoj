import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class StylistProductTotalCost extends HookWidget with ValidationMixin {
  const StylistProductTotalCost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _trialDate = useState<bool>(false);

    var _subtotalAmount = useCallback(() {
      double tempPrice = 0;
      
      // Calculate total from customized products
      if (form.value.product.isNotEmpty) {
        form.value.product.forEach((e) {
          if (e.priceBreakup == true && e.priceBreakupFields != null) {
            tempPrice += e.priceBreakupFields!.fold(0, (sum, f) => sum + (f.price ?? 0));
          } else {
            tempPrice += (e.price ?? 0);
          }
        });
      }
      
      // Calculate total from alteration products
      if (form.value.alterProduct.isNotEmpty) {
        form.value.alterProduct.forEach((e) {
          if (e.priceBreakup == true && e.priceBreakupFields != null) {
            tempPrice += e.priceBreakupFields!.fold(0, (sum, f) => sum + (f.price ?? 0));
          } else {
            tempPrice += (e.price ?? 0);
          }
        });
      }

      print("🔍 DEBUG: Subtotal calculation - Products: ${form.value.product.length}, Alterations: ${form.value.alterProduct.length}, Total: $tempPrice");
      return tempPrice.toStringAsFixed(2);
    }, []);

    var _totalAmount = useCallback(() {
      double tempPrice = double.parse(_subtotalAmount());
      form.value.totoalAmount = tempPrice.toString();
      return tempPrice.toStringAsFixed(2);
    }, [_subtotalAmount()]);

    useEffect(() {
      Future.microtask(() {
        form.value.paymentCostController.text = "₹0";
      });
      return null;
    }, []);

    return ValueListenableBuilder(
      valueListenable: form,
      builder: (context, value, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            form.value.isRadio == false
                ? Row(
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
                          readOnly: form.value.deliveryCostNotEdit,
                          boderRadius: 15.w,
                          controller: form.value.deliveryCostController,
                          keyboard: TextInputType.number,
                          textAlign: TextAlign.right,
                          validationType: TextFormFieldInputValidationType.Number,
                          validator: (p0) => validateMobile(p0),
                          onChanged: (text) {
                            form.value.deliveryCostController.text = "₹${text.isNotEmpty ? text : ''}";
                          },
                          onFieldSubmitted: (p0) {
                            form.value.deliveryCostController.text = "₹${p0.isEmpty ? 0 : p0}";
                            form.value.deliveryCostNotEdit = !form.value.deliveryCostNotEdit;
                            form.notifyListeners();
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
                              form.value.deliveryCostNotEdit = !form.value.deliveryCostNotEdit;
                              form.notifyListeners();
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Container(
                                  height: 48.h,
                                  child: Icon(
                                    !form.value.deliveryCostNotEdit ? Icons.check : Icons.border_color_outlined,
                                    color: AppColor.pinkButton,
                                    size: 24.w,
                                  )),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink(),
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
                  text: '₹${_subtotalAmount()}',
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
            form.value.isRadio == false
                ? Row(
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
                        text: '${form.value.deliveryCostController.text}',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff272728),
                        fontFamily: AppFont.poppins,
                      ),
                    ],
                  )
                : SizedBox.shrink(),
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
                  text: '₹${_totalAmount()}',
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
                    text: 'Payment Recieved',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff0E0E0E),
                    fontFamily: AppFont.poppins,
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: ReusableTextField(
                    readOnly: form.value.paymentAdvanceNotEdit,
                    boderRadius: 15.w,
                    controller: form.value.paymentCostController,
                    keyboard: TextInputType.numberWithOptions(decimal: true),
                    textAlign: TextAlign.right,
                    validationType: TextFormFieldInputValidationType.Number,
                    validator: (p0) => validateMobile(p0),
                    onChanged: (text) {
                      if (text.trim().isNotEmpty && double.parse(text.trim()) <= double.parse(_totalAmount())) {
                        form.value.paymentCostController.text = "₹${text.isNotEmpty ? text : ''}";
                      }
                    },
                    onFieldSubmitted: (text) {
                      if (text.trim().isNotEmpty && double.parse(text.trim()) <= double.parse(_totalAmount())) {
                        form.value.paymentCostController.text = "₹${text.isEmpty ? 0 : text}";
                      }
                      form.value.paymentAdvanceNotEdit = !form.value.paymentAdvanceNotEdit;
                      form.notifyListeners();
                    },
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
                    suffixIcon: form.value.product.isNotEmpty || form.value.alterProduct.isNotEmpty
                        ? GestureDetector(
                            onTap: () {
                              form.value.paymentAdvanceNotEdit = !form.value.paymentAdvanceNotEdit;
                              form.notifyListeners();
                            },
                            child: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Container(
                                  height: 48.h,
                                  child: Icon(
                                    (!form.value.paymentAdvanceNotEdit) ? Icons.check : Icons.border_color_outlined,
                                    color: AppColor.pinkButton,
                                    size: 24.w,
                                  )),
                            ),
                          )
                        : null,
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
                  flex: 7,
                  child: ReusableText(
                    text: 'Payment Method',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff0E0E0E),
                    fontFamily: AppFont.poppins,
                  ),
                ),
                PopOverDropDown(
                  width: 120.w,
                  itemMenuWidth: 120.w,
                  itemHeight: 40.h,
                  value: form.value.paymentMethod,
                  items: [
                    PopOverMenuItem(
                      value: 'Cash',
                      title: 'Cash',
                    ),
                    PopOverMenuItem(
                      value: 'UPI',
                      title: 'UPI',
                    ),
                  ],
                  onChange: (method) {
                    form.value.paymentMethod = method;
                    form.notifyListeners();
                  },
                ),
              ],
            ),
            SizedBox(
              height: form.value.paymentMethod == 'UPI' ? 20.h : 0,
            ),
            form.value.paymentMethod == 'UPI'
                ? ReusableTextField(
                    boderRadius: 15.w,
                    isLabelExcluded: true,
                    excludedLabelText: 'Transaction ID',
                    excludedLabelStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0E0E0E),
                      fontFamily: AppFont.poppins,
                    ),
                    controller: form.value.transactionIdController,
                    isRequired: true,
                    inputType: TextInputType.name,
                    focusedBorderColor: AppColor.pinkButton,
                    color: Color(0xffe8e6ea),
                    enableBorderColor: Color(0xffe8e6ea),
                    hintColor: Color(0xff8C8C8C),
                    hintText: 'Enter Payment Transaction Id',
                    borderWidth: 1.w,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.w),
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffe8e6ea),
                      ),
                    ),
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 20.h,
            ),
            ReusableText(
              text: 'Delivery Date',
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff0E0E0E),
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 8.h,
            ),
            ReusableDatePicker(
              hintText: 'Delivery Date: DD/MM/YYYY',
              dateFormat: 'dd-MM-yyyy',
              firstDate: DateTime.now(),
              initialDate: DateTime.now().add(Duration(days: 07)),
              controller: form.value.deliveryDateController,
              onDateChange: (date) {
                form.value.deliveryDateController.text = date;
                form.notifyListeners();
              },
              onDateChangeComplete: () {},
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                Expanded(
                  flex: 10,
                  child: ReusableText(
                    text: 'Trial Date',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff0E0E0E),
                    fontFamily: AppFont.poppins,
                  ),
                ),
                Expanded(
                  child: Checkbox(
                    value: _trialDate.value,
                    onChanged: (bool? value) {
                      _trialDate.value = value ?? false;
                    },
                    activeColor: AppColor.pinkButton,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
                    side: BorderSide(width: 0.5.w, color: Colors.black.withAlpha(95)),
                  ),
                ),
              ],
            ),
            _trialDate.value
                ? ReusableDatePicker(
                    hintText: 'Trial Date: DD/MM/YYYY',
                    dateFormat: 'dd-MM-yyyy',
                    firstDate: DateTime.now(),
                    initialDate: DateTime.now().add(Duration(days: 05)),
                    controller: form.value.aternateDateController,
                    onDateChange: (date) {
                      form.value.aternateDateController.text = date;

                      form.notifyListeners();
                    },
                    onDateChangeComplete: () {},
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 10.h,
            ),
          ],
        );
      },
    );
  }
}
