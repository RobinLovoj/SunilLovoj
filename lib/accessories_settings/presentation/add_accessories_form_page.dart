// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_bloc.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_event.dart';
import 'package:lovoj/accessories_settings/bloc/setup_accessories_state.dart';
import 'package:lovoj/accessories_settings/model/accessories_setup_gallary.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AddAccessoriesFormPage extends HookWidget with ValidationMixin {
  AddAccessoriesFormPage({required this.details});
  final FoundAccessory? details;

  @override
  Widget build(BuildContext context) {
    var _image = useState<List<String>>([]);
    var _isNetwork = useState<bool>(false);
    final _productNameController = useTextEditingController();
    final _productIdController = useTextEditingController();
    final _productPriceController = useTextEditingController();
    final _quanityController = useTextEditingController();
    final _sacCodeController = useTextEditingController();
    final _descriptionController = useTextEditingController();
    var _gender = useState<String>('Men');
    final _formKey = useFormKey();
    final tablet = useListenable(isTablet);
    useEffect(() {
      if (details != null) {
        _image.value = details?.readymadeAccessoriesImage ?? [];
        _isNetwork.value = true;
        _productNameController.text = details?.productName ?? '';
        _productIdController.text = details?.accessoriesNumber ?? '';
        _productPriceController.text = (details?.accessoriesPrice ?? '').toString();
        _quanityController.text = (details?.quantity ?? '').toString();
        _sacCodeController.text = details?.hsnSacCode ?? '';
        _descriptionController.text = details?.productDescription ?? '';
        _gender.value = details?.gender ?? 'Men';
      }
      return () {};
    }, const []);

    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: details != null ? "Update Accessories" : "Add Accessories",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Colors.black,
            fontFamily: AppFont.manrope,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(
          onPress: () {
            BlocProvider.of<AccessoriesSetupBloc>(context).add(AccessoriesSetupGallaryEvent(
                storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!, page: 1));
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRouteName.defaultRoute);
            }
          },
        ),
        actions: [
          GestureDetector(
            child: Container(
              width: tablet.value ? 20.w : 16.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 18.w,
          ),
          GestureDetector(
            child: Container(
              width: tablet.value ? 20.w : 16.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        primary: true,
        child: BlocConsumer<AccessoriesSetupBloc, AccessoriesSetupState>(
          listener: (context, state) {},
          builder: (context, state) => Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 20.h,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReusableTextField(
                    isLabelExcluded: true,
                    validator: (p0) => isEmptyText(text: p0),
                    controller: _productNameController,
                    excludedLabelText: 'Product Name',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'Enter Product Name',
                    hintStyle: TextStyle(
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableText(
                    text: "Product Image ",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    color: Colors.black,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(
                    height: tablet.value ? 16.h : 10.h,
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: double.maxFinite,
                        height: tablet.value ? 297.h : 246.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6.w),
                            border: Border.all(width: 0.8.w, color: Colors.black.withValues(alpha: 0.3))),
                        child: _image.value.isEmpty
                            ? GestureDetector(
                                onTap: () {
                                  ReusableImagePicker().imagePicker(context: context).then((file) {
                                    if (file != null) {
                                      _image.value.add(file);
                                      _image.notifyListeners();
                                    }
                                  });
                                },
                                child: Center(
                                  child: ReusableSvg(
                                    imageName: SvgImages.camera,
                                    width: 72.w,
                                    height: 72.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(6.w),
                                child: ReusableImage(
                                  imagePath: _image.value.first,
                                  imageUrl: _image.value.first,
                                  reusableImageType:
                                      (_image.value.first.startsWith('http') || _image.value.first.startsWith('https'))
                                          ? ReusableImageType.Network
                                          : ReusableImageType.File,
                                  boxFit: BoxFit.cover,
                                  width: 360.w,
                                  height: tablet.value ? 297.h : 246.h,
                                ),
                              ),
                      ),
                      _image.value.isNotEmpty
                          ? Positioned(
                              top: 5,
                              right: 5,
                              child: ReusableCloseIcon(
                                onTap: () {
                                  _image.value.removeAt(0);
                                  _image.notifyListeners();
                                },
                              ),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
                  SizedBox(
                    height: _image.value.isEmpty ? 0 : 10.h,
                  ),
                  _image.value.isNotEmpty && _image.value.first.isNotEmpty
                      ? SizedBox(
                          height: tablet.value ? 120.h : 100.h,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            reverse: true,
                            physics: ClampingScrollPhysics(),
                            child: Row(
                              children: [
                                _image.value.length > 1
                                    ? ListView.separated(
                                        scrollDirection: Axis.horizontal,
                                        addRepaintBoundaries: true,
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          int finalIndex = index + 1;
                                          return Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Stack(
                                                children: [
                                                  ClipRRect(
                                                    borderRadius: BorderRadius.circular(6.w),
                                                    child: ReusableImage(
                                                      imagePath: _image.value[finalIndex],
                                                      imageUrl: _image.value[finalIndex],
                                                      reusableImageType: (_image.value[finalIndex].startsWith('http') ||
                                                              _image.value[finalIndex].startsWith('https'))
                                                          ? ReusableImageType.Network
                                                          : ReusableImageType.File,
                                                      boxFit: BoxFit.cover,
                                                      width: 80.w,
                                                      height: 80.h,
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 5,
                                                    right: 5,
                                                    child: ReusableCloseIcon(
                                                      onTap: () {
                                                        _image.value.removeAt(finalIndex);
                                                        _image.notifyListeners();
                                                      },
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                        separatorBuilder: (context, index) => SizedBox(
                                          width: 10.w,
                                        ),
                                        padding: EdgeInsets.zero,
                                        itemCount: _image.value.length - 1,
                                      )
                                    : SizedBox.shrink(),
                                SizedBox(
                                  width: _image.value.length > 1 && _image.value.length < 5 ? 10.w : 0,
                                ),
                                _image.value.length < 5
                                    ? Container(
                                        width: 80.w,
                                        height: 80.h,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(6.w),
                                            border:
                                                Border.all(width: 0.8.w, color: Colors.black.withValues(alpha: 0.3))),
                                        child: GestureDetector(
                                          onTap: () {
                                            ReusableImagePicker().imagePicker(context: context).then((file) {
                                              if (file != null) {
                                                _image.value.add(file);
                                                _image.notifyListeners();
                                              }
                                            });
                                          },
                                          child: Center(
                                            child: ReusableSvg(
                                              imageName: SvgImages.camera,
                                              width: 46.w,
                                              height: 46.h,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      )
                                    : SizedBox.shrink(),
                              ],
                            ),
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    validator: (p0) => isEmptyText(text: p0),
                    validationType: TextFormFieldInputValidationType.Number,
                    controller: _productPriceController,
                    keyboard: TextInputType.numberWithOptions(decimal: true),
                    excludedLabelText: 'Product Price',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'Enter Product Price',
                    hintStyle: TextStyle(
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    validator: (p0) => isEmptyText(text: p0),
                    controller: _productIdController,
                    excludedLabelText: 'Product Number',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'Enter Product Number',
                    hintStyle: TextStyle(
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    validator: (p0) => isEmptyText(text: p0),
                    validationType: TextFormFieldInputValidationType.Number,
                    controller: _quanityController,
                    keyboard: TextInputType.number,
                    excludedLabelText: 'Enter Quantity',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'Enter Product Quantity',
                    hintStyle: TextStyle(
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableText(
                      text: "Gender",
                      textStyle: TextStyle(
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      )),
                  SizedBox(
                    height: 10.h,
                  ),
                  PopOverDropDown(
                    height: 50.h,
                    itemHeight: 55.h,
                    itemMenuWidth: 340.w,
                    hintText: 'Select Gender',
                    hintTextStyle: TextStyle(
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    borderDecoration: BoxDecoration(
                      border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                      borderRadius: BorderRadiusDirectional.circular(8.w),
                    ),
                    items: <String>[
                      'Men',
                      'Women',
                      'Both',
                    ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                    selectedColor: AppColor.pinkButton,
                    selectedTextColor: Colors.white,
                    value: _gender.value,
                    onChange: (value) {
                      _gender.value = value;
                      _gender.notifyListeners();
                    },
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    isLabelExcluded: true,
                    // validator: (p0) => isEmptyText(text: p0),
                    controller: _sacCodeController,
                    excludedLabelText: 'HSN/SAC Code',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'HSN/SAC Code',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableTextField(
                    maxLine: 5,
                    isLabelExcluded: true,
                    // validator: (p0) => isEmptyText(text: p0),
                    controller: _descriptionController,
                    excludedLabelText: 'Product Description',
                    excludedLabelStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    boderRadius: 6.w,
                    hintText: 'Description',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: Color(0xff747474),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                    focusedBorderColor: AppColor.pinkButton,
                    color: Colors.black.withValues(alpha: 0.3),
                    onChanged: (value) {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    width: double.maxFinite,
                    alignment: Alignment.center,
                    child: ReusableButton(
                      loadingColorLeftDot: AppColor.white,
                      loadingColorRightDot: AppColor.white,
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        if (_productNameController.text.trim().length == 0) {
                          ReusableSnackbar(message: "Product Name is Required", isDefault: false, isError: true)
                              .showSnackMessage();
                          return;
                        }
                        if (_image.value.length == 0) {
                          ReusableSnackbar(message: "Product Images is Required", isDefault: false, isError: true)
                              .showSnackMessage();
                          return;
                        }
                        if (_productPriceController.text.trim().length == 0) {
                          ReusableSnackbar(message: "Product Price is Required", isDefault: false, isError: true)
                              .showSnackMessage();
                          return;
                        }
                        if (_productIdController.text.trim().length == 0) {
                          ReusableSnackbar(message: "Product Number is Required", isDefault: false, isError: true)
                              .showSnackMessage();
                          return;
                        }
                        if (_quanityController.text.trim().length == 0) {
                          ReusableSnackbar(message: "Product Quantity is Required", isDefault: false, isError: true)
                              .showSnackMessage();
                          return;
                        }

                        BlocProvider.of<AccessoriesSetupBloc>(context).add(
                          AccessoriesSetupAddEvent(
                            context: context,
                            gender: _gender.value,
                            productName: _productNameController.text,
                            productNumber: _productIdController.text,
                            productPrice: _productPriceController.text,
                            productImage: _image.value,
                            quantity: _quanityController.text,
                            sacCode: _sacCodeController.text,
                            description: _descriptionController.text,
                            isUpdate: details != null && (details?.id?.isNotEmpty ?? false),
                            id: details?.id ?? '',
                          ),
                        );
                      },
                      isLoading: state is AccessoriesSetupLoadingState,
                      width: tablet.value ? 210.w : 137.w,
                      text: 'Submit',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}
