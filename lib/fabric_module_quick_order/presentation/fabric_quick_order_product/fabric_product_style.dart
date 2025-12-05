// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/mock_data/search_data.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_state.dart';
import 'package:lovoj/quick_order/widget/search/search_view_widget.dart';

class FabricProductStyle extends HookWidget {
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final Function(String query)? onSearchTap;
  final String? pruductName;
  final String? fabricName;
  final String? fabricMaterial;
  final String? fabricImageUrl;
  final String? fabricQuantity;
  final String? quanotyType;
  final String? id;
  final String? subId;
  final List<ProductStyleItem>? fabricStyleList;
  final QuickOrderBloc customBloc;
  final int index;

  FabricProductStyle({
    Key? key,
    this.onDelete,
    this.onCopy,
    this.onSearchTap,
    this.pruductName,
    this.fabricName,
    this.fabricMaterial,
    this.fabricImageUrl,
    this.fabricQuantity,
    this.quanotyType,
    this.id,
    this.subId,
    this.fabricStyleList,
    required this.customBloc,
    required this.index,
  });

  //  return only final value after text is not changing
  Debounced _debounce = Debounced(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    var isSelf = useState<bool>(true);
    var _styleList = useState<List<ProductStyleItem>>(fabricStyleList ?? []);
    var _quanityController = useTextEditingController();
    var _productNameController = useTextEditingController();
    var _productMaterialController = useTextEditingController();
    var _type = useState<String?>('Mtr');
    final _dashNumber = useTextEditingController();
    final _productTextController = useTextEditingController();

    var searchList = useState<List<SearchItem>>([]);
    var _color = useState<Color>(Color(0xffffab07));

    useEffect(() {
      if (fabricName != null && fabricName!.isNotEmpty) {
        _productNameController.text = fabricName ?? '';
      }
      if (fabricMaterial != null && fabricMaterial!.isNotEmpty) {
        _productMaterialController.text = fabricMaterial ?? '';
      }
      if (fabricQuantity != null && fabricQuantity!.isNotEmpty) {
        _quanityController.text = fabricQuantity ?? '';
      }
      if (quanotyType != null && quanotyType!.isNotEmpty) {
        _type.value = quanotyType;
      }
      if (QuickOrderFormState().quickOrderProducts.value[index].fabricImageType == ReusableImageType.File) {
        isSelf.value = false;
        isSelf.notifyListeners();
      }

      return () {};
    }, []);

    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      bloc: customBloc,
      listener: (context, state) {
        if (state is QuickOrderSubProductSearchState && state.subProducts.data != null) {
          for (var e in state.subProducts.data!) {
            for (var item in e.gender!.categories![0].subcategories!) {
              for (var sl in item.styles!) {
                searchList.value.add(
                  SearchItem(
                    subId: '',
                    id: e.id,
                    itemImage: sl.styleImage!,
                    itemName: sl.catStyleName!,
                  ),
                );
                searchList.notifyListeners();
              }
            }
          }
        }
        if (state is QuickOrderUploadedImageState && state.imageUrl.isNotEmpty) {
          QuickOrderFormState().addFabricDetails(
            index,
            fabricImage: state.imageUrl,
            imageType: ReusableImageType.File,
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            searchList.value.isEmpty &&
                        (state is QuickOrderLoadingState == false) &&
                        (state is QuickOrderSubProductSearchState == false) ||
                    _productTextController.text.isEmpty
                ? Column(
                    children: [
                      Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23.w),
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
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        child: ReusableTextField(
                                          color: Color(0xffE8E6EA),
                                          controller: _dashNumber,
                                          boderRadius: 15.w,
                                          enableBorderColor: Color(0xffe8e6ea),
                                          focusedBorderColor: AppColor.pinkButton,
                                          hintText: "Dash Number",
                                          hintStyle: TextStyle(
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                            color: Color(0xff2C3A4B),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Container(
                                            height: 38.h,
                                            width: 38.w,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15))),
                                            child: ReusableSvg(
                                                onTap: () {
                                                  onSearchTap!(_dashNumber.text);
                                                },
                                                imageName: SvgImages.search,
                                                fit: BoxFit.none),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            height: 38.h,
                                            width: 38.w,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15))),
                                            child: ReusableSvg(
                                                imageName: SvgImages.camera,
                                                fit: BoxFit.none,
                                                onTap: () {
                                                  ReusableImagePicker().imagePicker(context: context).then((imagePath) {
                                                    if (imagePath != null) {
                                                      customBloc.add(
                                                          QuickOrderUploadImageEvent(isProduct: true, file: imagePath));
                                                    }
                                                  });
                                                }),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            height: 38.h,
                                            width: 38.w,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15))),
                                            child: ReusableSvg(
                                              imageName: SvgImages.copyIcon,
                                              fit: BoxFit.none,
                                              onTap: () {
                                                onCopy!();
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            height: 38.h,
                                            width: 38.w,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                                borderRadius: BorderRadius.all(Radius.circular(15))),
                                            child: ReusableSvg(
                                              imageName: SvgImages.deleteIcon,
                                              fit: BoxFit.none,
                                              onTap: () {
                                                onCopy!();
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          height: 109.h,
                                          width: 109.w,
                                          alignment: Alignment.topRight,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(16.w),
                                            border: Border.all(width: 0.5.w, color: Colors.grey.withValues(alpha: 0.5)),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(
                                                  'https://s3-alpha-sig.figma.com/img/6b73/00c2/064645f11cbb51d1e2122479d70c0243?Expires=1701648000&Signature=UJCYUuZhCz0dcaCMEKg6n2Ev2ut-etKqNuoPXq1KPDv9~Fk58-0P0~79sf8FpO9CL72ZCZQlugD9e6W8b0OOqKfR5M5YhbX5ywVY-9i3qh6XeHNyLNs2Q1pX66sUhLv~XwdxZnkAiqZ4WJqYXBzHcrNf-rSIQtN681OqzYCZYWzclXzEqL0EpRKTLAC9WduWxro5QBZ8RvzsUqGZFSPlz205XGmZEX7qaPaiXlrPHSmjZEUSeWvt2KfRrTro2Ps8~04LzcyoFHEcRp~Y4WsgCOYZQcDhvv3m3NV0uqsrT2-0~HK-tJu8jkQ3Eyq~cgBIibFlt9m4OjcB-kMUtGKI4Q__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
                                            ),
                                          ),
                                          child: SizedBox.shrink(),
                                        )),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ReusableText(
                                            text: 'Name: Cotton',
                                            fontSize: 14.sp,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            height: 3.h,
                                          ),
                                          ReusableText(
                                            text: 'Material:Cotton',
                                            fontSize: 14.sp,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            height: 3.h,
                                          ),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Expanded(
                                                flex: 5,
                                                child: SizedBox(
                                                  child: ReusableText(
                                                    text: "Fabric Quanity",
                                                    maxLines: 2,
                                                    fontSize: 14.sp,
                                                    fontFamily: AppFont.poppins,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 6,
                                                child: Container(
                                                  child: ReusableTextField(
                                                    controller: _quanityController,
                                                    contentPadding: EdgeInsets.only(left: 0.w),
                                                    enableBorderColor: Colors.black.withAlpha(20),
                                                    disabledBorderColor: Colors.black.withAlpha(20),
                                                    focusedBorderColor: Colors.black.withAlpha(20),
                                                    textStyle: TextStyle(
                                                      fontFamily: AppFont.poppins,
                                                      color: Colors.black,
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                    maxLength: 2,
                                                    boderRadius: 12.w,
                                                    textAlign: TextAlign.center,
                                                    hintStyle: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontFamily: AppFont.poppins,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                    onChanged: (value) {
                                                      _debounce.run(() {
                                                        QuickOrderFormState().addFabricDetails(index,
                                                            fabricQuantiy: value,
                                                            quantityType: _type.value,
                                                            fabricImage: QuickOrderFormState()
                                                                .quickOrderProducts
                                                                .value[index]
                                                                .fabricImage,
                                                            fabricMaterial: QuickOrderFormState()
                                                                .quickOrderProducts
                                                                .value[index]
                                                                .fabricMaterial,
                                                            fabricName: QuickOrderFormState()
                                                                .quickOrderProducts
                                                                .value[index]
                                                                .fabricName,
                                                            imageType: QuickOrderFormState()
                                                                .quickOrderProducts
                                                                .value[index]
                                                                .fabricImageType);
                                                      });
                                                    },
                                                    suffixIcon: Container(
                                                      width: 50.w,
                                                      child: ReusableDropdown(
                                                        contentPadding: EdgeInsets.only(left: 5.w),
                                                        color: Colors.black.withAlpha(20),
                                                        boderRadius: 10.w,
                                                        isSuffixConstraints: true,
                                                        focusedBorderColor: Colors.black.withAlpha(20),
                                                        onChanged: (value) {
                                                          _type.value = value.toString();
                                                          QuickOrderFormState().addFabricDetails(index,
                                                              fabricQuantiy: QuickOrderFormState()
                                                                  .quickOrderProducts
                                                                  .value[index]
                                                                  .fabricQuanity,
                                                              quantityType: _type.value,
                                                              fabricImage: QuickOrderFormState()
                                                                  .quickOrderProducts
                                                                  .value[index]
                                                                  .fabricImage,
                                                              fabricMaterial: QuickOrderFormState()
                                                                  .quickOrderProducts
                                                                  .value[index]
                                                                  .fabricMaterial,
                                                              fabricName: QuickOrderFormState()
                                                                  .quickOrderProducts
                                                                  .value[index]
                                                                  .fabricName,
                                                              imageType: QuickOrderFormState()
                                                                  .quickOrderProducts
                                                                  .value[index]
                                                                  .fabricImageType);
                                                        },
                                                        value: _type.value,
                                                        items: <String>['Mtr', 'Yard']
                                                            .map(
                                                              (e) => DropdownMenuItem(
                                                                child: ReusableText(
                                                                  text: e,
                                                                  fontSize: 10.sp,
                                                                  fontFamily: AppFont.poppins,
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.w400,
                                                                ),
                                                                value: e,
                                                              ),
                                                            )
                                                            .toList(),
                                                        suffixIcon: Transform.rotate(
                                                          angle: math.pi / 2,
                                                          child: Icon(
                                                            Icons.arrow_forward_ios,
                                                            color: AppColor.pinkButton,
                                                            size: 12.sp,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : state is QuickOrderLoadingState
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColor.pinkButton,
                        ),
                      )
                    : state is QuickOrderSubProductSearchState && state.subProducts.data != null
                        ? SearchResultWidget(
                            resultTitle: "${_productTextController.text} $pruductName",
                            resultCount: searchList.value.length.toString(),
                            items: searchList.value,
                            onSelected: (value) {
                              var catIndex = _styleList.value.indexWhere((element) {
                                return element.subId == value.subId;
                              });
                              var styleName = _styleList.value[catIndex].title;
                              QuickOrderFormState().replaceStyle(
                                index,
                                catIndex,
                                OrderProductStyle(
                                  styleCategory: styleName,
                                  styleName: value.itemName,
                                  styleImage: value.itemImage,
                                ),
                              );
                              ReusableSnackbar(
                                      message: "${styleName} is Changed to ${value.itemName}", isDefault: false)
                                  .showSnackMessage();
                              _color.value = AppColor.pinkButton;
                              _color.notifyListeners();
                              Future.delayed(Duration(seconds: 2), () {
                                _color.value = Color(0xffffab07);
                                _color.notifyListeners();
                              });

                              _productTextController.clear();
                              searchList.value.clear();
                              searchList.notifyListeners();
                            },
                          )
                        : Container(
                            child: Center(
                              child: ReusableText(
                                text: state is QuickOrderProductSearchState ? 'No Result Found' : '',
                                fontSize: 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
          ],
        );
      },
    );
  }
}
