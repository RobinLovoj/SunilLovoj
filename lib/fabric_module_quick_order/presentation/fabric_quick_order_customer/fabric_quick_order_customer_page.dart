// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, unnecessary_null_comparison

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_contact_picker/contact_picker.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/customer/model/add_user_form_model.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:permission_handler/permission_handler.dart';

class FabricQuickOrderCustomerPage extends StatefulWidget {
  FabricQuickOrderCustomerPage();

  @override
  State<FabricQuickOrderCustomerPage> createState() => _FabricQuickOrderCustomerPageState();
}

class _FabricQuickOrderCustomerPageState extends State<FabricQuickOrderCustomerPage> with ValidationMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController searchController = TextEditingController();

  late String selectedDateString = "";
  String? gender;
  ValueNotifier<bool> _isMobileSearch = ValueNotifier<bool>(false);
  ValueNotifier<bool> _isEmailSearch = ValueNotifier<bool>(false);
  ValueNotifier<bool> isUpdate = ValueNotifier<bool>(false);

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      try {
        final status = await permission.request();
        if (status.isPermanentlyDenied) {
          permissionPopup(
              context, permission == Permission.contacts ? 'Contacts Permission Denied' : 'Camera Permission Denied',
              permisionName: permission == Permission.contacts ? ['Contacts'] : ['Camera']);
          return false;
        }
        debugPrint("${permission == Permission.contacts ? 'Contacts ' : 'Camera '} permission ${status}");
        return status.isGranted;
      } catch (e) {
        permissionPopup(
            context, permission == Permission.contacts ? 'Contacts Permission Denied' : 'Camera Permission Denied',
            permisionName: permission == Permission.contacts ? ['Contacts'] : ['Camera']);
        debugPrint("Error Requsting permission ${e}");
        return false;
      }
    }
  }

  void displayLargeImage(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.all(12.0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 50.h,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 24.w),
                        child: ReusableText(
                          text: 'Image Full View',
                          textStyle: TextStyle(
                            color: Color(0xff0000000),
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                          ),
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 24.w),
                        child: InkWell(
                          child: ReusableCloseIcon(
                            size: 18.h,
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.0),
              GestureDetector(
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  final ValueNotifier<List<CameraImage>> cameraImage = ValueNotifier<List<CameraImage>>([
    CameraImage(image: 'No', isNetwork: false),
    CameraImage(image: 'No', isNetwork: false),
    CameraImage(image: 'No', isNetwork: false),
    CameraImage(image: 'No', isNetwork: false),
  ]);
  final List<String> images = ['Profile', 'Measurement 1', 'Measurement 2'];
  ValueNotifier<AddCustomerForm> _formValue = ValueNotifier<AddCustomerForm>(AddCustomerForm(
    mobileController: TextEditingController(),
    emailController: TextEditingController(),
    dobController: TextEditingController(),
    countryController: TextEditingController(),
    customernameController: TextEditingController(),
    addressController: TextEditingController(),
    alternateNumberController: TextEditingController(),
  ));

  FocusNode _emailFocus = FocusNode();
  FocusNode _customerFocus = FocusNode();
  FocusNode _alternateFocus = FocusNode();
  FocusNode _dobFocus = FocusNode();
  FocusNode _countryFocus = FocusNode();
  FocusNode _addressFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: ReusableAppBar(
          title: ReusableText(
            fontFamily: AppFont.poppins,
            text: 'Customer',
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          ),
          leading: ReusablebackButton(),
        ),
        body: SingleChildScrollView(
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
                    SizedBox(
                      height: 15.h,
                    ),
                    Container(
                      height: 50.h,
                      width: 342.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffE7E7F6), width: 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 30.w),
                              child: ReusableText(
                                text: 'Order Number',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff2C3A4B),
                              ),
                            ),
                          ),
                          Container(
                            height: 20.h,
                            width: 2.w,
                            color: Color(0xff000000),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 28.w,
                              ),
                              child: ReusableText(
                                text: '2345',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff2C3A4B),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    ValueListenableBuilder(
                      valueListenable: _isMobileSearch,
                      builder: (context, value, child) => ReusableTextField(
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
                          setState(() {
                            _emailFocus.requestFocus();
                          });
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
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: Container(
                            width: 70.w,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: 58.h,
                                  child: InkWell(
                                    onTap: () async {
                                      ///Dismiss Keyboard if nothing is in focus
                                      FocusManager.instance.primaryFocus?.unfocus();
                                      if (await _requestPermission(Permission.contacts)) {
                                        try {
                                          debugPrint('picking Contact');
                                          Map<String, dynamic> selectedContact =
                                              await ContactPicker().pickContact(context);
                                          _formValue.value.mobileController?.text = selectedContact['number'] ?? '';
                                          _formValue.value.customernameController?.text = selectedContact['name'] ?? '';
                                          _formValue.value.emailController?.text = selectedContact['email'] ?? '';

                                          _formValue.notifyListeners();
                                          debugPrint(selectedContact.toString());
                                        } catch (e) {
                                          debugPrint(e.toString());
                                        }
                                      } else {
                                        debugPrint("Contacts Permission Denied");
                                      }
                                    },
                                    child: Icon(
                                      Icons.contacts,
                                      color: AppColor.pinkButton,
                                      size: 24.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Container(
                                  width: value == true ? 36.w : 32.w,
                                  height: 58.h,
                                  child: value == true
                                      ? Container(
                                          width: 18.w,
                                          height: 18.h,
                                          child: Center(
                                            child: CircularProgressIndicator(
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        )
                                      : ReusableSvg(
                                          onTap: () async {
                                            _isMobileSearch.value = true;
                                            BlocProvider.of<QuickOrderBloc>(context).add(
                                              QuickOrderSearchUserEvent(
                                                storeId: context
                                                    .read<GlobalDataCubit>()
                                                    .loginModel!
                                                    .user!
                                                    .storeId
                                                    .toString(),
                                                context: context,
                                                query: _formValue.value.mobileNumber.toString(),
                                              ),
                                            );
                                          },
                                          imageName: SvgImages.search),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ValueListenableBuilder(
                      valueListenable: _isEmailSearch,
                      builder: (context, value, child) => ReusableTextField(
                        validator: (p0) => isEmailValid(email: p0),
                        boderRadius: 15.w,
                        keyboard: TextInputType.emailAddress,
                        hintText: 'Email',
                        focusNode: _emailFocus,
                        controller: fields.emailController,
                        onChanged: (text) {
                          _formValue.value.email = text;
                        },
                        onFieldSubmitted: (p0) {
                          setState(() {
                            _customerFocus.requestFocus();
                          });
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
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: Container(
                            height: 58.h,
                            child: value == true
                                ? Container(
                                    width: 18.w,
                                    height: 18.h,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: AppColor.pinkButton,
                                      ),
                                    ),
                                  )
                                : ReusableSvg(
                                    onTap: () async {
                                      _isEmailSearch.value = true;
                                      BlocProvider.of<QuickOrderBloc>(context).add(
                                        QuickOrderSearchUserEvent(
                                          storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString(),
                                          context: context,
                                          query: _formValue.value.email.toString(),
                                        ),
                                      );
                                    },
                                    imageName: SvgImages.search),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      // validator: (p0) => isEmptyText(text: p0),
                      boderRadius: 15.w,
                      hintText: 'Customer name',
                      focusNode: _customerFocus,
                      controller: fields.customernameController,
                      onChanged: (value) {
                        _formValue.value.customerName = value;
                      },
                      onFieldSubmitted: (p0) {
                        setState(() {
                          _alternateFocus.requestFocus();
                        });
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
                      // validator: (p0) => validateMobile(p0),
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
                      itemHeight: 54.h,
                      itemMenuWidth: 340.w,
                      hintText: 'Gender',
                      hintTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      // borderDecoration: BoxDecoration(
                      //   border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                      //   borderRadius: BorderRadiusDirectional.circular(8.w),
                      // ),
                      items: <String>[
                        'Male',
                        'Female',
                        'Others',
                      ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: fields.gender ?? '',
                      onChange: (p0) {
                        _formValue.value.gender = p0;
                        _formValue.notifyListeners();
                        _dobFocus.requestFocus();
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableDatePicker(
                      controller: _formValue.value.dobController,
                      onDateChange: (date) {
                        _formValue.value.dobController?.text = date;
                        _formValue.value.dob = date;
                        _formValue.notifyListeners();
                      },
                      onDateChangeComplete: () {
                        _countryFocus.requestFocus();
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      // validator: (p0) => isEmptyText(text: p0),
                      boderRadius: 15.w,
                      inputType: TextInputType.text,
                      focusNode: _countryFocus,
                      hintText: 'Country',
                      controller: fields.countryController,
                      onChanged: (value) {
                        _formValue.value.country = value;
                      },
                      onFieldSubmitted: (p0) {
                        setState(() {
                          _addressFocus.requestFocus();
                        });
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
                        child: Container(height: 58.h, child: ReusableSvg(imageName: SvgImages.flag)),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      // validator: (p0) => isEmptyText(text: p0),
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
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3, childAspectRatio: 0.5, crossAxisSpacing: 8, mainAxisSpacing: 20),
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
                                        String? selectedImagePath = await ReusableImagePicker().imagePicker(
                                          context: context,
                                        );

                                        if (selectedImagePath != null) {
                                          cameraImage.value[gridIndex].image = selectedImagePath;
                                          cameraImage.notifyListeners();
                                        }
                                      } else {
                                        displayLargeImage(context, cameraImage.value[gridIndex].image);
                                      }
                                    },
                                    child: Container(
                                        height: 202.h,
                                        width: 103.w,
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
                                                      boxFit: BoxFit.fitHeight,
                                                    );
                                            },
                                          ),
                                        )),
                                  ),
                                  Positioned(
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
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                                                        size: 18.h,
                                                                        onTap: () {
                                                                          Navigator.pop(context);
                                                                        },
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
                                ],
                              ),
                              ReusableText(text: images[gridIndex])
                            ],
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 161.w,
                            child: ReusableButton(
                              onPressed: () {},
                              text: 'Incomplete',
                              borderRadius: 15,
                              textColor: AppColor.pinkText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              buttonBackgroundColor: AppColor.whiteText,
                            ),
                          ),
                          SizedBox(
                            width: 18.w,
                          ),
                          SizedBox(
                            width: 161.w,
                            child: ReusableButton(
                              borderRadius: 15,
                              text: 'Complete',
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  List<QuickOrderCustomerList> quickOrderCustomerList = [
    QuickOrderCustomerList(
        image: ReusableSvg(
          imageName: SvgImages.defaultUploadImage,
          fit: BoxFit.none,
        ),
        title: 'Front'),
    QuickOrderCustomerList(
        image: ReusableSvg(imageName: SvgImages.defaultUploadImage, fit: BoxFit.none), title: 'Side'),
    QuickOrderCustomerList(
        image: ReusableSvg(
          imageName: SvgImages.defaultUploadImage,
          fit: BoxFit.none,
        ),
        title: 'Back'),
  ];
}

class QuickOrderCustomerList {
  String? title;
  Widget image;

  QuickOrderCustomerList({
    this.title,
    required this.image,
  });
}

class CameraImage {
  String image;
  bool isNetwork;
  CameraImage({
    required this.image,
    required this.isNetwork,
  });
}
