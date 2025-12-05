import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/bill_invoice_sheets.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:flutter/services.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';

class StylistCustomizedProducts extends HookWidget with ValidationMixin {
  const StylistCustomizedProducts({super.key});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);

         void _recalculateProductTotal(int productIndex) {
       final product = _form.value.product[productIndex];
       double totalPrice = 0;
       if (product.priceBreakup == true && product.priceBreakupFields != null) {
         for (final f in product.priceBreakupFields!) {
           totalPrice += (f.price ?? 0);
         }
       } else {
         totalPrice = product.basePrice ?? product.price ?? 0;
       }
       product.price = totalPrice;
       product.rate = totalPrice;
       product.total = totalPrice;

       // Persist into order state for restoration on revisit
       final orderProducts = QuickOrderFormState().order.value.orderProduct;
       if (orderProducts != null) {
         final idx = orderProducts.indexWhere((e) => e.id == product.id);
         if (idx != -1) {
           orderProducts[idx].price = totalPrice;
           orderProducts[idx].rate = totalPrice;
           orderProducts[idx].total = totalPrice;
           // Sync breakup fields if enabled
           if (product.priceBreakup == true) {
             orderProducts[idx].priceBreakupFields = List.from(product.priceBreakupFields ?? []);
           } else {
             orderProducts[idx].priceBreakupFields = null;
           }
           QuickOrderFormState().order.notifyListeners();
         }
       }
       _form.notifyListeners();
     }

    return Container(
      padding: EdgeInsets.only(bottom: 20.h),
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        separatorBuilder: (context, index) => SizedBox(
          height: 20.h,
        ),
        itemCount: _form.value.product.length,
        itemBuilder: (context, index) {
          return HookBuilder(
            builder: (context) {
              final priceController = useTextEditingController();

              String _formatNumber(num? v) {
                if (v == null) return '';
                final doubleVal = v.toDouble();
                if (doubleVal % 1 == 0) {
                  return doubleVal.toInt().toString();
                }
                // Keep up to 2 decimals without trailing zeros
                String s = doubleVal.toStringAsFixed(2);
                if (s.contains('.')) {
                  s = s.replaceFirst(RegExp(r'0+$'), '');
                  s = s.replaceFirst(RegExp(r'\.$'), '');
                }
                return s;
              }

              useEffect(() {
                Future.microtask(() {
                  if (_form.value.product[index].priceBreakup == true) {
                    double sum = 0;
                    if (_form.value.product[index].priceBreakupFields != null) {
                      for (var f in _form.value.product[index].priceBreakupFields!) {
                        sum += f.price ?? 0;
                      }
                    }
                    priceController.text = sum > 0 ? _formatNumber(sum) : '';
                  } else {
                    final priceToShow = _form.value.product[index].basePrice ?? _form.value.product[index].price;
                    if (priceToShow != null && priceToShow > 0) {
                      priceController.text = _formatNumber(priceToShow);
                    } else {
                      priceController.text = '';
                    }
                  }
                });
                return null;
              }, [
                _form.value.product[index].basePrice,
                _form.value.product[index].price,
                _form.value.product[index].priceBreakup,
                if (_form.value.product[index].priceBreakupFields != null)
                  ..._form.value.product[index].priceBreakupFields!.map((f) => f.price ?? 0),
              ]);
              return Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(23.w),
                    border: Border.all(
                      color: Color(0xffCBCBCB),
                    ),
                    color: Colors.white),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 8.h,
                      ),
                      Container(
                        color: Colors.white,
                        width: double.maxFinite,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ReusableImage(
                              height: 109.w,
                              width: 109.w,
                              reusableImageType: ReusableImageType.Network,
                              imageUrl: (_form.value.product[index].fabricImage != null &&
                                      _form.value.product[index].fabricImage != 'null' &&
                                      _form.value.product[index].fabricImage!.isNotEmpty)
                                  ? (_form.value.product[index].fabricImage ??
                                      _form.value.product[index].customerOwnFabricImage)
                                  : (_form.value.product[index].customerOwnFabricImage ?? ''),
                              borderRadius: BorderRadius.circular(16.r),
                              gaplessPlayback: true,
                              boxFit: BoxFit.cover,
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 92.w,
                                    decoration: BoxDecoration(
                                      color: Color(0xffffab07),
                                      borderRadius: BorderRadius.circular(10.w),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    child: ReusableText(
                                      textAlign: TextAlign.center,
                                      text: _form.value.product[index].category,
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  ReusableText(
                                    text: "Fabric: ${_form.value.product[index].fabricName ?? 'N/A'}",
                                    fontSize: 13.sp,
                                    maxLines: 2,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  ReusableText(
                                    text: "Product: ${_form.value.product[index].productName ?? 'N/A'}",
                                    fontSize: 12.sp,
                                    maxLines: 2,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  ReusableText(
                                    text: "Material: ${_form.value.product[index].fabricMaterial ?? 'N/A'}",
                                    fontSize: 12.sp,
                                    maxLines: 1,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black54,
                                  ),
                                  SizedBox(
                                    height: 3.h,
                                  ),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 80.w,
                                        child: ReusableText(
                                          text: "Quantity:",
                                          maxLines: 2,
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      ReusableText(
                                        text:
                                            '${_form.value.product[index].fabricQuantiy}/${_form.value.product[index].quanityType}',
                                        maxLines: 1,
                                        fontSize: 14.sp,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 19.h,
                      ),
                      Container(
                        width: double.maxFinite,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child:                                 ReusableTextField(
                                  boderRadius: 15.w,
                                  controller: priceController,
                                  validator: (p0) => validateMobile(p0),
                                  validationType: TextFormFieldInputValidationType.None,
                                  keyboard: TextInputType.number,
                                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                  hintText: 'Enter Price',
                                prefixIcon: SizedBox(
                                  width: 6.w,
                                  child: Center(
                                    child: ReusableText(
                                      text: "₹",
                                      color: AppColor.pinkButton,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 20.sp,
                                    ),
                                  ),
                                ),
                                readOnly: _form.value.product[index].priceBreakup == true,
                                onChanged: (text) {
                                                                     if (_form.value.product[index].priceBreakup == true) return;
                                   if (text.replaceAll(" ", "").isNotEmpty) {
                                     final parsed = double.tryParse(text);
                                     _form.value.product[index].basePrice = parsed;
                                     _form.value.product[index].price = parsed;
                                     _form.value.product[index].rate = parsed;
                                     _form.value.product[index].total = parsed;

                                     // Persist into global order state for restoration
                                     final orderProducts = QuickOrderFormState().order.value.orderProduct;
                                     if (orderProducts != null) {
                                       final idx = orderProducts.indexWhere((e) => e.id == _form.value.product[index].id);
                                       if (idx != -1) {
                                         orderProducts[idx].price = parsed;
                                         orderProducts[idx].rate = parsed;
                                         orderProducts[idx].total = parsed;
                                         QuickOrderFormState().order.notifyListeners();
                                       }
                                     }
                                     _recalculateProductTotal(index);
                                   } else {
                                    _form.value.product[index].basePrice = null;
                                    _recalculateProductTotal(index);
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
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              final value = !(_form.value.product[index].priceBreakup == true);
                              _form.value.product[index].priceBreakup = value;
                              if (value) {
                                _form.value.product[index].previousBasePrice =
                                    _form.value.product[index].basePrice ?? _form.value.product[index].price ?? 0;
                                _form.value.product[index].priceBreakupFields ??= [];
                                if (_form.value.product[index].priceBreakupFields!.isEmpty) {
                                  final customerImg = _form.value.product[index].customerOwnFabricImage;
                                  final hasFabricImage = ((customerImg != null &&
                                          customerImg.isNotEmpty &&
                                          customerImg.toLowerCase() != 'null' &&
                                          customerImg.toLowerCase() != 'na'));
                                  _form.value.product[index].priceBreakupFields!.add(
                                    PriceBreakupField(
                                      name: hasFabricImage ? 'Making Charges' : 'Fabric Price',
                                      price: 0,
                                    ),
                                  );
                                }
                                _form.value.product[index].basePrice = 0;
                                _form.value.product[index].price = 0;
                                _form.value.product[index].rate = 0;
                                _form.value.product[index].total = 0;
                                _recalculateProductTotal(index);
                              } else {
                                final prev = _form.value.product[index].previousBasePrice ?? 0;
                                _form.value.product[index].basePrice = prev;
                                _form.value.product[index].priceBreakupFields = null;
                                _recalculateProductTotal(index);
                              }
                            },
                            child: Row(
                              children: [
                                ReusableText(
                                  text: 'Price Breakup',
                                  fontSize: 14.sp,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff0E0E0E),
                                ),
                                SizedBox(width: 8.w),
                                SizedBox(
                                  width: 24.w,
                                  height: 24.w,
                                  child: Transform.scale(
                                    scale: 0.9,
                                    child: Checkbox(
                                      activeColor: AppColor.pinkButton,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                                      side: BorderSide(color: AppColor.pinkButton, width: 1.w),
                                      value: _form.value.product[index].priceBreakup == true,
                                      onChanged: (val) {
                                        final value = val ?? false;
                                        _form.value.product[index].priceBreakup = value;
                                        if (value) {
                                          _form.value.product[index].previousBasePrice =
                                              _form.value.product[index].basePrice ??
                                                  _form.value.product[index].price ??
                                                  0;
                                          _form.value.product[index].priceBreakupFields ??= [];
                                          if (_form.value.product[index].priceBreakupFields!.isEmpty) {
                                            final customerImg = _form.value.product[index].customerOwnFabricImage;
                                            final hasFabricImage = ((customerImg != null &&
                                                    customerImg.isNotEmpty &&
                                                    customerImg.toLowerCase() != 'null' &&
                                                    customerImg.toLowerCase() != 'na'));
                                            _form.value.product[index].priceBreakupFields!.add(
                                              PriceBreakupField(
                                                name: hasFabricImage ? 'Making Charges' : 'Fabric Price',
                                                price: 0,
                                              ),
                                            );
                                                                                     }
                                           _form.value.product[index].basePrice = 0;
                                           _form.value.product[index].price = 0;
                                           _form.value.product[index].rate = 0;
                                           _form.value.product[index].total = 0;
                                           _recalculateProductTotal(index);
                                         } else {
                                          final prev = _form.value.product[index].previousBasePrice ?? 0;
                                          _form.value.product[index].basePrice = prev;
                                          _form.value.product[index].priceBreakupFields = null;
                                          _recalculateProductTotal(index);
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (_form.value.product[index].priceBreakup == true &&
                          (_form.value.product[index].priceBreakupFields != null) &&
                          _form.value.product[index].priceBreakupFields!.isNotEmpty) ...[
                        SizedBox(height: 10.h),
                        ..._form.value.product[index].priceBreakupFields!.map((f) {
                          final currentIndex = _form.value.product[index].priceBreakupFields!.indexOf(f);
                                                     final fieldNameController = useTextEditingController(text: f.name);
                          final fieldPriceController = useTextEditingController(
                              text: f.price != null && f.price! > 0 ? f.price.toString() : '');
                          return Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: Row(
                              children: [
                                Expanded(
                                  child: ReusableTextField(
                                    controller: fieldNameController,
                                    textFormFiledHeight: 47.h,
                                    contentPadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                                    textStyle: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                    hintText: 'Enter Name',
                                    onChanged: (text) {
                                      _form.value.product[index].priceBreakupFields![currentIndex].name = text;
                                      _form.notifyListeners();
                                    },
                                  ),
                                ),
                                SizedBox(width: 6.w),
                                Expanded(
                                  child: ReusableTextField(
                                    textFormFiledHeight: 47.h,
                                    controller: fieldPriceController,
                                    inputType: TextInputType.numberWithOptions(decimal: true),
                                    textStyle: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                    hintText: 'Enter Price',
                                    onChanged: (text) {
                                      double? price = 0;
                                      try {
                                        price = text.isEmpty ? 0 : double.tryParse(text.replaceAll(",", ""));
                                      } catch (e) {
                                        price = 0;
                                      }
                                      _form.value.product[index].priceBreakupFields![currentIndex].price = price ?? 0;
                                      _recalculateProductTotal(index);
                                    },
                                    suffixIconConstraints: BoxConstraints(
                                      maxWidth: 26.w,
                                      minWidth: 10.w,
                                      maxHeight: 47.h,
                                      minHeight: 24.h,
                                    ),
                                    suffixIcon: GestureDetector(
                                      onTap: () {
                                        _form.value.product[index].priceBreakupFields!.remove(f);
                                        _recalculateProductTotal(index);
                                      },
                                      child: Container(
                                        color: Colors.transparent,
                                        height: 47.h,
                                        width: 24.w,
                                        child: ReusableCloseIcon(size: 20.sp),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ReusableCloseIcon(
                            icon: Entypo.add_to_list,
                            onTap: () {
                              final defaultNames = ['Fabric Price', 'Making Charges', 'Trims Price'];
                              final currentFields = _form.value.product[index].priceBreakupFields ?? [];
                              final existingNames = currentFields.map((e) => e.name).toList();

                              final img = _form.value.product[index].fabricImage;
                              final ownImg = _form.value.product[index].customerOwnFabricImage;
                              final hasFabricImage = ((img != null &&
                                      img.isNotEmpty &&
                                      img.toLowerCase() != 'null' &&
                                      img.toLowerCase() != 'na') ||
                                  (ownImg != null &&
                                      ownImg.isNotEmpty &&
                                      ownImg.toLowerCase() != 'null' &&
                                      ownImg.toLowerCase() != 'na'));

                              String? nextName;
                              for (final name in defaultNames) {
                                if (!existingNames.contains(name)) {
                                  if (name == 'Fabric Price' && hasFabricImage) continue;
                                  nextName = name;
                                  break;
                                }
                              }

                              if (nextName == null || nextName.isEmpty) {
                                _form.value.product[index].priceBreakupFields?.add(PriceBreakupField(name: '', price: 0));
                              } else {
                                _form.value.product[index].priceBreakupFields?.add(PriceBreakupField(name: nextName));
                              }
                              _recalculateProductTotal(index);
                            },
                          ),
                        ),
                      ],
                      SizedBox(
                        height: 10.h,
                      ),
                      _form.value.product[index].fabric != null
                          ? GestureDetector(
                              onTap: () {
                                StylistBillInvoiceSheets(context: context).showFabricCombo(
                                  requiredUnit: _form.value.product[index].fabricQuantiy ?? '0',
                                  fabricId: _form.value.product[index].fabric?.id ?? '',
                                  fabImage: _form.value.product[index].fabricImage ?? '',
                                  selectedIndex: _form.value.product[index].selectedRoll ?? -1,
                                  callback: (rolls, sI) {
                                    _form.value.product[index].stylistRollCombo = rolls;
                                    _form.value.product[index].selectedRoll = sI;
                                    _form.notifyListeners();
                                    context.pop();
                                  },
                                );
                              },
                              child: Container(
                                width: double.maxFinite,
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppColor.greyText.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: (_form.value.product[index].stylistRollCombo?.length ?? 0) > 0
                                    ? Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            spacing: 10.w,
                                            children: [
                                              ReusableImage(
                                                borderRadius: BorderRadius.circular(100.r),
                                                width: 40.w,
                                                height: 40.w,
                                                imageUrl: _form.value.product[index].fabricImage,
                                                reusableImageType: ReusableImageType.Network,
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "${_form.value.product[index].fabricQuantiy}",
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              " ${_form.value.product[index].stylistRollCombo!.first.unit ?? 'mtr'}",
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  RichText(
                                                    text: TextSpan(
                                                        children: _form.value.product[index].stylistRollCombo!
                                                            .map(
                                                              (e) => TextSpan(
                                                                text: "${e.rollLength} ${e.unit ?? 'mtr'} ",
                                                                style: TextStyle(
                                                                  fontSize: 12.sp,
                                                                  fontWeight: FontWeight.w400,
                                                                  fontFamily: AppFont.poppins,
                                                                  color: AppColor.greyText,
                                                                ),
                                                              ),
                                                            )
                                                            .toList()),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Icon(
                                            Feather.arrow_right,
                                            size: 20.sp,
                                            color: AppColor.pinkButton,
                                          )
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            height: 40.w,
                                            child: Center(
                                              child: ReusableText(
                                                text: 'Select Fabric Roll',
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.pinkButton,
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            Feather.arrow_right,
                                            size: 20.sp,
                                            color: AppColor.pinkButton,
                                          )
                                        ],
                                      ),
                              ),
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 10.h,
                      ),
                      GestureDetector(
                              onTap: () {
                                // Capture a stable reference to the current product to avoid stale index after rebuilds
                                final selectedIndex = index;
                                final selectedProductId = _form.value.product[selectedIndex].id;
                                StylistBillInvoiceSheets(context: context).showStoreModel(
                                  category: _form.value.product[selectedIndex].category,
                                  onStoreChange: (store) {
                                    // Resolve by id to be robust against list mutations/rebuilds
                                    final i = _form.value.product.indexWhere((p) => p.id == selectedProductId);
                                    if (i != -1) {
                                      _form.value.product[i].storeData = store;
                                      // Set isLovojFabric based on store type
                                      _form.value.product[i].isLovojFabric = store.storeType?.toLowerCase() == 'fabric';
                                      _form.notifyListeners();
                                    }
                                  },
                                );
                              },
                              child: Container(
                                width: double.maxFinite,
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: AppColor.greyText.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: _form.value.product[index].storeData != null
                                    ? Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            spacing: 10.w,
                                            children: [
                                              ReusableImage(
                                                borderRadius: BorderRadius.circular(100.r),
                                                width: 40.w,
                                                height: 40.w,
                                                imageUrl: _form.value.product[index].storeData!.storeImage,
                                                reusableImageType: ReusableImageType.Network,
                                              ),
                                              Column(
                                                spacing: 2.h,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: _form.value.product[index].storeData!.name?.toTitleCase(),
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.black,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: ' "${_form.value.product[index].storeData!.storeNumber}"',
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w600,
                                                            fontFamily: AppFont.poppins,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 180.w,
                                                    child: ReusableText(
                                                      text: _form.value.product[index].storeData!.specialist?.join(", "),
                                                      fontSize: 12.sp,
                                                      maxLines: 2,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColor.greyText,
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Icon(
                                            Feather.arrow_right,
                                            size: 20.sp,
                                            color: AppColor.pinkButton,
                                          )
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            height: 40.w,
                                            child: Center(
                                              child: ReusableText(
                                                text: 'Select Store',
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor.pinkButton,
                                              ),
                                            ),
                                          ),
                                          Icon(
                                            Feather.arrow_right,
                                            size: 20.sp,
                                            color: AppColor.pinkButton,
                                          )
                                                                                ],
                                      ),
                                )),
                      SizedBox(
                        height: 10.h,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
