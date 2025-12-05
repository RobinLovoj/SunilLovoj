import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:flutter/services.dart';

class StylistAlterationProducts extends HookWidget with ValidationMixin {
  const StylistAlterationProducts({super.key});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);

    void _recalculateProductTotal(int productIndex) {
      final product = _form.value.alterProduct[productIndex];
      double totalPrice = 0;
      
      if (product.priceBreakup == true && product.priceBreakupFields != null) {
        print("🔍 DEBUG: Calculating breakdown total for alteration ${product.productName}");
        print("🔍 DEBUG: Number of breakdown fields: ${product.priceBreakupFields!.length}");
        
        for (int i = 0; i < product.priceBreakupFields!.length; i++) {
          final f = product.priceBreakupFields![i];
          print("🔍 DEBUG: Field $i - '${f.name}': ${f.price} (type: ${f.price.runtimeType})");
          totalPrice += (f.price ?? 0);
          print("🔍 DEBUG: Running total after field $i: $totalPrice");
        }
        print("🔍 DEBUG: Final breakdown total: $totalPrice");
      } else {
        totalPrice = product.basePrice ?? product.price ?? 0;
        print("🔍 DEBUG: Single price total for ${product.productName}: $totalPrice");
      }
      
      product.price = totalPrice;
      product.rate = totalPrice;
      product.total = totalPrice;
      
      print("🔍 DEBUG: Final calculated values - Price: ${product.price}, Rate: ${product.rate}, Total: ${product.total}");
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
        itemCount: _form.value.alterProduct.length,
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
                  if (_form.value.alterProduct[index].priceBreakup == true) {
                    double sum = 0;
                    if (_form.value.alterProduct[index].priceBreakupFields != null) {
                      for (var f in _form.value.alterProduct[index].priceBreakupFields!) {
                        sum += f.price ?? 0;
                      }
                    }
                    // Only update if the calculated sum is different from current text
                    final newText = sum > 0 ? _formatNumber(sum) : '';
                    if (priceController.text != newText) {
                      priceController.text = newText;
                      print("🔍 DEBUG: Price field updated to: ${priceController.text}");
                    }
                  } else {
                    // Only clear if user hasn't typed anything yet
                    if (priceController.text.isEmpty) {
                      priceController.text = '';
                      print("🔍 DEBUG: Price field initialized as empty");
                    } else {
                      print("🔍 DEBUG: Preserving user input: ${priceController.text}");
                    }
                  }
                });
                return null;
              }, [_form.value.alterProduct[index].priceBreakup, _form.value.alterProduct[index].priceBreakupFields]);

              return Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(23.w),
                    border: Border.all(
                      color: Color(0xffCBCBCB),
                    ),
                    color: Colors.white),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 11.w),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 10.h,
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
                              imageUrl: _form.value.alterProduct[index].imageUrl ?? '',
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
                                      text: _form.value.alterProduct[index].productName ?? 'Alteration',
                                      fontSize: 12.sp,
                                      color: Colors.white,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  ReusableText(
                                    text: "${_form.value.alterProduct[index].productName ?? 'N/A'}",
                                    fontSize: 14.sp,
                                    maxLines: 2,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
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
                              child: ReusableTextField(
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
                                readOnly: _form.value.alterProduct[index].priceBreakup == true,
                                onChanged: (text) {
                                  if (_form.value.alterProduct[index].priceBreakup == true) return;
                                  if (text.replaceAll(" ", "").isNotEmpty) {
                                    final parsed = double.tryParse(text);
                                    _form.value.alterProduct[index].basePrice = parsed ?? 0;
                                    _form.value.alterProduct[index].price = parsed ?? 0;
                                    _form.value.alterProduct[index].rate = parsed ?? 0;
                                    _form.value.alterProduct[index].total = parsed ?? 0;
                                    _recalculateProductTotal(index);
                                  } else {
                                    _form.value.alterProduct[index].basePrice = null;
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
                              final value = !(_form.value.alterProduct[index].priceBreakup == true);
                              _form.value.alterProduct[index].priceBreakup = value;
                              if (value) {
                                _form.value.alterProduct[index].previousBasePrice =
                                    _form.value.alterProduct[index].basePrice ?? _form.value.alterProduct[index].price ?? 0;
                                _form.value.alterProduct[index].priceBreakupFields ??= [];
                                if (_form.value.alterProduct[index].priceBreakupFields!.isEmpty) {
                                  _form.value.alterProduct[index].priceBreakupFields!.add(
                                    PriceBreakupField(
                                      name: 'Making Charges',
                                      price: 0,
                                    ),
                                  );
                                }
                                _form.value.alterProduct[index].basePrice = 0;
                                _form.value.alterProduct[index].price = 0;
                                _form.value.alterProduct[index].rate = 0;
                                _form.value.alterProduct[index].total = 0;
                                _recalculateProductTotal(index);
                              } else {
                                final prev = _form.value.alterProduct[index].previousBasePrice ?? 0;
                                _form.value.alterProduct[index].basePrice = prev;
                                _form.value.alterProduct[index].priceBreakupFields = null;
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
                                      value: _form.value.alterProduct[index].priceBreakup == true,
                                      onChanged: (val) {
                                        final value = val ?? false;
                                        _form.value.alterProduct[index].priceBreakup = value;
                                        if (value) {
                                          _form.value.alterProduct[index].previousBasePrice =
                                              _form.value.alterProduct[index].basePrice ??
                                                  _form.value.alterProduct[index].price ??
                                                  0;
                                          _form.value.alterProduct[index].priceBreakupFields ??= [];
                                          if (_form.value.alterProduct[index].priceBreakupFields!.isEmpty) {
                                            _form.value.alterProduct[index].priceBreakupFields!.add(
                                              PriceBreakupField(
                                                name: 'Making Charges',
                                                price: 0,
                                              ),
                                            );
                                          }
                                          _form.value.alterProduct[index].basePrice = 0;
                                          _form.value.alterProduct[index].price = 0;
                                          _form.value.alterProduct[index].rate = 0;
                                          _form.value.alterProduct[index].total = 0;
                                          _recalculateProductTotal(index);
                                        } else {
                                          final prev = _form.value.alterProduct[index].previousBasePrice ?? 0;
                                          _form.value.alterProduct[index].basePrice = prev;
                                          _form.value.alterProduct[index].priceBreakupFields = null;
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
                      if (_form.value.alterProduct[index].priceBreakup == true &&
                          (_form.value.alterProduct[index].priceBreakupFields != null) &&
                          _form.value.alterProduct[index].priceBreakupFields!.isNotEmpty) ...[
                        SizedBox(height: 10.h),
                        ..._form.value.alterProduct[index].priceBreakupFields!.map((f) {
                          final currentIndex = _form.value.alterProduct[index].priceBreakupFields!.indexOf(f);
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
                                      _form.value.alterProduct[index].priceBreakupFields![currentIndex].name = text;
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
                                       print("🔍 DEBUG: Price field '${f.name}' changed to: $price");
                                       _form.value.alterProduct[index].priceBreakupFields![currentIndex].price = price ?? 0;
                                       _recalculateProductTotal(index);
                                       
                                       // Force update the main price field after calculation
                                       Future.microtask(() {
                                         if (_form.value.alterProduct[index].priceBreakup == true) {
                                           double sum = 0;
                                           if (_form.value.alterProduct[index].priceBreakupFields != null) {
                                             for (var field in _form.value.alterProduct[index].priceBreakupFields!) {
                                               sum += field.price ?? 0;
                                             }
                                           }
                                           priceController.text = sum > 0 ? _formatNumber(sum) : '';
                                           print("🔍 DEBUG: Main price field updated to: ${priceController.text}");
                                         }
                                       });
                                     },
                                    suffixIconConstraints: BoxConstraints(
                                      maxWidth: 26.w,
                                      minWidth: 10.w,
                                      maxHeight: 47.h,
                                      minHeight: 24.h,
                                    ),
                                    suffixIcon: GestureDetector(
                                                                             onTap: () {
                                         print("🔍 DEBUG: Removing field '${f.name}' from breakdown");
                                         _form.value.alterProduct[index].priceBreakupFields!.remove(f);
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
                              final currentFields = _form.value.alterProduct[index].priceBreakupFields ?? [];
                              final existingNames = currentFields.map((e) => e.name).toList();

                              String? nextName;
                              for (final name in defaultNames) {
                                if (!existingNames.contains(name)) {
                                  nextName = name;
                                  break;
                                }
                              }

                                                             if (nextName == null || nextName.isEmpty) {
                                 print("🔍 DEBUG: Adding empty field to breakdown");
                                 _form.value.alterProduct[index].priceBreakupFields?.add(PriceBreakupField(name: '', price: 0));
                               } else {
                                 print("🔍 DEBUG: Adding field '$nextName' to breakdown");
                                 _form.value.alterProduct[index].priceBreakupFields?.add(PriceBreakupField(name: nextName));
                               }
                               _recalculateProductTotal(index);
                            },
                          ),
                        ),
                      ],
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
