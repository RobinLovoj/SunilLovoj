import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/customer/mock_data/mock_data.dart';
import 'package:lovoj/customer/model/add_user_form_model.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_customer/fabric_quick_order_customer_page.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/country_list.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';

class StylistMeasurementCustomerPage extends HookWidget with ValidationMixin {
  const StylistMeasurementCustomerPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final _formKey = useFormKey();
    var _customerId = useState<String?>('');

    var cameraImage = useState<List<CameraImage>>([
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
    ]);
    final List<String> images = ['Front', 'Side', 'Back'];

    var _formValue = useState<AddCustomerForm>(AddCustomerForm(
      mobileController: useTextEditingController(),
      emailController: useTextEditingController(),
      dobController: useTextEditingController(),
      countryController: useTextEditingController(),
      customernameController: useTextEditingController(),
      addressController: useTextEditingController(),
      alternateNumberController: useTextEditingController(),
    ));

    final _emailFocus = useFocusNode();
    final _customerFocus = useFocusNode();
    final _alternateFocus = useFocusNode();
    final _countryFocus = useFocusNode();
    final _addressFocus = useFocusNode();

    void _submitForm(context) {
      if (!(_formKey.currentState?.validate() ?? false)) {
        ReusableSnackbar(
          message: "Invalid Fields.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
      if ((_formValue.value.mobileNumber?.length ?? 0) < 9) {
        ReusableSnackbar(
          message: "Mobile Number is Invalid or Empty.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
      if ((_formValue.value.customerName?.length ?? 0) < 1) {
        ReusableSnackbar(
          message: "Name is Invalid or Empty.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if ((_formValue.value.email?.isNotEmpty ?? false) &&
          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_formValue.value.email ?? '')) {
        ReusableSnackbar(
          message: "Email-Id is Invalid.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
      if ((_formValue.value.alternateNumber?.isNotEmpty ?? false) &&
          (_formValue.value.alternateNumber?.length ?? 0) < 10) {
        ReusableSnackbar(
          message: "Alternate Mobile Number is Invalid.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
    }

    if (QuickOrderFormState().order.value.orderCustomer != null) {
      OrderCustomer _customer = QuickOrderFormState().order.value.orderCustomer!;
      _formValue.value.mobileNumber = _customer.mobileNumber;
      _formValue.value.mobileController?.text = (_customer.mobileNumber ?? '').toString();
      _formValue.value.customerName = _customer.name;
      _formValue.value.customernameController?.text = (_customer.name ?? '').toString();
      _formValue.value.email = _customer.email;
      _formValue.value.emailController?.text = (_customer.email ?? '').toString();
      _formValue.value.gender = _customer.gender;
      _formValue.value.address = _customer.address;
      _formValue.value.addressController?.text = (_customer.address ?? '').toString();
      _formValue.value.alternateNumber = _customer.alternateNumber;
      _formValue.value.alternateNumberController?.text = (_customer.alternateNumber ?? '').toString();
      _formValue.value.country = _customer.country ?? 'India';
      _formValue.value.countryController?.text = (_customer.country ?? 'India').toString();
      _formValue.value.dob = _customer.dateOfbirth.toString();
      _formValue.value.dobController?.text = (_customer.dateOfbirth ?? '').toString();

      if (_customer.profileImage != null) {
        cameraImage.value[0] = (CameraImage(image: _customer.profileImage!, isNetwork: true));
      }
      if (_customer.measurementImage1 != null) {
        cameraImage.value[1] = (CameraImage(image: _customer.measurementImage1!, isNetwork: true));
      }
      if (_customer.measurementImage2 != null) {
        cameraImage.value[2] = (CameraImage(image: _customer.measurementImage2!, isNetwork: true));
      }
      if (_customer.id != null) {
        _customerId.value = _customer.id;
        // isUpdate.value = true;
      }
    }

    _showCountryPicker(BuildContext context) {
      showModalBottomSheet(
          context: context,
          backgroundColor: Colors.white,
          enableDrag: false,
          barrierColor: Colors.black.withValues(alpha: 0.6),
          showDragHandle: false,
          useSafeArea: true,
          useRootNavigator: true,
          isDismissible: true,
          isScrollControlled: true,
          elevation: 5,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.w),
            topRight: Radius.circular(16.w),
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
          )),
          builder: (_) {
            return HookBuilder(builder: (context) {
              var _filterCountry = useState<List<Map<String, dynamic>>>(List.from(countryCodes));

              return Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                  height: 550.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      ReusableText(
                        text: "Choose Country",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      ReusableTextField(
                        boderRadius: 15.w,
                        inputType: TextInputType.text,
                        focusNode: _countryFocus,
                        hintText: 'Search Country',
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            List<Map<String, dynamic>> _temp = List.from(_filterCountry.value);
                            _filterCountry.value = _temp
                                .where((e) =>
                                    e['name'].toString().trim().toLowerCase().contains(value.trim().toLowerCase()))
                                .toList();
                            _filterCountry.notifyListeners();
                          } else {
                            _filterCountry.value = List.from(countryCodes);
                          }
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
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: Container(height: 58.h, child: SizedBox.shrink()),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: _filterCountry.value.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: ReusableText(
                                text: countryCodeToEmoji(_filterCountry.value[index]["iso2_cc"]),
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                              ),
                              title: ReusableText(
                                text: _filterCountry.value[index]["name"],
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                              ),
                              trailing: _formValue.value.country != null &&
                                      _formValue.value.country == _filterCountry.value[index]["name"]
                                  ? Icon(
                                      Ionicons.checkmark,
                                      size: 24.sp,
                                      color: AppColor.pinkButton,
                                    )
                                  : null,
                              onTap: () {
                                _formValue.value.country = _filterCountry.value[index]["name"];
                                _formValue.notifyListeners();
                                Navigator.pop(context);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ));
            });
          });
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          fontFamily: AppFont.poppins,
          text: 'Customer',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(),
      ),
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (context, state) {},
        builder: (context, state) => SingleChildScrollView(
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            child: ValueListenableBuilder(
              valueListenable: _formValue,
              builder: (context, fields, child) => Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SizedBox(
                    //   height: 25.h,
                    // ),

                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: "Mobile Number",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      isRequired: true,
                      readOnly: true,
                      validator: (p0) => validateMobile(p0),
                      boderRadius: 15.w,
                      inputType: TextInputType.phone,
                      validationType: TextFormFieldInputValidationType.MobileNumber,
                      controller: fields.mobileController,
                      hintText: 'Mobile Number',
                      onChanged: (text) {
                        _formValue.value.mobileNumber = text;
                      },
                      onFieldSubmitted: (p0) {
                        _emailFocus.requestFocus();
                      },
                      focusedBorderColor: AppColor.pinkButton,
                      color: Color(0xffe8e6ea),
                      enableBorderColor: Color(0xffe8e6ea),
                      hintColor: Color(0xff8C8C8C),
                      borderWidth: 1.w,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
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
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: "Email ID",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      isRequired: true,
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      readOnly: true,
                      validator: (p0) {
                        if (p0 != null && p0.isNotEmpty) {
                          return isEmailValid(email: p0);
                        }
                        return '';
                      },
                      boderRadius: 15.w,
                      keyboard: TextInputType.emailAddress,
                      hintText: 'Email',
                      focusNode: _emailFocus,
                      controller: fields.emailController,
                      onChanged: (text) {
                        _formValue.value.email = text;
                      },
                      onFieldSubmitted: (p0) {
                        _customerFocus.requestFocus();
                      },
                      inputType: TextInputType.emailAddress,
                      focusedBorderColor: AppColor.pinkButton,
                      color: Color(0xffe8e6ea),
                      enableBorderColor: Color(0xffe8e6ea),
                      hintColor: Color(0xff8C8C8C),
                      borderWidth: 1.w,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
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
                    ReusableTextField(
                      boderRadius: 15.w,
                      hintText: 'Customer name',
                      isLabelExcluded: true,
                      excludedLabelText: "Name",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      isRequired: true,
                      focusNode: _customerFocus,
                      validator: (p0) => isEmptyText(text: p0),
                      controller: fields.customernameController,
                      onChanged: (value) {
                        _formValue.value.customerName = value;
                      },
                      onFieldSubmitted: (p0) {
                        _alternateFocus.requestFocus();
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
                      excludedLabelText: "Alternate Number",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      validationType: TextFormFieldInputValidationType.MobileNumber,
                      boderRadius: 15.w,
                      inputType: TextInputType.phone,
                      hintText: 'Alternate Phone Number',
                      focusNode: _alternateFocus,
                      controller: fields.alternateNumberController,
                      onChanged: (value) {
                        _formValue.value.alternateNumber = value;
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
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    PopOverDropDown(
                      height: 58.h,
                      itemHeight: tablet.value ? 60.w : 54.w,
                      itemMenuWidth: tablet.value ? 580.w : 340.w,
                      isLabelExcluded: true,
                      excludedLabelText: "Gender",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      isRequired: true,
                      hintText: 'Select Gender',
                      selectedTextStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      hintTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      items: <String>[
                        'Male',
                        'Female',
                        'Other',
                      ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: fields.gender ?? '',
                      onChange: (p0) {
                        ///Dismiss Keyboard if nothing is in focus
                        FocusManager.instance.primaryFocus?.unfocus();
                        _formValue.value.gender = p0;
                        _formValue.notifyListeners();
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableDatePicker(
                      isLabelExcluded: true,
                      excludedLabelText: "Date Of Birth",
                      hintText: 'Enter Date Of Birth',
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      isRequired: true,
                      controller: _formValue.value.dobController,
                      dateFormat: 'dd-MM-yyyy',
                      onDateChange: (date) {
                        _formValue.value.dobController?.text = date;
                        _formValue.value.dob = date;
                        _formValue.notifyListeners();
                      },
                      initialDate: _formValue.value.dobController != null &&
                              _formValue.value.dobController!.text.replaceAll(" ", "").isNotEmpty &&
                              _formValue.value.dobController!.text != "null"
                          ? DateTime.parse(_formValue.value.dobController!.text)
                          : null,
                      onDateChangeComplete: () {
                        _countryFocus.requestFocus();
                      },
                      lastDate: DateTime.now(),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            ReusableText(
                              text: "Country",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textStyle: TextStyle(
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                color: AppColor.black,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                            ReusableText(
                              text: "*",
                              textStyle: TextStyle(
                                fontSize: tablet.value ? 18.sp : 14.sp,
                                color: Color(0xffc80404),
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        GestureDetector(
                          onTap: () async {
                            ///Dismiss Keyboard if nothing is in focus
                            FocusManager.instance.primaryFocus?.unfocus();
                            _showCountryPicker(context);
                          },
                          child: Container(
                            height: 58.h,
                            width: tablet.value ? double.maxFinite : 342.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadiusDirectional.circular(15.w),
                              border: Border.all(color: Color(0xffE8E6EA)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableText(
                                    text: _formValue.value.country ?? 'Country',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppFont.poppins,
                                    color: _formValue.value.country != null ? Color(0xff000000) : Color(0xff8C8C8C),
                                  ),
                                  ReusableText(
                                    text: countryCodeToEmoji(countryCodes
                                        .firstWhere((e) => e['name'] == _formValue.value.country)["iso2_cc"]),
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppFont.poppins,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: "Address",
                      excludedLabelStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 15.w,
                      inputType: TextInputType.text,
                      hintText: 'Address',
                      focusNode: _addressFocus,
                      controller: fields.addressController,
                      onChanged: (value) {
                        _formValue.value.address = value;
                      },
                      onFieldSubmitted: (p0) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      focusedBorderColor: AppColor.pinkButton,
                      color: Color(0xffe8e6ea),
                      maxLine: 5,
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
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                      text: "Customer Photos",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 16.sp : 14.sp,
                        color: AppColor.black,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    SizedBox(
                      height: tablet.value ? 290.h : 220.h,
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.5,
                          crossAxisSpacing: 10.w,
                          mainAxisSpacing: 10.h,
                        ),
                        itemCount: quickOrderCustomerList.length,
                        itemBuilder: (BuildContext context, int gridIndex) {
                          return InkWell(
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: [
                                Stack(
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (cameraImage.value[gridIndex].image == 'No') {
                                          ReusableImagePicker()
                                              .imagePicker(
                                            context: context,
                                          )
                                              .then((file) {
                                            if (file != null) {
                                              cameraImage.value[gridIndex].isNetwork = false;
                                              cameraImage.value[gridIndex].image = file;
                                              cameraImage.notifyListeners();
                                            }
                                          });
                                        } else {
                                          displayLargeImage(
                                            context, path: cameraImage.value[gridIndex].image,
                                            imageType: ReusableImageType.Network,
                                            // cameraImage.value[gridIndex].image,
                                            // cameraImage.value[gridIndex].isNetwork,
                                          );
                                        }
                                      },
                                      child: Container(
                                          width: tablet.value ? 177.w : 103.w,
                                          height: tablet.value ? 250.h : 202.h,
                                          decoration: BoxDecoration(
                                            color: Color(0xffEDEDED),
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(15),
                                            ),
                                          ),
                                          child: Center(
                                            child: ValueListenableBuilder(
                                              valueListenable: cameraImage,
                                              builder: (context, value, child) {
                                                return cameraImage.value[gridIndex].image == 'No'
                                                    ? SvgPicture.asset(SvgImages.defaultUploadImage, fit: BoxFit.none)
                                                    : ReusableImage(
                                                        reusableImageType: cameraImage.value[gridIndex].isNetwork
                                                            ? ReusableImageType.Network
                                                            : ReusableImageType.File,
                                                        imagePath: cameraImage.value[gridIndex].image,
                                                        imageUrl: cameraImage.value[gridIndex].image,
                                                        width: tablet.value ? 177.w : 103.w,
                                                        height: tablet.value ? 250.h : 202.h,
                                                        boxFit: BoxFit.fitHeight,
                                                      );
                                              },
                                            ),
                                          )),
                                    ),
                                    cameraImage.value[gridIndex].image != 'No'
                                        ? Positioned(
                                            top: 5.w,
                                            right: 5.h,
                                            child: ReusableCloseIcon(
                                              onTap: () async {
                                                if (cameraImage.value[gridIndex].image != 'No') {
                                                  await showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return AlertDialog(
                                                        contentPadding: EdgeInsets.zero,
                                                        content: Stack(
                                                          children: <Widget>[
                                                            Column(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: <Widget>[
                                                                Container(
                                                                    height: 60.h,
                                                                    width: MediaQuery.of(context).size.width,
                                                                    child: Center(
                                                                      child: Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          Padding(
                                                                            padding: EdgeInsets.only(left: 24.w),
                                                                            child: ReusableText(
                                                                              text: 'Confirm',
                                                                              textStyle: TextStyle(
                                                                                  color: Color(0xff0000000),
                                                                                  fontSize: 20.sp,
                                                                                  fontWeight: FontWeight.w700),
                                                                              fontFamily: AppFont.poppins,
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsets.only(right: 24.w),
                                                                            child: ReusableCloseIcon(
                                                                              onTap: () {
                                                                                Navigator.pop(context);
                                                                              },
                                                                              iconColor: AppColor.pinkButton,
                                                                              size: 18.sp,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    )),
                                                                Padding(
                                                                  padding: EdgeInsets.all(20.0),
                                                                  child: ReusableText(
                                                                    overflow: TextOverflow.ellipsis,
                                                                    textAlign: TextAlign.center,
                                                                    text: 'Are you really want to delete image',
                                                                    textStyle: TextStyle(
                                                                        color: Color(0xff8C8C8C),
                                                                        fontSize: 14.sp,
                                                                        fontWeight: FontWeight.w400),
                                                                    fontFamily: AppFont.poppins,
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: const EdgeInsets.all(20.0),
                                                                  child: Row(
                                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                    children: [
                                                                      ReusableButton(
                                                                        hight: 52.h,
                                                                        width: 115.w,
                                                                        text: 'Cancel',
                                                                        fontSize: 16.sp,
                                                                        fontWeight: FontWeight.w600,
                                                                        textColor: AppColor.pinkText,
                                                                        borderSideColor: AppColor.pinkText,
                                                                        buttonBackgroundColor: AppColor.whiteText,
                                                                        fontFamily: AppFont.poppins,
                                                                        onPressed: () {
                                                                          Navigator.of(context, rootNavigator: true)
                                                                              .pop(false);
                                                                        },
                                                                      ),
                                                                      GestureDetector(
                                                                        child: ReusableButton(
                                                                          hight: 52.h,
                                                                          width: 115.w,
                                                                          text: 'Yes',
                                                                          fontSize: 16.sp,
                                                                          fontWeight: FontWeight.w600,
                                                                          textColor: AppColor.pinkText,
                                                                          borderSideColor: AppColor.pinkText,
                                                                          buttonBackgroundColor: AppColor.whiteText,
                                                                          fontFamily: AppFont.poppins,
                                                                          onPressed: () {
                                                                            cameraImage.value[gridIndex].image = 'No';
                                                                            cameraImage.notifyListeners();

                                                                            Navigator.of(context, rootNavigator: true)
                                                                                .pop(true);
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                }
                                              },
                                            ))
                                        : SizedBox.shrink()
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 20.h),
                                  child: ReusableText(text: images[gridIndex]),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(
                      height: 40.h,
                    ),

                    Center(
                      child: ReusableButton(
                        width: tablet.value ? 175.w : 161.w,
                        hight: 52.w,
                        isLoading: state is QuickOrderLoadingState,
                        borderRadius: 15,
                        loadingColorRightDot: AppColor.white,
                        loadingColorLeftDot: AppColor.white,
                        text: 'Save',
                        onPressed: () {
                          _submitForm(context);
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
          ),
        ),
      ),
    );
  }
}
