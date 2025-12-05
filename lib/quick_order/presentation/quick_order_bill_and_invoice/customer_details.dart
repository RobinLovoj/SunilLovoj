part of 'bill_invoice_globle.dart';

class CustomerDetails extends HookWidget with ValidationMixin {
  final List<String>? stateDropdownItems;
  const CustomerDetails({this.stateDropdownItems});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    List<String> getstateDropdownItems(List<StateList> stateList) {
      return stateList
          .map((state) => '${state.code} - ${state.stateName}')
          .toList();
    }

    List<String> stateDropdownItems = getstateDropdownItems(stateList);

    useEffect(() {
      OrderCustomer? _oC =
          QuickOrderFormState().order.value.orderCustomer ?? null;
      if (_oC != null) {
        form.value.mobileController.text = _oC.mobileNumber!;
        form.value.customernameController.text = _oC.name!;

        form.value.emailController.text = _oC.email!;
        form.value.sameAsShipping = true;
        form.value.shippingAddressController.text = _oC.address!;
        form.value.billingAddressController.text = _oC.address!;
        form.value.deliveryDateController.text = DateFormat('yyyy-MM-d')
            .format(DateTime.now().add(Duration(days: 07)));
        form.value.aternateDateController.text = DateFormat('yyyy-MM-d')
            .format(DateTime.now().add(Duration(days: 05)));
      }
      form.value.invoiceNoController.text =
          QuickOrderFormState().order.value.orderNumber ?? '';
      form.value.invoiceDateController.text =
          DateFormat('yyyy-MM-d').format(DateTime.now());
      return () {};
    }, []);

