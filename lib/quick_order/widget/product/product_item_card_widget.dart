import 'dart:math' as MATH;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/product/product_item_box.dart';
import 'package:lovoj/quick_order/widget/product_delete_popup_widget.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ProductItemCard extends HookWidget with ValidationMixin {
  final Function(bool value) toggleSelf;
  final TextEditingController dashNumber;
  final OrderProduct currentItem;
  final SearchStyleCallback? onSearchTap;
  final Debounced debounce;
  final QuickOrderBloc customBloc;
  final QuickOrderState state;
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final Function(Map<String, dynamic> value) onFabricValueCahnges;
  final TextEditingController selfquanityController;
  final TextEditingController quanityController;
  final TextEditingController productNameController;
  final TextEditingController productMaterialController;

  const ProductItemCard({
    required this.toggleSelf,
    required this.dashNumber,
    required this.currentItem,
    this.onSearchTap,
    required this.debounce,
    required this.customBloc,
    required this.state,
    this.onDelete,
    this.onCopy,
    required this.onFabricValueCahnges,
    required this.selfquanityController,
    required this.quanityController,
    required this.productNameController,
    required this.productMaterialController,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    return Column(
      children: [
        Container(
          width: double.maxFinite,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 5,
                child: ReusableButton(
                  onPressed: () {
                    toggleSelf(true);
                    dashNumber.text = currentItem.fabDashNUmber ?? '';
                  },
                  isBoxDecoration: false,
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  elevation: WidgetStatePropertyAll(0),
                  hight: 52.w,
                  boderWidth: 1.w,
                  borderRadius: 16.r,
                  borderSideColor: currentItem.isSelf == false
                      ? Color(0xffABABAB)
                      : AppColor.pinkButton,
                  buttonBackgroundColor: currentItem.isSelf == true
                      ? Color(0xffF603D0)
                      : Color(0xffEDEDED),
                  text: "Store Fabric",
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                  boxShadowColor: AppColor.pinkButton.withAlpha(10),
                  fontSize: tablet.value ? 19.sp : 15.sp,
                  textColor: currentItem.isSelf == false
                      ? Color(0xff8D939C)
                      : Color(0xffFFFFFF),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 5,
                child: ReusableButton(
                  onPressed: () {
                    toggleSelf(false);
                    dashNumber.text =
                        "${context.read<GlobalDataCubit>().storeNumber}C${MATH.Random().nextInt(99999)}";
                  },
                  isBoxDecoration: false,
                  shadowColor: WidgetStatePropertyAll(Colors.transparent),
                  elevation: WidgetStatePropertyAll(0),
                  hight: 52.w,
                  boderWidth: 1.w,
                  borderRadius: 16.r,
                  boxShadowColor: AppColor.pinkButton.withAlpha(10),
                  borderSideColor: currentItem.isSelf == true
                      ? Color(0xffABABAB)
                      : AppColor.pinkButton,
                  buttonBackgroundColor: currentItem.isSelf == false
                      ? Color(0xffF603D0)
                      : Color(0xffEDEDED),
                  text: "Customer Fabric",
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFont.poppins,
                  fontSize: tablet.value ? 19.sp : 15.sp,
                  textColor: currentItem.isSelf == true
                      ? Color(0xff8D939C)
                      : Color(0xffFFFFFF),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23.r),
            border: Border.all(
              color: Color(0xffCBCBCB),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 11.w),
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Dash Number TextField - Takes Remaining Width
                      Expanded(
                        child: ReusableTextField(
                          textFormFiledHeight: tablet.value ? 58.h : 48.h,
                          color: Color(0xffE8E6EA),
                          fillColor: Colors.transparent,
                          controller: dashNumber,
                          boderRadius: 15.w,
                          enableBorderColor: Color(0xffe8e6ea),
                          focusedBorderColor: AppColor.pinkButton,
                          hintText: currentItem.isSelf == true
                              ? "Dash Number"
                              : "Custom Number",
                          hintStyle: TextStyle(
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w400,
                            fontSize: tablet.value ? 18.sp : 14.sp,
                            color: Color(0xff2C3A4B),
                          ),
                          textStyle: TextStyle(
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w400,
                            fontSize: tablet.value ? 18.sp : 14.sp,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: tablet.value ? 12.w : 8.w,
                              vertical: tablet.value ? 22.h : 12.h),
                          suffixIcon: currentItem.isSelf == true
                              ? InkWell(
                                  onTap: () async {
                                    Barcode? scanedData = await context
                                        .push(AppRouteName.qRCodePage);
                                    if (scanedData != null &&
                                        scanedData.rawValue != null &&
                                        scanedData.rawValue!.isNotEmpty) {
                                      if (scanedData.rawValue != null &&
                                          scanedData.rawValue!.isNotEmpty &&
                                          scanedData.rawValue?.split('/') !=
                                              null &&
                                          scanedData.rawValue!
                                              .split('/')
                                              .isNotEmpty) {
                                        Dio dio = new Dio();
                                        await dio
                                            .get(
                                                "${ApiUrls.baseUrl}/fabric/getFabricById/${scanedData.rawValue?.split('/').last}")
                                            .then((res) {
                                          if (res.data != null &&
                                              res.data['fabric'] != null) {
                                            if (onSearchTap != null) {
                                              onSearchTap!(res.data['fabric']
                                                  ['fabDashNumber']);
                                            }
                                          } else {
                                            ReusableSnackbar(
                                                    message: "No Fabric Found")
                                                .showSnackMessage();
                                          }
                                        }).catchError((e) {
                                          ReusableSnackbar(
                                                  message:
                                                      "Failed to get Fabric Details: $e",
                                                  isError: true,
                                                  isDefault: false)
                                              .showSnackMessage();

                                          debugPrint(
                                              "Failed to get Fabric Details: $e");
                                        });
                                      }
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(20.r),
                                  child: Icon(
                                    MaterialCommunityIcons.qrcode_scan,
                                    size: tablet.value ? 26.sp : 18.sp,
                                    color: AppColor.pinkButton,
                                  ),
                                )
                              : null,
                          onChanged: (value) {
                            if (!currentItem.isSelf) {
                              currentItem.fabDashNUmber = value;
                            }
                          },
                        ),
                      ),

                      SizedBox(width: 10.w),

                      // Icons Block
                      Wrap(
                        spacing: tablet.value ? 12.w : 6.w,
                        children: [
                          // 📷 Camera or Search Icon
                          ShrinkButton(
                            onPressed: () {
                              if (currentItem.isSelf == true) {
                                if (dashNumber.text.trim().isNotEmpty) {
                                  onSearchTap!(dashNumber.text);
                                }
                              } else {
                                ReusableImagePicker()
                                    .imagePicker(context: context)
                                    .then((imagePath) {
                                  if (imagePath != null) {
                                    customBloc.add(QuickOrderUploadImageEvent(
                                        isProduct: true, file: imagePath));
                                  }
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(13.w),
                              decoration: BoxDecoration(
                                border:
                                    Border.all(color: const Color(0xffE8E6EA)),
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              child: currentItem.isSelf
                                  ? ReusableSvg(
                                      imageName: SvgImages.search,
                                      width: tablet.value ? 28.w : 18.w,
                                      height: tablet.value ? 26.w : 18.w,
                                      fit: BoxFit.contain)
                                  : ReusableSvg(
                                      imageName: SvgImages.camera,
                                      width: tablet.value ? 28.w : 18.w,
                                      height: tablet.value ? 26.w : 18.w,
                                      fit: BoxFit.contain,
                                    ),
                            ),
                          ),

                          // 📋 Copy Icon
                          ShrinkButton(
                            onPressed: () {
                              onCopy!();
                            },
                            child: Container(
                              padding: EdgeInsets.all(14.w),
                              decoration: BoxDecoration(
                                border:
                                    Border.all(color: const Color(0xffE8E6EA)),
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              child: ReusableSvg(
                                imageName: SvgImages.copyIcon,
                                width: tablet.value ? 28.w : 18.w,
                                height: tablet.value ? 26.w : 18.w,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          // 🗑️ Delete Icon or Loading
                          ShrinkButton(
                            onPressed: () {
                              ProductDeletePopup(
                                context: context,
                                onDelete: () {
                                  if (state
                                      is! QuickOrderProductDeletingState) {
                                    onDelete?.call();
                                  }
                                },
                                title: "Delete Product",
                                description:
                                    "Are you sure you want to delete this product?",
                              ).deletePopup();
                            },
                            child: Container(
                              padding: EdgeInsets.all(14.w),
                              decoration: BoxDecoration(
                                border:
                                    Border.all(color: const Color(0xffE8E6EA)),
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              child: state is QuickOrderProductDeletingState
                                  ? ReusableCircularProgress
                                      .dotProgressIndicator(size: 20.w)
                                  : ReusableSvg(
                                      imageName: SvgImages.delete,
                                      width: tablet.value ? 28.w : 18.w,
                                      height: tablet.value ? 26.w : 18.w,
                                      fit: BoxFit.contain,
                                    ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                state is QuickOrderImageUploadingState
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColor.pinkButton,
                        ),
                      )
                    : (currentItem.isSelf == true &&
                                currentItem.fabricImage != null &&
                                currentItem.fabricImage!.isNotEmpty) ||
                            (currentItem.isSelf == false &&
                                currentItem.customerOwnFabricImage != null &&
                                currentItem.customerOwnFabricImage!.isNotEmpty)
                        ? Container(
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: ReusableImage(
                                    fullScreen: true,
                                    reusableImageType:
                                        ReusableImageType.Network,
                                    imageUrl: currentItem.isSelf
                                        ? currentItem.fabricImage
                                        : currentItem.customerOwnFabricImage,
                                    borderRadius: BorderRadius.circular(15.w),
                                    width: tablet.value ? 160.w : 120.w,
                                    height: tablet.value ? 147.h : 109.h,
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  flex: 5,
                                  child: currentItem.isSelf == true &&
                                          currentItem.fabricName != null &&
                                          currentItem.fabricName!.isNotEmpty
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text:
                                                  'Name: ${currentItem.fabricName ?? "??"}',
                                              fontSize:
                                                  tablet.value ? 18.sp : 14.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 3.h,
                                            ),
                                            ReusableText(
                                              text:
                                                  'Material: ${currentItem.fabricMaterial ?? "??"} ',
                                              fontSize:
                                                  tablet.value ? 18.sp : 14.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 3.h,
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Expanded(
                                                  flex: 5,
                                                  child: SizedBox(
                                                    child: ReusableText(
                                                      text: "Fabric Quantity",
                                                      maxLines: 2,
                                                      fontSize: tablet.value
                                                          ? 16.sp
                                                          : 14.sp,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 7,
                                                  child: ReusableTextField(
                                                    textFormFiledHeight: 47.h,
                                                    fillColor:
                                                        Colors.transparent,
                                                    controller: currentItem
                                                            .isSelf
                                                        ? selfquanityController
                                                        : quanityController,
                                                    validationType:
                                                        TextFormFieldInputValidationType
                                                            .Number,
                                                    inputType: TextInputType
                                                        .numberWithOptions(
                                                            decimal: true),
                                                    enableBorderColor: Colors
                                                        .black
                                                        .withAlpha(20),
                                                    disabledBorderColor: Colors
                                                        .black
                                                        .withAlpha(20),
                                                    focusedBorderColor: Colors
                                                        .black
                                                        .withAlpha(20),
                                                    textStyle: TextStyle(
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      color: Colors.black,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    maxLength: 6,
                                                    boderRadius: 12.w,
                                                    keyboard: TextInputType
                                                        .numberWithOptions(
                                                            decimal: true),
                                                    textAlign: TextAlign.center,
                                                    hintStyle: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                    onChanged: (value) {
                                                      debounce.run(() {
                                                        onFabricValueCahnges({
                                                          'fabricQuantity':
                                                              value
                                                        });
                                                      });
                                                    },
                                                    suffixIcon: FittedBox(
                                                      fit: BoxFit.fitHeight,
                                                      child: PopOverDropDown(
                                                        width: 52.w,
                                                        height: 47.h,
                                                        itemHeight: 40.h,
                                                        itemMenuWidth: 60.w,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    8.w),
                                                        items: <String>[
                                                          'Mtr',
                                                          'Yard'
                                                        ]
                                                            .map(
                                                              (e) =>
                                                                  PopOverMenuItem(
                                                                value: e,
                                                                title: e,
                                                              ),
                                                            )
                                                            .toList(),
                                                        selectedColor:
                                                            AppColor.pinkButton,
                                                        selectedTextColor:
                                                            Colors.white,
                                                        value: currentItem
                                                                .quanityType ??
                                                            '',
                                                        selectedTextStyle:
                                                            TextStyle(
                                                          fontSize: 12.sp,
                                                          color: Colors.black,
                                                          fontFamily:
                                                              AppFont.poppins,
                                                        ),
                                                        suffixIcon: Icon(
                                                          Icons
                                                              .arrow_forward_ios,
                                                          size: 12.sp,
                                                          color: AppColor
                                                              .pinkButton,
                                                        ),
                                                        onChange: (value) {
                                                          onFabricValueCahnges({
                                                            'quantityType':
                                                                value
                                                          });
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )
                                      : Column(
                                          children: [
                                            Container(
                                              child: TextFormField(
                                                textAlignVertical: tablet.value
                                                    ? TextAlignVertical.center
                                                    : TextAlignVertical.bottom,
                                                controller:
                                                    productNameController,
                                                showCursor: true,
                                                onChanged: (value) {
                                                  onFabricValueCahnges(
                                                      {'fabricName': value});
                                                },
                                                cursorColor:
                                                    AppColor.pinkAuthBackground,
                                                decoration: InputDecoration(
                                                  hintText: 'Enter Name',
                                                  hintStyle: TextStyle(
                                                    fontSize: tablet.value
                                                        ? 18.sp
                                                        : 14.sp,
                                                    fontFamily: AppFont.poppins,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                  prefixIcon: Container(
                                                    width: 70.w,
                                                    height: 10.h,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: ReusableText(
                                                      textAlign:
                                                          TextAlign.start,
                                                      text: "Name:",
                                                      fontSize: tablet.value
                                                          ? 18.sp
                                                          : 14.sp,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  enabledBorder:
                                                      InputBorder.none,
                                                  focusedBorder:
                                                      InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              child: TextFormField(
                                                textAlignVertical: tablet.value
                                                    ? TextAlignVertical.center
                                                    : TextAlignVertical.bottom,
                                                controller:
                                                    productMaterialController,
                                                showCursor: true,
                                                onChanged: (value) {
                                                  onFabricValueCahnges({
                                                    'fabricMaterial': value
                                                  });
                                                },
                                                cursorColor:
                                                    AppColor.pinkAuthBackground,
                                                decoration: InputDecoration(
                                                  hintText: 'Enter Material',
                                                  hintStyle: TextStyle(
                                                    fontSize: tablet.value
                                                        ? 18.sp
                                                        : 14.sp,
                                                    fontFamily: AppFont.poppins,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                  prefixIcon: Container(
                                                    width: tablet.value
                                                        ? 100.w
                                                        : 70.w,
                                                    height: 10.h,
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: ReusableText(
                                                      textAlign:
                                                          TextAlign.start,
                                                      text: "Material:",
                                                      fontSize: tablet.value
                                                          ? 18.sp
                                                          : 14.sp,
                                                      fontFamily:
                                                          AppFont.poppins,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  enabledBorder:
                                                      InputBorder.none,
                                                  focusedBorder:
                                                      InputBorder.none,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Expanded(
                                                    flex: 5,
                                                    child: SizedBox(
                                                      child: ReusableText(
                                                        text: "Fabric Quantity",
                                                        maxLines: 2,
                                                        fontSize: tablet.value
                                                            ? 18.sp
                                                            : 14.sp,
                                                        fontFamily:
                                                            AppFont.poppins,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 7,
                                                    child: ReusableTextField(
                                                      textFormFiledHeight: 47.h,
                                                      controller:
                                                          quanityController,
                                                      validator: (p0) =>
                                                          validateMobile(p0),
                                                      validationType:
                                                          TextFormFieldInputValidationType
                                                              .Number,
                                                      inputType: TextInputType
                                                          .numberWithOptions(
                                                              decimal: true),
                                                      enableBorderColor: Colors
                                                          .black
                                                          .withAlpha(20),
                                                      disabledBorderColor:
                                                          Colors.black
                                                              .withAlpha(20),
                                                      focusedBorderColor: Colors
                                                          .black
                                                          .withAlpha(20),
                                                      textStyle: TextStyle(
                                                        fontFamily:
                                                            AppFont.poppins,
                                                        color: Colors.black,
                                                        fontSize: tablet.value
                                                            ? 18.sp
                                                            : 14.sp,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                      maxLength: 6,
                                                      boderRadius: 12.r,
                                                      textAlign:
                                                          TextAlign.center,
                                                      hintStyle: TextStyle(
                                                        fontSize: tablet.value
                                                            ? 18.sp
                                                            : 14.sp,
                                                        fontFamily:
                                                            AppFont.poppins,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                      onChanged: (value) {
                                                        debounce.run(() {
                                                          onFabricValueCahnges({
                                                            'fabricQuantity':
                                                                value
                                                          });
                                                        });
                                                      },
                                                      suffixIcon: FittedBox(
                                                        fit: BoxFit.fitHeight,
                                                        child: PopOverDropDown(
                                                          width: tablet.value
                                                              ? 82.w
                                                              : 52.w,
                                                          height: 47.h,
                                                          itemHeight: 40.h,
                                                          itemMenuWidth: 60.w,
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      tablet.value
                                                                          ? 16.w
                                                                          : 8.w),
                                                          items: <String>[
                                                            'Mtr',
                                                            'Yard'
                                                          ]
                                                              .map(
                                                                (e) =>
                                                                    PopOverMenuItem(
                                                                  value: e,
                                                                  title: e,
                                                                ),
                                                              )
                                                              .toList(),
                                                          selectedColor:
                                                              AppColor
                                                                  .pinkButton,
                                                          selectedTextColor:
                                                              Colors.white,
                                                          value: currentItem
                                                                  .quanityType ??
                                                              '',
                                                          selectedTextStyle:
                                                              TextStyle(
                                                            fontSize:
                                                                tablet.value
                                                                    ? 16.sp
                                                                    : 12.sp,
                                                            color: Colors.black,
                                                            fontFamily:
                                                                AppFont.poppins,
                                                          ),
                                                          suffixIcon: Icon(
                                                            Icons
                                                                .arrow_forward_ios,
                                                            size: tablet.value
                                                                ? 18.sp
                                                                : 14.sp,
                                                            color: AppColor
                                                                .pinkButton,
                                                          ),
                                                          onChange: (value) {
                                                            onFabricValueCahnges({
                                                              'quantityType':
                                                                  value
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox.shrink(),
                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
