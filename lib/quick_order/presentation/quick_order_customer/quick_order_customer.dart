import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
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
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/customer/mock_data/mock_data.dart';
import 'package:lovoj/customer/model/add_user_form_model.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_customer/fabric_quick_order_customer_page.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/country_picker.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:permission_handler/permission_handler.dart';

class QuickOrderCustomerPage extends HookWidget with ValidationMixin {
  QuickOrderCustomerPage();

  @override
  Widget build(BuildContext context) {
    var _isMobileSearch = useState<bool>(false);
    var _isEmailSearch = useState<bool>(false);
    var isUpdate = useState<bool>(false);
    var _customerId = useState<String?>('');
    final _formKey = useFormKey();
    final tablet = useListenable(isTablet);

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

    var cameraImage = useState<List<CameraImage>>([
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
      CameraImage(image: 'No', isNetwork: false),
    ]);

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
      if ((_formValue.value.mobileNumber?.length ?? 0) != 10) {
        ReusableSnackbar(
          message: "Mobile Number must be 10 digits.",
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
      if (_formValue.value.gender == null || _formValue.value.gender!.isEmpty) {
        ReusableSnackbar(
          message: "Please select gender.",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if ((_formValue.value.email?.isEmpty ?? false) ||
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

      /// first discard user order if order is not marked incomplete or complete and trying to change user details
      if (_customerId.value != null &&
          QuickOrderFormState().order.value.orderCustomer != null &&
          _customerId.value != QuickOrderFormState().order.value.orderCustomer!.id &&
          QuickOrderFormState().order.value.orderProduct != null &&
          QuickOrderFormState().order.value.orderProduct!.isNotEmpty &&
          QuickOrderFormState().order.value.isMarked == false) {
        ReusableDailog(
            context: context,
            alertTitle: ReusableText(
              text: "Order Discard",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              fontFamily: AppFont.poppins,
            ),
            alertContent: ReusableText(
              text: "You haven't saved this customer order yet. Are you sure you want to change this customer ?",
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              fontFamily: AppFont.poppins,
              maxLines: 4,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            alertActions: [
              ReusableButton(
                width: 80.w,
                hight: 45.h,
                onPressed: () {
                  BlocProvider.of<QuickOrderBloc>(context).add(
                    QuickOrderDiscardEvent(
                      customerId: QuickOrderFormState().order.value.orderCustomer!.id!,
                    ),
                  );
                  BlocProvider.of<QuickOrderBloc>(context).add(
                    QuickOrderCustomerEvent(
                      id: _customerId.value!,
                      context: context,
                      isUpdate: isUpdate.value,
                      phoneNumber: _formValue.value.mobileNumber.toString(),
                      email: _formValue.value.email.toString(),
                      customerName: _formValue.value.customerName.toString(),
                      alternatePhoneNumber: _formValue.value.alternateNumber.toString(),
                      gender: _formValue.value.gender.toString(),
                      dateOfBirth: _formValue.value.dob != null ? _formValue.value.dob.toString() : "",
                      country: _formValue.value.country != null ? _formValue.value.country.toString() : "",
                      address: _formValue.value.address != null ? _formValue.value.address.toString() : "",
                      customerFront: cameraImage.value[0].isNetwork == false ? cameraImage.value[0].image : 'No',
                      customerBack: cameraImage.value[2].isNetwork == false ? cameraImage.value[2].image : 'No',
                      customerSide: cameraImage.value[1].isNetwork == false ? cameraImage.value[1].image : 'No',
                      callback: () {
                        BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderSearchOrderEvent(
                          orderNumber: QuickOrderFormState().order.value.orderCustomer!.id!,
                          isOrder: false,
                        ));
                      },
                    ),
                  );
                  Navigator.pop(context);
                },
                text: "Yes",
              ),
              ReusableButton(
                width: 80.w,
                hight: 45.h,
                buttonBackgroundColor: Colors.white,
                borderSideColor: AppColor.pinkButton,
                textColor: AppColor.pinkButton,
                onPressed: () {
                  Navigator.pop(context);
                },
                text: "No",
              )
            ]).alert();
      } else {
        BlocProvider.of<QuickOrderBloc>(context).add(
          QuickOrderCustomerEvent(
            id: _customerId.value!,
            context: context,
            isUpdate: isUpdate.value,
            phoneNumber: _formValue.value.mobileNumber.toString(),
            email: _formValue.value.email.toString(),
            customerName: _formValue.value.customerName.toString(),
            alternatePhoneNumber: _formValue.value.alternateNumber.toString(),
            gender: _formValue.value.gender.toString(),
            dateOfBirth: _formValue.value.dob != null ? _formValue.value.dob.toString() : "",
            country: _formValue.value.country != null ? _formValue.value.country.toString() : "",
            address: _formValue.value.address != null ? _formValue.value.address.toString() : "",
            customerFront: cameraImage.value[0].isNetwork == false ? cameraImage.value[0].image : 'No',
            customerBack: cameraImage.value[2].isNetwork == false ? cameraImage.value[2].image : 'No',
            customerSide: cameraImage.value[1].isNetwork == false ? cameraImage.value[1].image : 'No',
            callback: () {
              BlocProvider.of<QuickOrderBloc>(context).add(QuickOrderSearchOrderEvent(
                orderNumber: QuickOrderFormState().order.value.orderCustomer!.id!,
                isOrder: false,
              ));
            },
          ),
        );
      }
    }

    void clearData() {
      if (_isEmailSearch.value) {
        _isEmailSearch.value = false;
        _isMobileSearch.value = false;
        _formValue.value.mobileNumber = '';
        _formValue.value.mobileController?.text = '';
      }
      if (_isMobileSearch.value) {
        _isEmailSearch.value = false;
        _isMobileSearch.value = false;
        _formValue.value.email = '';
        _formValue.value.emailController?.text = '';
      }
      _formValue.value.customerName = '';
      _formValue.value.customernameController?.text = '';
      _formValue.value.gender = '';
      _formValue.value.address = '';
      _formValue.value.addressController?.text = '';
      _formValue.value.alternateNumber = '';
      _formValue.value.alternateNumberController?.text = '';
      _formValue.value.country = null;
      _formValue.value.countryController?.text = '';
      _formValue.value.dob = '';
      _formValue.value.dobController?.text = '';

      cameraImage.value[0] = (CameraImage(image: "No", isNetwork: false));

      cameraImage.value[1] = (CameraImage(image: "No", isNetwork: false));

      cameraImage.value[2] = (CameraImage(image: "No", isNetwork: false));

      _customerId.value = '';
      isUpdate.value = false;
      _formValue.notifyListeners();
      _formValue.value.gender = 'Male';
      _formValue.value.country = 'India';
    }

    useEffect(() {
      // _formValue.value.gender = 'Male';
      _formValue.value.country = 'India';
      if (QuickOrderFormState().order.value.orderCustomer != null) {
        OrderCustomer _customer = QuickOrderFormState().order.value.orderCustomer!;
        _formValue.value.mobileNumber = _customer.mobileNumber;
        _formValue.value.mobileController?.text = _customer.mobileNumber.toString();
        _formValue.value.customerName = _customer.name;
        _formValue.value.customernameController?.text = _customer.name.toString();
        _formValue.value.email = _customer.email;
        _formValue.value.emailController?.text = _customer.email.toString();
        _formValue.value.gender = _customer.gender;
        _formValue.value.address = _customer.address;
        _formValue.value.addressController?.text = _customer.address.toString();
        _formValue.value.alternateNumber = _customer.alternateNumber;
        _formValue.value.alternateNumberController?.text = _customer.alternateNumber.toString();
        _formValue.value.country = _customer.country;
        _formValue.value.countryController?.text = _customer.country.toString();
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
          isUpdate.value = true;
        }
      }

      return () {};
    }, []);

    Future<void> _customerImageDelete(int gridIndex) async {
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
                                      color: Color(0xff0000000), fontSize: 20.sp, fontWeight: FontWeight.w700),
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
                        textStyle: TextStyle(color: Color(0xff8C8C8C), fontSize: 14.sp, fontWeight: FontWeight.w400),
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
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.pinkText,
                            borderSideColor: AppColor.pinkText,
                            buttonBackgroundColor: AppColor.whiteText,
                            fontFamily: AppFont.poppins,
                            onPressed: () {
                              Navigator.of(context, rootNavigator: true).pop(false);
                            },
                          ),
                          GestureDetector(
                            child: ReusableButton(
                              hight: 52.h,
                              width: 115.w,
                              text: 'Yes',
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.pinkText,
                              borderSideColor: AppColor.pinkText,
                              buttonBackgroundColor: AppColor.whiteText,
                              fontFamily: AppFont.poppins,
                              onPressed: () {
                                cameraImage.value[gridIndex].image = 'No';
                                cameraImage.notifyListeners();

                                Navigator.of(context, rootNavigator: true).pop(true);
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
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is QuickOrderSearchUserState) {
            if (state.user.success == true) {
              _isEmailSearch.value = false;
              _isMobileSearch.value = false;
              if (state.user.customer != null && state.user.customer!.isNotEmpty) {
                _formValue.value.mobileNumber = state.user.customer![0].phoneNumber;
                _formValue.value.mobileController?.text = state.user.customer![0].phoneNumber.toString();
                _formValue.value.customerName = state.user.customer![0].customerName;
                _formValue.value.customernameController?.text = state.user.customer![0].customerName.toString();
                _formValue.value.email = state.user.customer![0].email;
                _formValue.value.emailController?.text = state.user.customer![0].email.toString();
                _formValue.value.gender = state.user.customer![0].gender;
                _formValue.value.address = state.user.customer![0].address;
                _formValue.value.addressController?.text = state.user.customer![0].address.toString();
                _formValue.value.alternateNumber = state.user.customer![0].alternatePhoneNumber;
                _formValue.value.alternateNumberController?.text =
                    state.user.customer![0].alternatePhoneNumber.toString();
                _formValue.value.country = state.user.customer![0].country;
                _formValue.value.countryController?.text = state.user.customer![0].country.toString();
                if (state.user.customer![0].dateOfBirth != null &&
                    state.user.customer![0].dateOfBirth.toString().isNotEmpty) {
                  _formValue.value.dob = state.user.customer![0].dateOfBirth;
                  _formValue.value.dobController?.text = state.user.customer![0].dateOfBirth ?? '';
                }
                _formValue.notifyListeners();
                if (state.user.customer![0].customerFront != null &&
                    state.user.customer![0].customerFront!.isNotEmpty) {
                  cameraImage.value[0] = (CameraImage(image: state.user.customer![0].customerFront!, isNetwork: true));
                  cameraImage.notifyListeners();
                }
                if (state.user.customer![0].customerSide != null && state.user.customer![0].customerSide!.isNotEmpty) {
                  cameraImage.value[1] = (CameraImage(image: state.user.customer![0].customerSide!, isNetwork: true));
                  cameraImage.notifyListeners();
                }
                if (state.user.customer![0].customerBack != null && state.user.customer![0].customerBack!.isNotEmpty) {
                  cameraImage.value[2] = (CameraImage(image: state.user.customer![0].customerBack!, isNetwork: true));
                  cameraImage.notifyListeners();
                }
                if (state.user.customer![0].id != null) {
                  _customerId.value = state.user.customer![0].id;
                  isUpdate.value = true;
                  isUpdate.notifyListeners();
                }
              } else {
                ReusableSnackbar(
                        message: "Customer Not Found for Given ${_isMobileSearch.value ? "Mobile Number" : "Email ID"}",
                        isDefault: false,
                        isError: true)
                    .showSnackMessage();
                clearData();
              }
            } else {
              ReusableSnackbar(
                      message: "Customer Not Found for Given ${_isMobileSearch.value ? "Mobile Number" : "Email ID"}",
                      isDefault: false,
                      isError: true)
                  .showSnackMessage();
              clearData();
            }
          } else {
            _isEmailSearch.notifyListeners();
            _isMobileSearch.notifyListeners();
          }
        },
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
                    SizedBox(
                      height: 25.h,
                    ),
                    ValueListenableBuilder(
                      valueListenable: _isMobileSearch,
                      builder: (context, value, child) => ReusableTextField(
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return 'Mobile number is required';
                          }
                          if (p0.length != 10) {
                            return 'Mobile number must be 10 digits';
                          }
                          return null;
                        },
                        isLabelExcluded: true,
                        excludedLabelText: "Mobile Number",
                        excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                        textFormFiledHeight: tablet.value ? 52.h : 47.h,
                        isRequired: true,
                        boderRadius: 15.w,
                        inputType: TextInputType.phone,
                        validationType: TextFormFieldInputValidationType.MobileNumber,
                        controller: fields.mobileController,
                        hintText: 'Mobile Number',
                        textStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        hintStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        onChanged: (text) {
                          if (text.length <= 10) {
                            _formValue.value.mobileNumber = text;
                          }
                        },
                        onFieldSubmitted: (p0) {
                          _emailFocus.requestFocus();
                        },
                        focusedBorderColor: AppColor.pinkButton,
                        color: Color(0xffe8e6ea),
                        enableBorderColor: Color(0xffe8e6ea),
                        hintColor: Color(0xff8C8C8C),
                        borderWidth: 1.w,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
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
                                          Map<String, dynamic> selectedContact =
                                              await ContactPicker().pickContact(context);
                                          clearData();
                                          _formValue.value.mobileNumber = selectedContact['number'] ?? '';
                                          _formValue.value.mobileController?.text = selectedContact['number'] ?? '';
                                          _formValue.value.customerName = selectedContact['name'] ?? '';

                                          _formValue.value.customernameController?.text = selectedContact['name'] ?? '';
                                          _formValue.value.email = selectedContact['email'] ?? '';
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
                                      size: tablet.value ? 26.sp : 20.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Container(
                                  width: value == true ? (tablet.value ? 34.w : 36.w) : (tablet.value ? 34.w : 32.w),
                                  height: tablet.value ? 50.h : 47.h,
                                  child: value == true
                                      ? Container(
                                          width: tablet.value ? 20.w : 18.w,
                                          height: tablet.value ? 20.h : 18.h,
                                          child: Center(child: ReusableCircularProgress.dotProgressIndicator()),
                                        )
                                      : ReusableSvg(
                                          onTap: () async {
                                            FocusManager.instance.primaryFocus?.unfocus();
                                            if (_formValue.value.mobileController!.text.isNotEmpty) {
                                              _isMobileSearch.value = true;
                                              _isEmailSearch.value = false;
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
                                            }
                                          },
                                          width: tablet.value ? 20.w : 18.w,
                                          height: tablet.value ? 20.h : 18.h,
                                          imageName: SvgImages.search,
                                        ),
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
                        isLabelExcluded: true,
                        excludedLabelText: "Email ID",
                        excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                        textFormFiledHeight: tablet.value ? 52.h : 47.h,
                        isRequired: true,
                        validator: (p0) {
                          if (p0 != null && p0.isNotEmpty) {
                            return isEmailValid(email: p0);
                          }
                          return isEmailValid(email: p0);
                        },
                        boderRadius: 15.w,
                        keyboard: TextInputType.emailAddress,
                        hintText: 'Email',
                        textStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
                        hintStyle: TextStyle(
                          fontSize: tablet.value ? 18.sp : 14.sp,
                        ),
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
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(
                              width: 1.w,
                              color: Color(0xffe8e6ea),
                            )),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 10),
                          child: Container(
                            width: tablet.value ? 38.w : 36.w,
                            height: tablet.value ? 50.h : 47,
                            child: value == true
                                ? Container(
                                    width: tablet.value ? 20.w : 18.w,
                                    height: tablet.value ? 20.h : 18.h,
                                    child: Center(child: ReusableCircularProgress.dotProgressIndicator()),
                                  )
                                : ReusableSvg(
                                    onTap: () async {
                                      ///Dismiss Keyboard if nothing is in focus
                                      FocusManager.instance.primaryFocus?.unfocus();
                                      if (_formValue.value.emailController!.text.isNotEmpty) {
                                        _isEmailSearch.value = true;
                                        _isMobileSearch.value = false;
                                        BlocProvider.of<QuickOrderBloc>(context).add(
                                          QuickOrderSearchUserEvent(
                                            storeId:
                                                context.read<GlobalDataCubit>().loginModel!.user!.storeId.toString(),
                                            context: context,
                                            query: _formValue.value.email.toString(),
                                          ),
                                        );
                                      }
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
                      boderRadius: 15.w,
                      isLabelExcluded: true,
                      excludedLabelText: "Name",
                      excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      isRequired: true,
                      hintText: 'Customer name',
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
                      hintStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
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
                        borderRadius: BorderRadius.circular(12.r),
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
                      validationType: TextFormFieldInputValidationType.MobileNumber,
                      boderRadius: 15.w,
                      isLabelExcluded: true,
                      excludedLabelText: "Alternate Number",
                      excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      textFormFiledHeight: tablet.value ? 52.h : 47.h,
                      isRequired: false,
                      inputType: TextInputType.phone,
                      hintText: 'Alternate Phone Number',
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
                      hintStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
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
                        borderRadius: BorderRadius.circular(12.r),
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
                      height: tablet.value ? 52.h : 47.h,
                      itemHeight: 54.w,
                      isLabelExcluded: true,
                      excludedLabelText: "Gender",
                      excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      isRequired: true,
                      itemMenuWidth: tablet.value ? 640.w : 340.w,
                      hintText: 'Select Gender',
                      selectedTextStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      hintTextStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      items: <String>[
                        'Male',
                        'Female',
                        'Others',
                      ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      textFontSize: tablet.value ? 18.sp : 14.sp,
                      value: fields.gender ?? '',
                      onChange: (p0) {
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
                      height: tablet.value ? 52.h : 47.h,
                      isLabelExcluded: true,
                      excludedLabelText: "Date Of Birth",
                      hintText: "Enter Date Of Birth",
                      excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      hintStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      isRequired: false,
                      initialDate: _formValue.value.dobController != null &&
                              _formValue.value.dobController!.text.replaceAll(" ", "").isNotEmpty &&
                              _formValue.value.dobController!.text != "null"
                          ? DateTime.parse(_formValue.value.dobController!.text)
                          : null,
                      controller: _formValue.value.dobController,
                      dateFormat: 'dd-MM-yyyy',
                      onDateChange: (date) {
                        _formValue.value.dobController?.text = date;
                        _formValue.value.dob = date;
                        _formValue.notifyListeners();
                      },
                      iconWidth: tablet.value ? 24.w : 20.w,
                      iconHeight: tablet.value ? 24.w : 20.w,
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
                                fontSize: tablet.value ? 18.sp : 14.sp,
                                color: AppColor.black,
                                fontWeight: FontWeight.w400,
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
                            CountryPciker(
                              context,
                              selectedCountry: _formValue.value.country,
                              focusNode: _countryFocus,
                              onCountrySelected: (country) {
                                _formValue.value.country = country;
                                _formValue.notifyListeners();
                              },
                            ).showCountryPicker();
                          },
                          child: Container(
                            height: tablet.value ? 52.h : 47.h,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadiusDirectional.circular(15.w),
                              border: Border.all(color: Color(0xffE8E6EA)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
                              child: ReusableText(
                                text: _formValue.value.country ?? 'Country',
                                fontSize: tablet.value ? 18.sp : 14.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                                color: _formValue.value.country != null ? Color(0xff000000) : Color(0xff8C8C8C),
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
                      textFormFiledHeight: tablet.value ? 97.h : 87.h,
                      boderRadius: 12.r,
                      inputType: TextInputType.text,
                      isLabelExcluded: true,
                      excludedLabelText: "Address",
                      excludedLabelStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      isRequired: false,
                      hintText: 'Address',
                      hintStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 14.sp,
                      ),
                      focusNode: _addressFocus,
                      controller: fields.addressController,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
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
                        borderRadius: BorderRadius.circular(12.r),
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
                        fontSize: tablet.value ? 18.sp : 14.sp,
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
                        padding: EdgeInsets.zero,
                        itemCount: quickOrderCustomerList.length,
                        itemBuilder: (BuildContext context, int gridIndex) {
                          return InkWell(
                            child: Stack(
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    if (cameraImage.value[gridIndex].image == 'No' ||
                                        cameraImage.value[gridIndex].image.trim().isEmpty) {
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
                                        context,
                                        path: cameraImage.value[gridIndex].image,
                                        imageType: cameraImage.value[gridIndex].isNetwork == true
                                            ? ReusableImageType.Network
                                            : ReusableImageType.File,
                                      );
                                    }
                                  },
                                  child: Container(
                                      width: tablet.value ? 177.w : 103.w,
                                      height: tablet.value ? 250.h : 202.h,
                                      decoration: BoxDecoration(
                                        color: Color(0xffEDEDED),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(15.r),
                                        ),
                                      ),
                                      child: Center(
                                        child: ValueListenableBuilder(
                                          valueListenable: cameraImage,
                                          builder: (context, value, child) {
                                            return cameraImage.value[gridIndex].image == 'No' ||
                                                    cameraImage.value[gridIndex].image.trim().isEmpty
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
                                cameraImage.value[gridIndex].image != 'No' &&
                                        cameraImage.value[gridIndex].image.trim().isNotEmpty
                                    ? Positioned(
                                        top: tablet.value ? 2.w : 2.w,
                                        right: tablet.value ? 12.h : 6.h,
                                        child: ReusableCloseIcon(
                                          size: tablet.value ? 28.sp : 20.sp,
                                          onTap: () async {
                                            if (cameraImage.value[gridIndex].image != 'No') {
                                              _customerImageDelete(gridIndex);
                                            }
                                          },
                                        ))
                                    : SizedBox.shrink()
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                      height: 25.h,
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.5,
                          crossAxisSpacing: 10.w,
                          mainAxisSpacing: 10.h,
                        ),
                        padding: EdgeInsets.zero,
                        itemCount: quickOrderCustomerList.length,
                        itemBuilder: (BuildContext context, int gridIndex) {
                          return SizedBox(
                            width: double.maxFinite,
                            child: ReusableText(
                              fontSize: tablet.value ? 18.sp : 14.sp,
                              text: quickOrderCustomerList[gridIndex].title,
                              textAlign: TextAlign.center,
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
                        width: tablet.value ? 197.w : 161.w,
                        hight: tablet.value ? 56.w : 52.w,
                        isLoading: state is QuickOrderLoadingState,
                        borderRadius: 15,
                        loadingColorRightDot: AppColor.white,
                        loadingColorLeftDot: AppColor.white,
                        text: 'Save',
                        fontSize: tablet.value ? 20.sp : 18.sp,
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