    return ValueListenableBuilder(
      valueListenable: form,
      builder: (context, value, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            LTRTextField(
              isLabelExcluded: true,
              excludedLabelText: 'Customer Name',
              readOnly: form.value.customerNameNotEdit,
              controller: form.value.customernameController,
              excludedLabelStyle: TextStyle(
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff000000),
              ),
              boderRadius: 15.w,
              keyboardType: TextInputType.name,
              hintText: 'Jone Doe',
              onChanged: (text) {},
              onFieldSubmitted: (p0) {
                form.value.customerNameNotEdit =
                    !form.value.customerNameNotEdit;
                form.notifyListeners();
              },
              focusedBorderColor: AppColor.pinkButton,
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
              suffixIcon: GestureDetector(
                onTap: () {
                  form.value.customerNameNotEdit =
                      !form.value.customerNameNotEdit;
                  form.notifyListeners();
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(
                    height: 58.h,
                    child: Icon(
                      !form.value.customerNameNotEdit
                          ? Icons.check
                          : Icons.border_color_outlined,
                      color: AppColor.pinkButton,
                      size: 24.w,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            ReusableTextField(
                readOnly: form.value.phoneNumberNotEdit,
                isLabelExcluded: true,
                controller: form.value.mobileController,
                validationType: TextFormFieldInputValidationType.MobileNumber,
                validator: validateMobile,
                excludedLabelText: 'Phone Number',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.phone,
                hintText: '70248999999',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  form.value.phoneNumberNotEdit =
                      !form.value.phoneNumberNotEdit;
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
                suffixIcon: GestureDetector(
                  onTap: () {
                    form.value.phoneNumberNotEdit =
                        !form.value.phoneNumberNotEdit;
                    form.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 58.h,
                        child: Icon(
                          !form.value.phoneNumberNotEdit
                              ? Icons.check
                              : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                )),
            SizedBox(
              height: 15.h,
            ),
            ReusableTextField(
                readOnly: form.value.emailNotEdit,
                isLabelExcluded: true,
                controller: form.value.emailController,
                validator: (p0) => isEmailValid(email: p0),
                excludedLabelText: 'Email',
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'demo@gmail.com',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  form.value.emailNotEdit = !form.value.emailNotEdit;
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
                suffixIcon: GestureDetector(
                  onTap: () {
                    form.value.emailNotEdit = !form.value.emailNotEdit;
                    form.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 58.h,
                        child: Icon(
                          !form.value.emailNotEdit
                              ? Icons.check
                              : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                )),
            SizedBox(
              height: 15.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 4,
                  child: ReusableText(
                    text: 'GST Treatment',
                    fontSize: tablet.value ? 16.sp : 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                  ),
                ),
                SizedBox(
                  width: 20.w,
                ),
                Expanded(
                  child: ReusableCheckBox(
                    checkBoxScale: 1.3,
                    checkTileHeight: 37.h,
                    itemPadding: EdgeInsets.zero,
                    value: form.value.tax ? 'Tax' : '',
                    onSelected: (value) {
                      form.value.gstTreatment =
                          'Registered Business-Regular,Business that is registered under GST';
                      form.value.tax = !form.value.tax;
                      form.notifyListeners();
                    },
                    optionList: [
                      'Tax',
                    ],
                    titleFontColor: Color(0xff0E0E0E),
                    titleFontFamily: AppFont.poppins,
                    titleFontSize: 16.sp,
                    titleFontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
            PopOverDropDown(
              hintText: 'Select Gst Treatment',
              hintTextStyle: TextStyle(
                  color: Color(0xffe8e8e8),
                  fontSize: 16.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w500),
              selectedTextColor: Colors.white,
              suffixIcon: Icon(
                Icons.arrow_forward_ios,
                color: AppColor.pinkButton,
                size: 18.sp,
              ),
              height: 58.h,
              items: [
                'Registered Business-Regular,Business that is registered under GST',
                'Registered Business-Composition,Business that is registered under CompositionScheme in GST',
                'Unregistered Business,Business that has not registered under GST',
                // 'Overseas,Persons with whom you do import or export ofsupplies outside india',
              ]
                  .map(
                    (e) => PopOverMenuItem(
                      value: e,
                      title: e.split(',')[0],
                      subTitle: e.split(',')[1],
                    ),
                  )
                  .toList(),
              onChange: (value) {
                if (value ==
                    'Unregistered Business,Business that has not registered under GST') {
                  form.value.tax = false;
                  form.notifyListeners();
                }
                form.value.gstTreatment = value;
                form.notifyListeners();
              },
              selectedColor: AppColor.pinkText,
              selectedTextStyle: TextStyle(
                color: Color(0xff000000),
                fontSize: 16.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w500,
              ),
              value: form.value.gstTreatment,
            ),
            SizedBox(
              height: 15.h,
            ),
            if (form.value.tax)
              ReusableTextField(
                readOnly: form.value.gstINNotEdit,
                isLabelExcluded: true,
                excludedLabelText: 'GSTIN/IN',
                controller: form.value.gstInController,
                excludedLabelStyle: TextStyle(
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                boderRadius: 15.w,
                keyboard: TextInputType.emailAddress,
                hintText: 'GSTIN',
                onChanged: (text) {},
                onFieldSubmitted: (p0) {
                  form.value.gstINNotEdit = !form.value.gstINNotEdit;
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
                suffixIcon: GestureDetector(
                  onTap: () {
                    form.value.gstINNotEdit = !form.value.gstINNotEdit;
                    form.notifyListeners();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Container(
                        height: 58.h,
                        child: Icon(
                          !form.value.gstINNotEdit
                              ? Icons.check
                              : Icons.border_color_outlined,
                          color: AppColor.pinkButton,
                          size: 24.w,
                        )),
                  ),
                ),
              ),
            SizedBox(
              height: form.value.tax ? 15.h : 0,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: 'Shipping Address',
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 16.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                GestureDetector(
                  onTap: () {
                    editShipingAddressDialog(context).then((value) {
                      if (value != null &&
                          value.replaceAll(",", "").isNotEmpty) {
                        form.value.shippingAddressController.text = value;
                      }
                    });
                    form.value.shippingAddressNotEdit =
                        !form.value.shippingAddressNotEdit;
                    form.notifyListeners();
                  },
                  child: Icon(
                    !form.value.shippingAddressNotEdit
                        ? Icons.check
                        : Icons.border_color_outlined,
                    color: AppColor.pinkButton,
                    size: 24.w,
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            ReusableTextField(
              readOnly: false,
              maxLine: 4,
              boderRadius: 15.w,
              controller: form.value.shippingAddressController,
              keyboard: TextInputType.emailAddress,
              onChanged: (text) {},
              hintText: "Enter Shipping Address",
              onFieldSubmitted: (p0) {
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
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: 'Billing Address',
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 18.sp : 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                GestureDetector(
                  onTap: () {
                    if (form.value.sameAsShipping != true) {
                      editShipingAddressDialog(context).then((value) {
                        if (value != null &&
                            value.replaceAll(",", "").isNotEmpty) {
                          form.value.billingAddressController.text = value;
                        }
                      });
                      form.value.billingAddressNotEdit =
                          !form.value.billingAddressNotEdit;
                      form.notifyListeners();
                    }
                  },
                  child: Icon(
                    Icons.border_color_outlined,
                    color: AppColor.pinkButton,
                    size: 24.w,
                  ),
                )
              ],
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: ReusableText(
                text: 'Same as Shipping Address',
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
                color: Color(0xff0E0E0E),
              ),
              minLeadingWidth: 24.w,
              horizontalTitleGap: 10.w,
              leading: Container(
                width: 24.w,
                height: 24.w,
                child: Transform.scale(
                  scale: 1.3,
                  child: Checkbox(
                    activeColor: AppColor.pinkButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.w),
                    ),
                    side: BorderSide(
                      width: 1.w,
                      color: AppColor.pinkButton,
                    ),
                    value: form.value.sameAsShipping,
                    onChanged: (bool? value) {
                      form.value.sameAsShipping = !form.value.sameAsShipping;
                      form.notifyListeners();
                    },
                  ),
                ),
              ),
            ),
            ReusableTextField(
              readOnly: form.value.sameAsShipping
                  ? form.value.shippingAddressNotEdit
                  : form.value.billingAddressNotEdit,
              maxLine: 4,
              boderRadius: 15.w,
              controller: form.value.sameAsShipping
                  ? form.value.shippingAddressController
                  : form.value.billingAddressController,
              keyboard: TextInputType.emailAddress,
              hintText: 'Enter Billing Address',
              onChanged: (text) {},
              onFieldSubmitted: (p0) {
                form.value.billingAddressNotEdit =
                    !form.value.billingAddressNotEdit;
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
            ),
            SizedBox(
              height: 15.h,
            ),
            ReusableText(
              text: 'Place of Supply',
              fontSize: tablet.value ? 16.sp : 14.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 10.h,
            ),
            PopOverDropDown(
              items: stateDropdownItems
                  .map(
                    (e) => PopOverMenuItem(
                      value: e,
                      title: e,
                    ),
                  )
                  .toList(),
              itemHeight: 55.h,
              itemMenuWidth: tablet.value ? 430.w : 300.w,
              itemMenuHeight: 450.h,
              horizontalMargin: 0,
              selectedColor: AppColor.pinkButton,
              selectedTextColor: Colors.white,
              value: form.value.selectedValue,
              hintText: "Select Place",
              hintTextStyle: TextStyle(
                  color: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 16.sp : 14.sp),
              suffixIcon: Icon(
                Icons.arrow_forward_ios,
                size: 18.sp,
                color: AppColor.pinkButton,
              ),
              onChange: (value) {
                form.value.selectedValue = value;
                form.notifyListeners();
              },
            ),
            SizedBox(
              height: 10.h,
            ),
            form.value.product.isNotEmpty
                ? ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: ReusableText(
                      text: 'Urgent Order',
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0E0E0E),
                    ),
                    minLeadingWidth: 24.w,
                    horizontalTitleGap: 10.w,
                    leading: Container(
                      width: 24.w,
                      height: 24.w,
                      child: Transform.scale(
                        scale: tablet.value ? 1.7 : 1.3,
                        child: Checkbox(
                          activeColor: AppColor.pinkButton,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.w),
                          ),
                          side: BorderSide(
                            width: 1.w,
                            color: AppColor.pinkButton,
                          ),
                          value: form.value.urgentOrder,
                          onChanged: (bool? value) {
                            form.value.urgentOrder = value!;
                            form.notifyListeners();
                          },
                        ),
                      ),
                    ),
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 15.h,
            ),
          ],
        );
      },
    );
  }

  Future<String?> editShipingAddressDialog(BuildContext context) async {
    String? result = await showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      useRootNavigator: true,
      useSafeArea: true,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          elevation: 0,
          insetPadding: EdgeInsets.symmetric(
            horizontal: 32.w,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32.w),
          ),
          child: HookBuilder(builder: (context) {
            var _country = useState<String>('');
            var _state = useState<String>('');
            var _city = useState<String>('');
            var _defaultAddress = useState<String>('');

            var flatHouseNoController = useTextEditingController();
            var areaStreetVillageController = useTextEditingController();
            var landmarkController = useTextEditingController();
            var townCityController = useTextEditingController();
            var pincodeController = useTextEditingController();

            return Container(
              margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
              height: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: "Edit Shipping Address",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textStyle: TextStyle(
                            fontSize: 20.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        ReusableCloseIcon(
                          onTap: () {
                            form.value.shippingAddressNotEdit = true;
                            form.value.billingAddressNotEdit = true;
                            form.notifyListeners();
                            Navigator.pop(context);
                          },
                          iconColor: AppColor.pinkButton,
                          size: 18.sp,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    ReusableTextField(
                      controller: flatHouseNoController,
                      isLabelExcluded: true,
                      excludedLabelText: 'Flat, House no, Building',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      boderRadius: 15.w,
                      keyboard: TextInputType.streetAddress,
                      hintText: '145',
                      onChanged: (text) {},
                      onFieldSubmitted: (p0) {},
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
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child:
                            Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: areaStreetVillageController,
                      isLabelExcluded: true,
                      excludedLabelText: 'Area, Street, Sector, Village',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      boderRadius: 15.w,
                      keyboard: TextInputType.streetAddress,
                      hintText: 'Village Mau',
                      onChanged: (text) {},
                      onFieldSubmitted: (p0) {},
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
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child:
                            Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: landmarkController,
                      isLabelExcluded: true,
                      excludedLabelText: 'Landmark',
                      excludedLabelStyle: TextStyle(
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000),
                      ),
                      boderRadius: 15.w,
                      keyboard: TextInputType.streetAddress,
                      hintText: 'Bhadoroli Road',
                      onChanged: (text) {},
                      onFieldSubmitted: (p0) {},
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
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child:
                            Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    CscWidget(
                      axis: Axis.vertical,
                      city: _city.value,
                      country: _country.value,
                      pincode: pincodeController.text,
                      state: _state.value,
                      onPincodeChange: (value) {
                        pincodeController.text = value;
                        pincodeController.notifyListeners();
                      },
                      onCountryChange: (value) {
                        if (value != null) {
                          _country.value = value;
                          _state.value = ''; // Reset state when country changes
                          _city.value = ''; // Reset city when country changes
                          _country.notifyListeners();
                        }
                      },
                      onStateChange: (value) {
                        if (_country.value.isNotEmpty && value != null) {
                          _state.value = value;
                          _state.notifyListeners();
                        }
                      },
                      onCityChange: (value) {
                        if (value != null) {
                          _city.value = value;
                          _city.notifyListeners();
                        }
                      },
                    ),
                    ReusableCheckBox(
                      value: _defaultAddress.value,
                      onSelected: (value) {
                        _defaultAddress.value = value;
                        _defaultAddress.notifyListeners();
                      },
                      optionList: [
                        'Make this my Default Address',
                      ],
                      titleFontColor: Color.fromARGB(50, 0, 0, 0),
                      titleFontFamily: AppFont.poppins,
                      titleFontSize: 12.sp,
                      titleFontWeight: FontWeight.w400,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ReusableButton(
                          isBoxDecoration: false,
                          width: 190.w,
                          hight: 56.h,
                          onPressed: () {
                            // Build address parts list
                            List<String> addressParts = [];
                            if (flatHouseNoController.text.isNotEmpty)
                              addressParts.add(flatHouseNoController.text);
                            if (areaStreetVillageController.text.isNotEmpty)
                              addressParts
                                  .add(areaStreetVillageController.text);
                            if (landmarkController.text.isNotEmpty)
                              addressParts.add(landmarkController.text);
                            if (townCityController.text.isNotEmpty)
                              addressParts.add(townCityController.text);
                            if (pincodeController.text.isNotEmpty)
                              addressParts.add(pincodeController.text);
                            if (_country.value.isNotEmpty)
                              addressParts.add(_country.value);
                            if (_state.value.isNotEmpty)
                              addressParts.add(_state.value);

                            // Join only non-empty parts with comma and space
                            Navigator.pop(context, addressParts.join(", "));
                          },
                          text: 'Save',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.whiteText,
                          borderSideColor: AppColor.pinkButtonShadowColor,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );

    return result;
  }
}
