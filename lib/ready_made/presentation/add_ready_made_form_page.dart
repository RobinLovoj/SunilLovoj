// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/ready_made/bloc/ready_made_bloc.dart';
import 'package:lovoj/ready_made/bloc/ready_made_event.dart';
import 'package:lovoj/ready_made/bloc/ready_made_state.dart';
import 'package:lovoj/ready_made/mock_data/readymade_dropdowns_list_page.dart';
import 'package:lovoj/ready_made/model/ready_made_gallary.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReadyMadeFormPage extends HookWidget with ValidationMixin {
  ReadyMadeFormPage({required this.details});
  final ReadymadeProduct? details;

  @override
  Widget build(BuildContext context) {
    var _selectedSizes = useState<List<ReadyMadeSizeMap>>([
      ReadyMadeSizeMap(sizeName: 'xs', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 's', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 'm', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 'l', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 'xl', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 'xxl', sizeQuantity: ''),
      ReadyMadeSizeMap(sizeName: 'xxxl', sizeQuantity: ''),
    ]);
    var _image = useState<List<String>>([]);
    final _productNameController = useTextEditingController();
    final _productIdController = useTextEditingController();
    final _productPriceController = useTextEditingController();
    final _productDiscountController = useTextEditingController();
    final _sacCodeController = useTextEditingController();
    final _descriptionController = useTextEditingController();
    // final _prpductColorController = useTextEditingController();

    var _gender = useState<String?>('Men');
    var _colors = useState<String?>('');
    var _fabric = useState<String?>('');
    var _category = useState<String?>('');
    final _formKey = useFormKey();
    // var _productCategory = useState<String>('Formals Bespoke');
    final tablet = useListenable(isTablet);
    useEffect(() {
      if (details != null) {
        _productNameController.text = details!.productName ?? '';
        _productIdController.text = details!.productNumber ?? '';
        _productPriceController.text = details!.productPrice ?? '';
        _productDiscountController.text = details!.productDiscount ?? '';
        _sacCodeController.text = details!.hsnSacCode ?? '';
        _descriptionController.text = details!.productDescription ?? '';

        // _prpductColorController.text = (details!.productColor != null && details!.productColor!.isNotEmpty) ? (details?.productColor!.join(",") ?? '') : '';
        _gender.value = details?.gender;
        _image.value = details?.readymadeProductImage ?? [];
        _selectedSizes.value = [
          ReadyMadeSizeMap(sizeName: 'xs', sizeQuantity: (details?.size![0].xs ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 's', sizeQuantity: (details?.size![0].s ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 'm', sizeQuantity: (details?.size![0].m ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 'l', sizeQuantity: (details?.size![0].l ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 'xl', sizeQuantity: (details?.size![0].xl ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 'xxl', sizeQuantity: (details?.size![0].xxl ?? '').toString()),
          ReadyMadeSizeMap(sizeName: 'xxxl', sizeQuantity: (details?.size![0].xxxl ?? '').toString()),
        ];
      }
      return () {};
    }, []);
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: details != null ? "Update Ready Made" : "Add Ready Made",
          textStyle: TextStyle(
            fontSize: tablet.value ? 18.sp : 16.sp,
            color: Colors.black,
            fontFamily: AppFont.manrope,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.none,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
          child: BlocConsumer<ReadyMadeBloc, ReadyMadeState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SingleChildScrollView(
            primary: true,
            child: Container(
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
                      excludedLabelText: 'Product Name',
                      controller: _productNameController,
                      excludedLabelStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 6.w,
                      hintText: 'Enter Product Name',
                      hintColor: Color(0xff747474),
                      focusedBorderColor: AppColor.pinkButton,
                      color: Colors.black.withValues(alpha: 0.3),
                      onChanged: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                      text: "Product Image",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      fontSize: 16.sp,
                      color: Colors.black,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: double.maxFinite,
                          height: 246.h,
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
                                    reusableImageType: (_image.value.first.startsWith('http') ||
                                            _image.value.first.startsWith('https'))
                                        ? ReusableImageType.Network
                                        : ReusableImageType.File,
                                    boxFit: BoxFit.cover,
                                    width: double.maxFinite,
                                    height: 246.h,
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
                            height: 100.h,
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
                                                        reusableImageType:
                                                            (_image.value[finalIndex].startsWith('http') ||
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
                      controller: _productPriceController,
                      excludedLabelText: 'Product Price',
                      validationType: TextFormFieldInputValidationType.Number,
                      keyboard: TextInputType.numberWithOptions(decimal: true),
                      excludedLabelStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 6.w,
                      hintText: 'Enter Product Price',
                      hintColor: Color(0xff747474),
                      focusedBorderColor: AppColor.pinkButton,
                      color: Colors.black.withValues(alpha: 0.3),
                      onChanged: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      // validator: (p0) => isEmptyText(text: p0),
                      controller: _productDiscountController,
                      validationType: TextFormFieldInputValidationType.Number,
                      keyboard: TextInputType.numberWithOptions(decimal: true),
                      excludedLabelText: 'Product Discount',
                      excludedLabelStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 6.w,
                      hintText: 'Enter Product Discount',
                      hintColor: Color(0xff747474),
                      focusedBorderColor: AppColor.pinkButton,
                      color: Colors.black.withValues(alpha: 0.3),
                      onChanged: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                        text: "Select Gender",
                        textStyle: TextStyle(
                          fontSize: 16.sp,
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
                        fontSize: 14.sp,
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
                      value: _gender.value ?? '',
                      onChange: (value) {
                        _gender.value = value;
                        _gender.notifyListeners();
                      },
                    ),

                    // ReusableTextField(
                    //   isLabelExcluded: true,
                    //   validator: (p0) => isEmptyText(text: p0),
                    //   controller: _productIdController,
                    //   excludedLabelText: 'Product Number',
                    //   excludedLabelStyle: TextStyle(
                    //     fontSize: 16.sp,
                    //     color: Colors.black,
                    //     fontFamily: AppFont.poppins,
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    //   boderRadius: 6.w,
                    //   hintText: 'Enter Product Number',
                    //   hintColor: Color(0xff747474),
                    //   focusedBorderColor: AppColor.pinkButton,
                    //   color: Colors.black.withValues(alpha: 0.3),
                    //   onChanged: (value) {},
                    // ),

                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: 'HSN/SAC Code',
                      // validator: (p0) => isEmptyText(text: p0),
                      controller: _sacCodeController,
                      excludedLabelStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 6.w,
                      hintText: 'HSN/SAC Code',
                      hintColor: Color(0xff747474),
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
                        fontSize: 16.sp,
                        color: Colors.black,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                      boderRadius: 6.w,
                      hintText: 'Description',
                      hintColor: Color(0xff747474),
                      focusedBorderColor: AppColor.pinkButton,
                      color: Colors.black.withValues(alpha: 0.3),
                      onChanged: (value) {},
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: ReusableText(
                                  text: "Size",
                                  textStyle: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.black,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: ReusableText(
                                text: "Enter Quantity",
                                textStyle: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.black,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return HookBuilder(builder: (context) {
                              final _quanityController =
                                  useTextEditingController(text: _selectedSizes.value[index].sizeQuantity);
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Center(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xffDDDDDD),
                                            width: 1.w,
                                          ),
                                          borderRadius: BorderRadius.all(Radius.circular(30)),
                                          color: _selectedSizes.value[index].sizeQuantity.isNotEmpty
                                              ? AppColor.pinkButton
                                              : Colors.white,
                                        ),
                                        width: 40.w,
                                        height: 40.w,
                                        child: Center(
                                          child: GestureDetector(
                                            child: ReusableText(
                                              text: _selectedSizes.value[index].sizeName.toUpperCase(),
                                              textStyle: TextStyle(
                                                  color: _selectedSizes.value[index].sizeQuantity.isNotEmpty
                                                      ? Colors.white
                                                      : Color(0xff888888),
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600),
                                              fontFamily: AppFont.poppins,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: EdgeInsets.only(right: 20.w),
                                      child: ReusableTextField(
                                        isLabelExcluded: false,
                                        controller: _quanityController,
                                        validationType: TextFormFieldInputValidationType.MobileNumber,
                                        keyboard: TextInputType.number,
                                        boderRadius: 6.w,
                                        hintText: 'Quantity',
                                        hintColor: Color(0xff747474),
                                        focusedBorderColor: AppColor.pinkButton,
                                        color: Colors.black.withValues(alpha: 0.3),
                                        onChanged: (value) {
                                          _selectedSizes.value[index].sizeQuantity = value;
                                          _selectedSizes.notifyListeners();
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            });
                          },
                          separatorBuilder: (context, index) => SizedBox(
                            height: 10.h,
                          ),
                          itemCount: _selectedSizes.value.length,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                        text: "Select Category",
                        textStyle: TextStyle(
                          fontSize: 16.sp,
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
                      itemMenuHeight: 510.h,
                      hintText: 'Select Category',
                      hintTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      borderDecoration: BoxDecoration(
                        border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                        borderRadius: BorderRadiusDirectional.circular(8.w),
                      ),
                      items: categoryList.map((category) {
                        return PopOverMenuItem(value: category, title: category);
                      }).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: _category.value ?? '',
                      onChange: (value) {
                        _category.value = value;
                        _category.notifyListeners();
                      },
                    ),

                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                        text: "Select Fabric",
                        textStyle: TextStyle(
                          fontSize: 16.sp,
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
                      itemMenuHeight: 510.h,
                      hintText: 'Select Fabric',
                      hintTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      borderDecoration: BoxDecoration(
                        border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                        borderRadius: BorderRadiusDirectional.circular(8.w),
                      ),
                      items: fabricList.map((fabric) {
                        return PopOverMenuItem(value: fabric, title: fabric);
                      }).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: _fabric.value ?? '',
                      onChange: (value) {
                        _fabric.value = value;
                        _fabric.notifyListeners();
                      },
                    ),

                    SizedBox(
                      height: 20.h,
                    ),

                    // ReusableTextField(
                    //   isLabelExcluded: true,
                    //   // validator: (p0) => isEmptyText(text: p0),
                    //   controller: _prpductColorController,
                    //   excludedLabelText: 'Product Color',
                    //   excludedLabelStyle: TextStyle(
                    //     fontSize: 16.sp,
                    //     color: Colors.black,
                    //     fontFamily: AppFont.poppins,
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    //   boderRadius: 6.w,
                    //   hintText: 'Enter Product Color',
                    //   hintColor: Color(0xff747474),
                    //   focusedBorderColor: AppColor.pinkButton,
                    //   color: Colors.black.withValues(alpha: 0.3),
                    // ),
                    ReusableText(
                        text: "Select Colors",
                        textStyle: TextStyle(
                          fontSize: 16.sp,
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
                      itemMenuHeight: 450.h,
                      hintText: 'Select Color',
                      hintTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xff747474),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      borderDecoration: BoxDecoration(
                        border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                        borderRadius: BorderRadiusDirectional.circular(8.w),
                      ),
                      items: colorList.map((colorData) {
                        final colorName = colorData['name']!;
                        final colorHex = colorData['color']!;
                        return PopOverMenuItem(
                          prefix: Container(
                            margin: EdgeInsets.only(
                              right: 10.w,
                            ),
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                                color: Color(colorHex),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColor.greyText.withValues(alpha: 0.3))),
                          ),
                          value: colorName,
                          title: colorName,
                        );
                      }).toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      value: _colors.value ?? '',
                      onChange: (value) {
                        _colors.value = value;
                        _colors.notifyListeners();
                      },
                    ),

                    // PopOverDropDown(
                    //   height: 50.h,
                    //   itemHeight: 55.h,
                    //   itemMenuWidth: 340.w,
                    //   hintText: 'Select Color',
                    //   hintTextStyle: TextStyle(
                    //     fontSize: 14.sp,
                    //     color: Color(0xff747474),
                    //     fontWeight: FontWeight.w400,
                    //     fontFamily: AppFont.poppins,
                    //   ),
                    //   borderDecoration: BoxDecoration(
                    //     border: Border.all(color: Color(0xff000000).withValues(alpha: 0.3)),
                    //     borderRadius: BorderRadiusDirectional.circular(8.w),
                    //   ),
                    //   items: colorList.map((colorData) {
                    //     final colorName = colorData['name']!;
                    //     return PopOverMenuItem(
                    //       prefix: Icon(Icons.abc),
                    //       value: colorName,
                    //       title: colorName, // Pass the name of the color as a string
                    //     );
                    //   }).toList(),
                    //   selectedColor: AppColor.pinkButton,
                    //   selectedTextColor: Colors.white,
                    //   value: _colors.value ?? '',
                    //   onChange: (value) {
                    //     _colors.value = value;
                    //     _colors.notifyListeners();
                    //   },
                    // ),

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
                          // if (_productIdController.text.trim().length == 0) {
                          //   ReusableSnackbar(message: "Product Number is Required", isDefault: false, isError: true).showSnackMessage();
                          //   return;
                          // }
                          if (_selectedSizes.value.every((e) => e.sizeQuantity.trim().isEmpty)) {
                            ReusableSnackbar(
                                    message: "Product Size Quanity is Required", isDefault: false, isError: true)
                                .showSnackMessage();
                            return;
                          }
                          debugPrint('ForFabric: ${_fabric.value ?? 'No fabric selected'}');
                          debugPrint('ForCategory: ${_category.value ?? 'No category selected'}');

                          BlocProvider.of<ReadyMadeBloc>(context).add(
                            ReadyMadeAddEvent(
                              context: context,
                              gender: _gender.value ?? '',
                              productName: _productNameController.text,
                              productNumber: _productIdController.text,
                              productPrice: _productPriceController.text,
                              productImage: _image.value,
                              sacCode: _sacCodeController.text,
                              description: _descriptionController.text,
                              sizes: _selectedSizes.value,
                              isUpdate: details != null && (details?.id?.isNotEmpty ?? false),
                              id: details?.id ?? '',
                              location: context.read<GlobalDataCubit>().storeCity ?? '',
                              productColor: _colors.value ?? '',
                              // _prpductColorController.text,
                              productDiscount: _productDiscountController.text,
                              fabricUse: _fabric.value ?? '',
                              productCategory: _category.value ?? '',
                            ),
                          );
                        },
                        isLoading: state is ReadyMadeLoadingState,
                        width: 137.w,
                        text: 'Submit',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )),
    );
  }
}
