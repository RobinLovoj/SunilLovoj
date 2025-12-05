part of 'bill_invoice_globle.dart';

class TotalCost extends HookWidget with ValidationMixin {
  const TotalCost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _trialDate = useState<bool>(false);
    final tablet = useListenable(isTablet);
    var _subtotalAmount = useCallback(() {
      double tempPrice = 0;
      if (form.value.product.isNotEmpty) {
        form.value.product.forEach((e) {
          if (e.priceBreakup == true && e.priceBreakupFields != null) {
            tempPrice += e.priceBreakupFields!.fold(0, (sum, f) => sum + (f.price ?? 0));
          } else {
            tempPrice += (e.price ?? 0);
          }
        });
      }
      if (form.value.alterProduct.isNotEmpty) {
        form.value.alterProduct.forEach((e) {
          tempPrice = tempPrice + (e.price ?? 0);
        });
      }
      if (form.value.readymade.readyMade.isNotEmpty) {
        form.value.readymade.readyMade.forEach((e) {
          tempPrice = tempPrice +
              (double.parse(e.productPrice ?? "0") *
                  (e.productSize != null && e.productSize!.entries.isNotEmpty
                      ? e.productSize!.entries.firstOrNull?.value ?? 1
                      : 1));
        });
      }
      if (form.value.readymade.accessories.isNotEmpty) {
        form.value.readymade.accessories.forEach((e) {
          tempPrice = tempPrice +
              (double.parse(e.accessoriesPrice ?? "0") *
                  int.parse(e.quantity ?? '1'));
        });
      }
      return tempPrice.toStringAsFixed(2);
    }, []);

    var _totalAmount = useCallback(() {
      double tempPrice = double.parse(_subtotalAmount());
      // if (form.value.isCoupon && tempPrice > 0) {
      //   tempPrice = tempPrice - 100;
      // }
      if (!form.value.isRadio && tempPrice > 0) {
        tempPrice = tempPrice +
            double.parse(form.value.deliveryCostController.text
                .toString()
                .replaceAll("₹", ""));
      }
      return tempPrice.toStringAsFixed(2);
    }, [form.value.deliveryCostController.text]);

    var _pendingAmout = useCallback(() {
      double tempPrice = double.parse(_totalAmount());
      if (form.value.paymentCostController.text
          .replaceAll("₹", "")
          .isNotEmpty) {
        tempPrice = tempPrice -
            double.parse(form.value.paymentCostController.text
                .toString()
                .replaceAll("₹", ""));
      }
      return tempPrice.toStringAsFixed(2);
    }, [form.value.paymentCostController.text]);

    return ValueListenableBuilder(
        valueListenable: form,
        builder: (context, value, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReusableCheckBox(
                itemPadding: EdgeInsets.zero,
                isRadio: true,
                value: form.value.isRadio == true
                    ? 'Pickup from Store'
                    : 'Delivery at Address',
                onSelected: (value) {
                  form.value.isRadio = !form.value.isRadio;
                  form.notifyListeners();
                },
                optionList: [
                  'Pickup from Store',
                  'Delivery at Address',
                ],
                titleFontColor: Color(0xff252836),
                titleFontFamily: AppFont.poppins,
                titleFontSize: tablet.value ? 17.sp : 16.sp,
                titleFontWeight: FontWeight.w500,
              ),
              form.value.isRadio == false
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 5,
                          child: ReusableText(
                            text: 'Delivery Cost',
                            fontSize: tablet.value ? 17.sp : 16.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff0E0E0E),
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        Expanded(
                          flex: 7,
                          child: ReusableTextField(
                            boderRadius: 15.w,
                            controller: form.value.deliveryCostController,
                            keyboard: TextInputType.number,
                            textAlign: TextAlign.right,
                            validationType:
                                TextFormFieldInputValidationType.Number,
                            validator: (p0) => validateMobile(p0),
                            onChanged: (text) {
                              form.value.deliveryCostController.text =
                                  "${text.isNotEmpty ? text : ''}";
                            },
                            onFieldSubmitted: (p0) {
                              form.value.deliveryCostController.text =
                                  "${p0.isEmpty ? 0 : p0}";
                              // form.value.deliveryCostNotEdit = !form.value.deliveryCostNotEdit;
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
                              ),
                            ),
                            prefixIcon: SizedBox(
                              width: 20.w,
                              child: Center(
                                child: ReusableText(
                                  text: "₹",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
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
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff272728),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '₹${_subtotalAmount()}',
                    fontSize: tablet.value ? 18.sp : 16.sp,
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
                          fontSize: tablet.value ? 18.sp : 16.sp,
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
              SizedBox(
                height: form.value.isRadio == false ? 20.h : 0,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: 'Total Amount',
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff272728),
                    fontFamily: AppFont.poppins,
                  ),
                  ReusableText(
                    text: '₹${_totalAmount()}',
                    fontSize: tablet.value ? 18.sp : 16.sp,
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
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0E0E0E),
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: ReusableTextField(
                      boderRadius: 15.w,
                      controller: form.value.paymentCostController,
                      keyboard: TextInputType.numberWithOptions(decimal: true),
                      textAlign: TextAlign.right,
                      validationType: TextFormFieldInputValidationType.Number,
                      validator: (p0) => validateMobile(p0),
                      onChanged: (text) {
                        if (text.trim().isNotEmpty &&
                            double.parse(text.trim()) <=
                                double.parse(_totalAmount())) {
                          form.value.paymentCostController.text =
                              "${text.isNotEmpty ? text : ''}";
                        }
                        form.notifyListeners();
                      },
                      onFieldSubmitted: (text) {
                        if (text.trim().isNotEmpty &&
                            double.parse(text.trim()) <=
                                double.parse(_totalAmount())) {
                          form.value.paymentCostController.text =
                              "${text.isEmpty ? 0 : text}";
                        }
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
                        ),
                      ),
                      prefixIcon: SizedBox(
                        width: 20.w,
                        child: Center(
                          child: ReusableText(
                            text: "₹",
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Center(
                child: InkWell(
                  onTap: () {
                    GoRouter.maybeOf(context)
                        ?.push(AppRouteName.paymentSetupPage);
                  },
                  child: ReusableButton(
                    width: tablet.value ? 210.w : 180.w,
                    borderRadius: 12.r,
                    onPressed: () {
                      GoRouter.maybeOf(context)
                          ?.push(AppRouteName.paymentMethodPage);
                    },
                    text: 'Payment Methods',
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                height: 58.w,
                width: tablet.value ? 398.w : 342.w,
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                decoration: BoxDecoration(
                  border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: 'Pending Amount',
                        fontSize: tablet.value ? 20.sp : 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff000000),
                        fontFamily: AppFont.poppins,
                        textAlign: TextAlign.center,
                      ),
                      Container(
                        width: tablet.value ? 140.w : 100.w,
                        alignment: Alignment.centerRight,
                        child: ReusableText(
                          text:
                              '₹${(form.value.product.isNotEmpty || form.value.alterProduct.isNotEmpty) ? ((double.tryParse(_pendingAmout()) ?? 0) > 0.00 ? _pendingAmout() : "0.00") : "0.00"}',
                          fontSize: tablet.value ? 20.sp : 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff000000),
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              ReusableText(
                text: 'Delivery Date',
                fontSize: tablet.value ? 18.sp : 16.sp,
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
                      fontSize: tablet.value ? 18.sp : 16.sp,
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
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.r)),
                      side: BorderSide(
                          width: 0.5.w, color: Colors.black.withAlpha(95)),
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
        });
  }
}
