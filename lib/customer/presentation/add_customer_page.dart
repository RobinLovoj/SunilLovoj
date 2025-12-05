import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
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
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_contact_picker/contact_picker.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/customer/bloc/customer_bloc.dart';
import 'package:lovoj/customer/bloc/customer_event.dart';
import 'package:lovoj/customer/bloc/customer_state.dart';
import 'package:lovoj/customer/mock_data/mock_data.dart';
import 'package:lovoj/customer/model/add_user_form_model.dart';
import 'package:lovoj/fabric_module_quick_order/presentation/fabric_quick_order_customer/fabric_quick_order_customer_page.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/widget/country_picker.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:permission_handler/permission_handler.dart';

class CustomerAddPage extends HookWidget with ValidationMixin {
  CustomerAddPage({super.key, this.isEdit = "false", this.number = ""});
  final String isEdit;
  final String number;

  @override
  Widget build(BuildContext context) {
    final _bloc = useMemoized(() => sl<CustomerBloc>());
    var _hideForm = useState<bool>(false);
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

    void _submitForm(BuildContext context) {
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

      _bloc.add(
        CustomerAddEvent(
          form: _formValue.value,
          id: _customerId.value,
          isUpdate: (isEdit.contains("true") || number.trim().isNotEmpty) ? true : false,
          context: context,
          customerFront: cameraImage.value[0].isNetwork == false ? cameraImage.value[0].image : null,
          customerBack: cameraImage.value[1].isNetwork == false ? cameraImage.value[1].image : null,
          customerSide: cameraImage.value[2].isNetwork == false ? cameraImage.value[2].image : null,
          callBack: () {
            if (isEdit.contains("true") == false) {
              _bloc
                  .add(CustomerListEvent(page: 1, storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
            }
            GoRouter.of(context).pop();
          },
        ),
      );
    }

    useEffect(() {
      _formValue.value.gender = 'Male';
      _formValue.value.country = 'India';
      debugPrint("IsEdit --> ${isEdit}, number --> ${number}");
      if (isEdit.contains("true")) {
        _bloc.add(CustomerSearchEvent(
            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, query: number, context: context));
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
                            fontSize: 16.sp,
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
                              fontSize: 16.sp,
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
          text: isEdit.contains("true") ? 'Edit Customer' : 'Add Customer',
          fontFamily: AppFont.poppins,
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
        leading: ReusablebackButton(
          onPress: () {
            if (isEdit.contains("true") == false) {
              //  Load new Cusotmers
              BlocProvider.of<CustomerBloc>(context)
                  .add(CustomerListEvent(page: 1, storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!));
            }
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRouteName.defaultRoute);
            }
          },
        ),
      ),
      body: BlocConsumer<CustomerBloc, CustomerState>(
        bloc: _bloc,
        listener: (context, state) {
          if (state is CustomerEditState) {
            if (state.customer?.success == true) {
              debugPrint("Found Cutomer Details");
              _formValue.value.mobileNumber = state.customer?.customer![0].phoneNumber;
              _formValue.value.mobileController?.text = state.customer?.customer![0].phoneNumber ?? "";
              _formValue.value.customerName = state.customer?.customer![0].customerName;
              _formValue.value.customernameController?.text = state.customer?.customer![0].customerName ?? "";
              _formValue.value.email = state.customer?.customer![0].email;
              _formValue.value.emailController?.text = state.customer?.customer![0].email ?? "";
              _formValue.value.alternateNumber = state.customer?.customer![0].alternatePhoneNumber;
              _formValue.value.alternateNumberController?.text =
                  state.customer?.customer![0].alternatePhoneNumber ?? "";
              _formValue.value.gender = state.customer?.customer![0].gender;
              _formValue.value.country = state.customer?.customer![0].country;
              _formValue.value.countryController?.text = state.customer?.customer![0].country ?? "";
              _formValue.value.address = state.customer?.customer![0].address;
              _formValue.value.addressController?.text = state.customer?.customer![0].address ?? "";

              if (state.customer?.customer![0].customerFront != null) {
                cameraImage.value[0] =
                    (CameraImage(image: state.customer?.customer![0].customerFront ?? "", isNetwork: true));
                cameraImage.notifyListeners();
              }
              if (state.customer?.customer![0].customerSide != null) {
                cameraImage.value[1] =
                    (CameraImage(image: state.customer?.customer![0].customerSide ?? "", isNetwork: true));
                cameraImage.notifyListeners();
              }
              if (state.customer?.customer![0].customerBack != null) {
                cameraImage.value[2] =
                    (CameraImage(image: state.customer?.customer![0].customerBack ?? "", isNetwork: true));
                cameraImage.notifyListeners();
              }

              if (state.customer!.customer![0].dateOfBirth != null) {
                _formValue.value.dob = state.customer!.customer![0].dateOfBirth;
                _formValue.value.dobController?.text = state.customer!.customer![0].dateOfBirth ?? '';
              }
              _customerId.value = state.customer!.customer![0].id;
              _customerId.notifyListeners();
              _formValue.notifyListeners();
            } else {
              _hideForm.value = true;
              _hideForm.notifyListeners();
            }
          }
        },
        builder: (context, state) => SingleChildScrollView(
          child: state is CustomerLoadingState
              ? Center(
                  child: ReusableCircularProgress.circularProgressIndicator(),
                )
              : !_hideForm.value
                  ? Container(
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
                              ReusableTextField(
                                validator: (p0) => validateMobile(p0),
                                isLabelExcluded: true,
                                excludedLabelText: "Mobile Number",
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                isRequired: true,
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

                                                  _formValue.value.mobileNumber = selectedContact['number'] ?? '';
                                                  _formValue.value.mobileController?.text =
                                                      selectedContact['number'] ?? '';
                                                  _formValue.value.customerName = selectedContact['name'] ?? '';

                                                  _formValue.value.customernameController?.text =
                                                      selectedContact['name'] ?? '';
                                                  _formValue.value.email = selectedContact['email'] ?? '';
                                                  _formValue.value.emailController?.text =
                                                      selectedContact['email'] ?? '';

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
                                      ],
                                    ),
                                  ),
                                ),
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
                                validator: (p0) {
                                  if (p0 != null && p0.isNotEmpty) {
                                    return isEmailValid(email: p0);
                                  }
                                  return isEmailValid(email: p0);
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
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.w),
                                  borderSide: BorderSide(
                                    width: 1.w,
                                    color: Color(0xffe8e6ea),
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
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                isRequired: true,
                                hintText: 'Customer name',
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
                                validationType: TextFormFieldInputValidationType.MobileNumber,
                                boderRadius: 15.w,
                                isLabelExcluded: true,
                                excludedLabelText: "Alternate Number",
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                isRequired: false,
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
                                itemHeight: 54.w,
                                isLabelExcluded: true,
                                excludedLabelText: "Gender",
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                ),
                                isRequired: true,
                                itemMenuWidth: 340.w,
                                hintText: 'Gender',
                                hintTextStyle: TextStyle(
                                  fontSize: 14.sp,
                                  color: Color(0xff747474),
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                ),
                                items: <String>[
                                  'Male',
                                  'Female',
                                  'Both',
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
                                excludedLabelText: "Date of Birth (D.O.B)",
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                ),
                                isRequired: false,
                                initialDate: _formValue.value.dobController != null &&
                                        _formValue.value.dobController!.text.isNotEmpty
                                    ? DateTime.parse(_formValue.value.dobController!.text)
                                    : DateTime.now().subtract(Duration(days: 365 * 1)),
                                controller: _formValue.value.dobController,
                                dateFormat: 'dd-MM-yyyy',
                                onDateChange: (date) {
                                  _formValue.value.dobController?.text = date;
                                  _formValue.value.dob = date;
                                  _formValue.notifyListeners();
                                },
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
                                          fontSize: tablet.value ? ScreenUtil().setSp(16) : ScreenUtil().setSp(14),
                                          color: AppColor.black,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: AppFont.poppins,
                                        ),
                                      ),
                                      ReusableText(
                                        text: "*",
                                        textStyle: TextStyle(
                                          fontSize: ScreenUtil().setSp(14),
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
                                      height: 58.h,
                                      width: tablet.value ? double.maxFinite : 342.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadiusDirectional.circular(15.w),
                                        border: Border.all(color: Color(0xffE8E6EA)),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
                                        child: ReusableText(
                                          text: _formValue.value.country ?? 'Country',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: AppFont.poppins,
                                          color:
                                              _formValue.value.country != null ? Color(0xff000000) : Color(0xff8C8C8C),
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
                                boderRadius: 15.w,
                                inputType: TextInputType.text,
                                isLabelExcluded: true,
                                excludedLabelText: "Address",
                                excludedLabelStyle: TextStyle(
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                isRequired: false,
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
                              Row(
                                children: [
                                  ReusableText(
                                    text: "Customer Photos",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    textStyle: TextStyle(
                                      fontSize: tablet.value ? ScreenUtil().setSp(16) : ScreenUtil().setSp(14),
                                      color: AppColor.black,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppFont.poppins,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              SizedBox(
                                height: 220.h,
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
                                      child: Stack(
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
                                                  context,
                                                  path: cameraImage.value[gridIndex].image,
                                                  imageType: ReusableImageType.Network,
                                                );
                                              }
                                            },
                                            child: Container(
                                                height: 212.h,
                                                width: tablet.value ? 175.w : 103.w,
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
                                                      return cameraImage.value[gridIndex].image == 'No'
                                                          ? SvgPicture.asset(SvgImages.defaultUploadImage,
                                                              fit: BoxFit.none)
                                                          : ReusableImage(
                                                              reusableImageType: cameraImage.value[gridIndex].isNetwork
                                                                  ? ReusableImageType.Network
                                                                  : ReusableImageType.File,
                                                              imagePath: cameraImage.value[gridIndex].image,
                                                              imageUrl: cameraImage.value[gridIndex].image,
                                                              width: 103.w,
                                                              height: 202.h,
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
                                    mainAxisSpacing: 0.h,
                                  ),
                                  itemCount: quickOrderCustomerList.length,
                                  itemBuilder: (BuildContext context, int gridIndex) {
                                    return SizedBox(
                                      width: double.maxFinite,
                                      child: ReusableText(
                                        text: quickOrderCustomerList[gridIndex].title,
                                        textAlign: TextAlign.center,
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        fontWeight: FontWeight.w500,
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
                                  hight: 52.w,
                                  isLoading: state is CustomerSavingState,
                                  borderRadius: 15,
                                  loadingColorRightDot: AppColor.white,
                                  loadingColorLeftDot: AppColor.white,
                                  text: (isEdit.contains("true") || number.trim().isNotEmpty) ? 'Save' : 'Submit',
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
                    )
                  : Center(
                      child: ReusableText(
                        text: "No User Found",
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
        ),
      ),
    );
  }
}
