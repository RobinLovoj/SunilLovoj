import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/fabric_module_quick_order/mock_data/fabric_mock_data.dart';

class FabricCustomerDetails extends HookWidget {
  final List<String>? stateDropdownItems;
  const FabricCustomerDetails({this.stateDropdownItems});

  @override
  Widget build(BuildContext context) {
    var _tax = useState<String>('');
    var _shippingAddress = useState<String>('');
    List<String> getstateDropdownItems(List<FabricStateList> fabricStateList) {
      return fabricStateList.map((state) => '${state.code} - ${state.stateName}').toList();
    }

    List<String> stateDropdownItems = getstateDropdownItems(fabricStateList);
    var selectedValue = useState<String>('');

    var _customerNameNotEdit = useState<bool>(true);
    var _phoneNumberNotEdit = useState<bool>(true);
    var _emailNotEdit = useState<bool>(true);
    var _gstINNotEdit = useState<bool>(true);
    // var _invoiceNumberNotEdit = useState<bool>(true);
    var _shippingAddressNotEdit = useState<bool>(true);

    var _gst = useState<String?>(null);

    // ValueNotifier<FabricBillInvoiceForm> _formValue = ValueNotifier<FabricBillInvoiceForm>(FabricBillInvoiceForm(
    //   mobileController: TextEditingController(),
    //   emailController: TextEditingController(),
    //   invoiceDateController: TextEditingController(),
    //   gstInController: TextEditingController(),
    //   customernameController: TextEditingController(),
    // ));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10.h,
        ),
        ReusableTextField(
          isLabelExcluded: true,
          excludedLabelText: 'Customer Name',
          readOnly: _customerNameNotEdit.value,
          excludedLabelStyle: TextStyle(
            fontFamily: AppFont.poppins,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff000000),
          ),
          boderRadius: 15.w,
          keyboard: TextInputType.emailAddress,
          hintText: 'Jone Doe',
          onChanged: (text) {},
          onFieldSubmitted: (p0) {
            _customerNameNotEdit.value = !_customerNameNotEdit.value;
            _customerNameNotEdit.notifyListeners();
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
              _customerNameNotEdit.value = !_customerNameNotEdit.value;
              _customerNameNotEdit.notifyListeners();
            },
            child: Padding(
              padding: EdgeInsets.only(right: 10),
              child: Container(
                  height: 58.h,
                  child: Icon(
                    !_customerNameNotEdit.value ? Icons.check : Icons.border_color_outlined,
                    color: AppColor.pinkButton,
                    size: 24.w,
                  )),
            ),
          ),
        ),
        SizedBox(
          height: 15.h,
        ),
        ReusableTextField(
            readOnly: _phoneNumberNotEdit.value,
            isLabelExcluded: true,
            excludedLabelText: 'Phone Number',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            boderRadius: 15.w,
            keyboard: TextInputType.emailAddress,
            hintText: '70248999999',
            onChanged: (text) {},
            onFieldSubmitted: (p0) {
              _phoneNumberNotEdit.value = !_phoneNumberNotEdit.value;
              _phoneNumberNotEdit.notifyListeners();
            },
            inputType: TextInputType.number,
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
                _phoneNumberNotEdit.value = !_phoneNumberNotEdit.value;
                _phoneNumberNotEdit.notifyListeners();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Container(
                    height: 58.h,
                    child: Icon(
                      !_phoneNumberNotEdit.value ? Icons.check : Icons.border_color_outlined,
                      color: AppColor.pinkButton,
                      size: 24.w,
                    )),
              ),
            )),
        SizedBox(
          height: 15.h,
        ),
        ReusableTextField(
            readOnly: _emailNotEdit.value,
            isLabelExcluded: true,
            excludedLabelText: 'Email',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            boderRadius: 15.w,
            keyboard: TextInputType.emailAddress,
            hintText: 'demo@gmail.com',
            onChanged: (text) {},
            onFieldSubmitted: (p0) {
              _emailNotEdit.value = !_emailNotEdit.value;
              _emailNotEdit.notifyListeners();
            },
            inputType: TextInputType.emailAddress,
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
                _emailNotEdit.value = !_emailNotEdit.value;
                _emailNotEdit.notifyListeners();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Container(
                    height: 58.h,
                    child: Icon(
                      !_emailNotEdit.value ? Icons.check : Icons.border_color_outlined,
                      color: AppColor.pinkButton,
                      size: 24.w,
                    )),
              ),
            )),
        SizedBox(
          height: 15.h,
        ),
        Container(
          width: double.maxFinite,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                flex: 8,
                child: ReusableText(
                  text: 'GST Treatment',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                  fontFamily: AppFont.poppins,
                ),
              ),
              Expanded(
                flex: 2,
                child: ReusableCheckBox(
                  value: _tax.value,
                  itemPadding: EdgeInsets.zero,
                  onSelected: (value) {
                    _tax.value = value;
                    _tax.notifyListeners();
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
        ),
        SizedBox(
          height: 10.h,
        ),
        PopOverDropDown(
          hintText: 'Select Gst Treatment',
          selectedTextColor: Colors.white,
          suffixIcon: Icon(
            Icons.arrow_forward_ios,
            color: AppColor.pinkButton,
            size: 18,
          ),
          height: 58.h,
          items: [
            'Registered Business-Regular,Business that is registered under GST',
            'Registered Business-Composition,Business that is registered under CompositionScheme in GST',
            'Unregistered Business,Business that has not registered under GST',
            'Overseas,Persons with whom you do import or export ofsupplies outside india',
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
            _gst.value = value;
            _gst.notifyListeners();
          },
          selectedColor: AppColor.pinkText,
          value: _gst.value ?? '',
        ),
        SizedBox(
          height: 15.h,
        ),
        ReusableTextField(
            readOnly: _gstINNotEdit.value,
            isLabelExcluded: true,
            excludedLabelText: 'GSTIN/IN',
            excludedLabelStyle: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            boderRadius: 15.w,
            keyboard: TextInputType.emailAddress,
            hintText: 'GSTIN',
            onChanged: (text) {},
            onFieldSubmitted: (p0) {
              _gstINNotEdit.value = !_gstINNotEdit.value;
              _gstINNotEdit.notifyListeners();
            },
            inputType: TextInputType.emailAddress,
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
                _gstINNotEdit.value = !_gstINNotEdit.value;
                _gstINNotEdit.notifyListeners();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Container(
                    height: 58.h,
                    child: Icon(
                      !_gstINNotEdit.value ? Icons.check : Icons.border_color_outlined,
                      color: AppColor.pinkButton,
                      size: 24.w,
                    )),
              ),
            )),
        SizedBox(
          height: 15.h,
        ),
        // Container(
        //   width: double.maxFinite,
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     crossAxisAlignment: CrossAxisAlignment.end,
        //     children: [
        //       Expanded(
        //         flex: 1,
        //         child: ReusableTextField(
        //             readOnly: _invoiceNumberNotEdit.value,
        //             isLabelExcluded: true,
        //             excludedLabelText: 'Invoice No',
        //             excludedLabelStyle: TextStyle(
        //               fontFamily: AppFont.poppins,
        //               fontSize: 16.sp,
        //               fontWeight: FontWeight.w500,
        //               color: Color(0xff000000),
        //             ),
        //             boderRadius: 15.w,
        //             keyboard: TextInputType.emailAddress,
        //             hintText: 'D108/001',
        //             onChanged: (text) {},
        //             onFieldSubmitted: (p0) {
        //               _invoiceNumberNotEdit.value = !_invoiceNumberNotEdit.value;
        //               _invoiceNumberNotEdit.notifyListeners();
        //             },
        //             inputType: TextInputType.emailAddress,
        //             focusedBorderColor: AppColor.pinkButton,
        //             color: Color(0xffe8e6ea),
        //             enableBorderColor: Color(0xffe8e6ea),
        //             hintColor: Color(0xff8C8C8C),
        //             borderWidth: 1.w,
        //             border: OutlineInputBorder(
        //                 borderRadius: BorderRadius.circular(15.w),
        //                 borderSide: BorderSide(
        //                   width: 1.w,
        //                   color: Color(0xffe8e6ea),
        //                 )),
        //             suffixIcon: GestureDetector(
        //               onTap: () {
        //                 _invoiceNumberNotEdit.value = !_invoiceNumberNotEdit.value;
        //                 _invoiceNumberNotEdit.notifyListeners();
        //               },
        //               child: Padding(
        //                 padding: EdgeInsets.only(right: 10),
        //                 child: Container(
        //                     height: 58.h,
        //                     child: Icon(
        //                       !_invoiceNumberNotEdit.value ? Icons.check : Icons.border_color_outlined,
        //                       color: AppColor.pinkButton,
        //                       size: 24.w,
        //                     )),
        //               ),
        //             )),
        //       ),
        //       SizedBox(
        //         width: 14.h,
        //       ),
        //       Expanded(
        //         flex: 1,
        //         child: ReusableDatePicker(
        //           hintText: 'Enter Date',
        //           controller: _formValue.value.invoiceDateController,
        //           onDateChange: (date) {
        //             _formValue.value.invoiceDateController?.text = date;
        //             _formValue.value.invoiceDate = date;
        //             _formValue.notifyListeners();
        //           },
        //           onDateChangeComplete: () {},
        //         ),
        //       ),
        //     ],
        //   ),
        // ),

        SizedBox(
          height: 15.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Shipping Address',
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            GestureDetector(
              onTap: () {
                editShipingAddressDialog(context);
                _shippingAddressNotEdit.value = !_shippingAddressNotEdit.value;
                _shippingAddressNotEdit.notifyListeners();
              },
              child: Icon(
                !_shippingAddressNotEdit.value ? Icons.check : Icons.border_color_outlined,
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
          readOnly: _shippingAddressNotEdit.value,
          maxLine: 4,
          boderRadius: 15.w,
          keyboard: TextInputType.emailAddress,
          hintText: 'B-39, Vasant Kunj Enclave \nNew Delhi-110070',
          onChanged: (text) {},
          onFieldSubmitted: (p0) {
            _shippingAddressNotEdit.value = !_shippingAddressNotEdit.value;
            _shippingAddressNotEdit.notifyListeners();
          },
          inputType: TextInputType.emailAddress,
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: 'Billing Address',
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
            Icon(
              Icons.border_color_outlined,
              color: AppColor.pinkButton,
              size: 24.w,
            )
          ],
        ),
        SizedBox(
          height: 15.h,
        ),
        ReusableCheckBox(
          itemPadding: EdgeInsets.zero,
          value: _shippingAddress.value,
          onSelected: (value) {
            _shippingAddress.value = value;
            _shippingAddress.notifyListeners();
          },
          optionList: [
            'Same as Shipping Address',
          ],
          titleFontColor: Color(0xff0E0E0E),
          titleFontFamily: AppFont.poppins,
          titleFontSize: 16.sp,
          titleFontWeight: FontWeight.w400,
        ),
        SizedBox(
          height: 15.h,
        ),
        ReusableTextField(
          readOnly: _shippingAddressNotEdit.value,
          maxLine: 4,
          boderRadius: 15.w,
          keyboard: TextInputType.emailAddress,
          hintText: 'B-39, Vasant Kunj Enclave \nNew Delhi-110070',
          onChanged: (text) {},
          onFieldSubmitted: (p0) {
            _shippingAddressNotEdit.value = !_shippingAddressNotEdit.value;
            _shippingAddressNotEdit.notifyListeners();
          },
          inputType: TextInputType.emailAddress,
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
          fontSize: 16.sp,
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
          itemMenuWidth: 300.w,
          itemMenuHeight: 450.h,
          horizontalMargin: 0,
          selectedColor: AppColor.pinkButton,
          selectedTextColor: Colors.white,
          value: selectedValue.value,
          hintText: "Select Place",
          hintTextStyle: TextStyle(
            color: Color(0xff2C3A4B).withValues(alpha: 0.5),
            fontFamily: AppFont.poppins,
          ),
          suffixIcon: Icon(
            Icons.arrow_forward_ios,
            size: 18.sp,
            color: AppColor.pinkButton,
          ),
          onChange: (value) {
            selectedValue.value = value;
            selectedValue.notifyListeners();
          },
        ),
        SizedBox(
          height: 10.h,
        ),
        ReusableCheckBox(
          itemPadding: EdgeInsets.zero,
          value: _shippingAddress.value,
          onSelected: (value) {
            _shippingAddress.value = value;
            _shippingAddress.notifyListeners();
          },
          optionList: [
            'Urgent Order',
          ],
          titleFontColor: Color(0xff0E0E0E),
          titleFontFamily: AppFont.poppins,
          titleFontSize: 16.sp,
          titleFontWeight: FontWeight.w400,
        ),
        SizedBox(
          height: 15.h,
        ),
      ],
    );
  }

  void editShipingAddressDialog(BuildContext context) {
    ReusableDailog(
        borderRadius: 32.w,
        barrierDismiss: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 32.w,
        ),
        context: context,
        child: Builder(builder: (context) {
          var _country = useState<String>('');
          var _defaultAddress = useState<String>('');
          var _state = useState<String>('');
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
                        size: 18.h,
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Flat, House no, Building',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    keyboard: TextInputType.emailAddress,
                    hintText: '145',
                    onChanged: (text) {},
                    onFieldSubmitted: (p0) {},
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
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Area, Street, Sector, Village',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    keyboard: TextInputType.emailAddress,
                    hintText: 'Village Mau',
                    onChanged: (text) {},
                    onFieldSubmitted: (p0) {},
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
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Landmark',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    keyboard: TextInputType.emailAddress,
                    hintText: 'Bhadoroli Road',
                    onChanged: (text) {},
                    onFieldSubmitted: (p0) {},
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
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Town/City',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    keyboard: TextInputType.emailAddress,
                    hintText: 'Gwalior',
                    onChanged: (text) {},
                    onFieldSubmitted: (p0) {},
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
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    excludedLabelText: 'Pincode',
                    excludedLabelStyle: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    boderRadius: 15.w,
                    keyboard: TextInputType.emailAddress,
                    hintText: '474710',
                    onChanged: (text) {},
                    onFieldSubmitted: (p0) {},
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
                    suffixIcon: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Container(height: 58.h, child: SizedBox.shrink()),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableText(
                    text: 'Country',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  PopOverDropDown(
                    height: 60.h,
                    itemHeight: 54.h,
                    itemMenuWidth: 270.w,
                    hintText: 'Select Country',
                    hintTextStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xff2C3A4B).withValues(alpha: 0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    items: <String>[
                      'India',
                      'China',
                      'Bangladesh',
                    ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                    selectedColor: AppColor.pinkButton,
                    selectedTextColor: Colors.white,
                    borderRadius: 12.w,
                    value: _country.value,
                    onChange: (value) {
                      _country.value = value;
                      _country.notifyListeners();
                    },
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableText(
                    text: 'State',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  PopOverDropDown(
                    height: 60.h,
                    itemHeight: 54.h,
                    itemMenuWidth: 270.w,
                    hintText: 'Select State',
                    hintTextStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xff2C3A4B).withValues(alpha: 0.5),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    items: <String>[
                      'Madhya Pradesh',
                      'Utter Pradesh',
                    ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                    selectedColor: AppColor.pinkButton,
                    selectedTextColor: Colors.white,
                    borderRadius: 12.w,
                    value: _state.value,
                    onChange: (value) {
                      _state.value = value;
                      _state.notifyListeners();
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
                        onPressed: () {},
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
        })).simple();
  }
}
