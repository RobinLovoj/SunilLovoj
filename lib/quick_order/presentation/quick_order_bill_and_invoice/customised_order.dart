part of 'bill_invoice_globle.dart';

class CustomisedOrder extends HookWidget with ValidationMixin {
  const CustomisedOrder({Key? key}) : super(key: key);

  // Helper function to recalculate product total
  void _recalculateProductTotal(
      int productIndex, ValueNotifier<BillInvoiceForm> form) {
    final product = form.value.product[productIndex];
    double totalPrice = 0; // Always start from 0 if priceBreakup is enabled

    if (product.priceBreakup && product.priceBreakupFields != null) {
      product.priceBreakupFields!.forEach((field) {
        totalPrice += field.price ?? 0;
      });
    } else {
      totalPrice = product.basePrice ?? 0;
    }

    product.price = totalPrice;
    product.rate = totalPrice;
    product.total = totalPrice;

    // Update the corresponding order product using product ID
    final orderProducts = QuickOrderFormState().order.value.orderProduct;
    if (orderProducts != null) {
      final orderProductIndex = orderProducts.indexWhere(
        (e) => e.id == product.id,
      );
      if (orderProductIndex != -1) {
        orderProducts[orderProductIndex].price = totalPrice;
        QuickOrderFormState().order.notifyListeners();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);
    final tablet = useListenable(isTablet);
    // Map to store previous base prices by product ID
    // final previousBasePrices = useRef(<String, double?>{});

    // Restore prices from order state when component loads
    useEffect(() {
      final orderProducts = QuickOrderFormState().order.value.orderProduct;
      if (orderProducts != null && _form.value.product.isNotEmpty) {
        for (int i = 0; i < _form.value.product.length; i++) {
          final orderProductIndex = orderProducts.indexWhere(
            (e) => e.id == _form.value.product[i].id,
          );
          if (orderProductIndex != -1) {
            final orderProduct = orderProducts[orderProductIndex];
            if (orderProduct.price != null && orderProduct.price! > 0) {
              _form.value.product[i].price = orderProduct.price;
              _form.value.product[i].basePrice = orderProduct.price;
              _form.value.product[i].rate = orderProduct.price;
              _form.value.product[i].total = orderProduct.price;
            }
          }
        }
        // _form.notifyListeners();
      }
      return null;
    }, [_form.value.product]);

    // Additional useEffect to ensure prices are restored when products are loaded
    useEffect(() {
      Future.microtask(() {
        if (_form.value.product.isNotEmpty) {
          final orderProducts = QuickOrderFormState().order.value.orderProduct;
          if (orderProducts != null) {
            for (int i = 0; i < _form.value.product.length; i++) {
              final orderProductIndex = orderProducts.indexWhere(
                (e) => e.id == _form.value.product[i].id,
              );
              if (orderProductIndex != -1) {
                final orderProduct = orderProducts[orderProductIndex];
                // If basePrice is null but price exists, set basePrice
                if (_form.value.product[i].basePrice == null &&
                    orderProduct.price != null &&
                    orderProduct.price! > 0) {
                  _form.value.product[i].basePrice = orderProduct.price;
                  _form.value.product[i].price = orderProduct.price;
                  _form.value.product[i].rate = orderProduct.price;
                  _form.value.product[i].total = orderProduct.price;
                }
              }
            }
            _form.notifyListeners();
          }
        }
      });
      return null;
    }, [_form.value.product.length]);

    void _togglEmbroidery(int index) {
      _form.value.product[index].embroidery =
          !_form.value.product[index].embroidery;
      _form.notifyListeners();
    }

    void _toggleDyer(int index) {
      _form.value.product[index].dyer = !_form.value.product[index].dyer;
      _form.notifyListeners();
    }

    void _togglePriceBreakup(int index) {
      final value = !_form.value.product[index].priceBreakup;
      _form.value.product[index].priceBreakup = value;

      final orderProductIndex =
          QuickOrderFormState().order.value.orderProduct?.indexWhere(
                    (e) => e.id == _form.value.product[index].id,
                  ) ??
              -1;

      if (value) {
        _form.value.product[index].previousBasePrice =
            _form.value.product[index].basePrice;
        _form.value.product[index].priceBreakupFields ??= [];
        if (_form.value.product[index].priceBreakupFields!.isEmpty) {
          // final img = _form.value.product[index].fabricImage;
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
          if (orderProductIndex != -1) {
            QuickOrderFormState()
                    .order
                    .value
                    .orderProduct![orderProductIndex]
                    .priceBreakupFields =
                List.from(_form.value.product[index].priceBreakupFields ?? []);
          }
        }
        // Set basePrice, price, rate, total to 0
        _form.value.product[index].basePrice = 0;
        _form.value.product[index].price = 0;
        _form.value.product[index].rate = 0;
        _form.value.product[index].total = 0;
        if (orderProductIndex != -1) {
          QuickOrderFormState()
              .order
              .value
              .orderProduct![orderProductIndex]
              .price = 0;
        }
        _recalculateProductTotal(index, _form);
      } else {
        // Restore the previous base price from the model
        final prevBase = _form.value.product[index].previousBasePrice ?? 0;
        _form.value.product[index].basePrice = prevBase;
        _form.value.product[index].price = prevBase;
        _form.value.product[index].rate = prevBase;
        _form.value.product[index].total = prevBase;
        _form.value.product[index].priceBreakupFields = null;

        final orderProducts = QuickOrderFormState().order.value.orderProduct;
        if (orderProducts != null) {
          final idx = _form.value.product.indexOf(_form.value.product[index]);
          if (idx >= 0 && idx < orderProducts.length) {
            orderProducts[idx].price = prevBase;
          }
        }
      }

      _form.notifyListeners();
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            separatorBuilder: (context, index) => SizedBox(height: 20.h),
            itemCount: _form.value.product.length,
            itemBuilder: (context, index) {
              _form.value.product[index].gst = 'IGST0';
              return Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: Color(0xffCBCBCB),
                    width: 1.w,
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableImage(
                            height: 109.w,
                            width: 109.w,
                            borderRadius: BorderRadius.circular(12.r),
                            reusableImageType: ReusableImageType.Network,
                            imageUrl: (_form.value.product[index].fabricImage !=
                                        null &&
                                    _form.value.product[index].fabricImage !=
                                        'null' &&
                                    _form.value.product[index].fabricImage!
                                        .isNotEmpty)
                                ? (_form.value.product[index].fabricImage ??
                                    _form.value.product[index]
                                        .customerOwnFabricImage)
                                : (_form.value.product[index]
                                        .customerOwnFabricImage ??
                                    ''),
                            gaplessPlayback: true,
                            boxFit: BoxFit.cover,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xffffab07),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: tablet.value ? 54.w : 12.w,
                                      vertical: 4.h),
                                  child: ReusableText(
                                    textAlign: TextAlign.center,
                                    text: _form.value.product[index].category,
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12.w),
                                  ),
                                  padding: EdgeInsets.all(2.w),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text:
                                            "Fabric Name: ${_form.value.product[index].fabricName}",
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        maxLines: 2,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                      SizedBox(height: 4.h),
                                      ReusableText(
                                        text:
                                            "Fabric Material: ${_form.value.product[index].fabricMaterial}",
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        maxLines: 1,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                      SizedBox(height: 4.h),
                                      ReusableText(
                                        text:
                                            "Quantity: ${_form.value.product[index].fabricQuantiy}/${_form.value.product[index].quanityType ?? 'mtr'}",
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        maxLines: 1,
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
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _togglEmbroidery(index),
                              child: Container(
                                height: 24.w,
                                color: Colors.transparent,
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () => _togglEmbroidery(index),
                                      child: Container(
                                        width: 24.w,
                                        height: 24.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(6.r),
                                        ),
                                        child: Transform.scale(
                                          scale: tablet.value ? 1.6 : 0.9,
                                          child: Checkbox(
                                            activeColor: AppColor.pinkButton,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                            ),
                                            side: BorderSide(
                                              color: AppColor.pinkButton,
                                              width: 1.w,
                                            ),
                                            value: _form.value.product[index]
                                                    .embroidery ==
                                                true,
                                            onChanged: (val) {
                                              _togglEmbroidery(index);
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    ReusableText(
                                      text: 'Embroidery',
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff0E0E0E),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _toggleDyer(index),
                              child: Container(
                                height: 24.w,
                                color: Colors.transparent,
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () => _toggleDyer(index),
                                      child: Container(
                                        width: 24.w,
                                        height: 24.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(6.r),
                                        ),
                                        child: Transform.scale(
                                          scale: tablet.value ? 1.6 : 0.9,
                                          child: Checkbox(
                                            activeColor: AppColor.pinkButton,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                            ),
                                            side: BorderSide(
                                              color: AppColor.pinkButton,
                                              width: 1.w,
                                            ),
                                            value: _form.value.product[index]
                                                    .dyer ==
                                                true,
                                            onChanged: (val) {
                                              _toggleDyer(index);
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    ReusableText(
                                      text: 'Dyeing',
                                      fontSize: tablet.value ? 16.sp : 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff0E0E0E),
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
                      GestureDetector(
                        onTap: () => _togglePriceBreakup(index),
                        child: Container(
                          height: 24.w,
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ReusableText(
                                text: 'Price Breakup',
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff0E0E0E),
                              ),
                              SizedBox(
                                width: 8.w,
                              ),
                              GestureDetector(
                                onTap: () => _togglePriceBreakup(index),
                                child: Container(
                                  width: 24.w,
                                  height: 24.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  child: Transform.scale(
                                    scale: tablet.value ? 1.6 : 0.9,
                                    child: Checkbox(
                                      activeColor: AppColor.pinkButton,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.r),
                                      ),
                                      side: BorderSide(
                                        color: AppColor.pinkButton,
                                        width: 1.w,
                                      ),
                                      value: _form.value.product[index]
                                              .priceBreakup ==
                                          true,
                                      onChanged: (bool? value) {
                                        _togglePriceBreakup(index);
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      HookBuilder(
                        builder: (context) {
                          final controller = useTextEditingController();
                          final isUserTyping = useState<bool>(false);

                          useEffect(() {
                            if (isUserTyping.value) return null;

                            if (_form.value.product[index].priceBreakup) {
                              double sum = 0;
                              if (_form.value.product[index]
                                      .priceBreakupFields !=
                                  null) {
                                for (var f in _form
                                    .value.product[index].priceBreakupFields!) {
                                  sum += f.price ?? 0;
                                }
                              }
                              final newText = sum > 0 ? sum.toString() : '';
                              if (controller.text != newText) {
                                controller.text = newText;
                              }
                            } else {
                              double? priceToShow =
                                  _form.value.product[index].basePrice ??
                                      _form.value.product[index].price;
                              if (priceToShow != null && priceToShow > 0) {
                                final newText = priceToShow.toString();
                                if (controller.text != newText) {
                                  controller.text = newText;
                                }
                              } else if (controller.text.isNotEmpty) {
                                controller.text = '';
                              }
                            }
                            return null;
                          }, [
                            _form.value.product[index].basePrice,
                            _form.value.product[index].price,
                            _form.value.product[index].priceBreakup,
                            if (_form.value.product[index].priceBreakupFields !=
                                null)
                              ..._form.value.product[index].priceBreakupFields!
                                  .map((f) => f.price ?? 0),
                          ]);

                          return ReusableTextField(
                            boderRadius: 12.r,
                            controller: controller,
                            validationType:
                                TextFormFieldInputValidationType.Number,
                            keyboard:
                                TextInputType.numberWithOptions(decimal: true),
                            hintText: 'Enter Price',
                            textStyle: TextStyle(
                              fontSize: tablet.value ? 18.sp : 16.sp,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            prefixIcon: Container(
                              width: 40.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(),
                              child: Text(
                                "₹",
                                style: TextStyle(
                                  color: AppColor.pinkButton,
                                  fontWeight: FontWeight.w500,
                                  fontSize: tablet.value ? 22.sp : 20.sp,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.w, vertical: 16.h),
                            focusedBorderColor: AppColor.pinkButton,
                            color: AppColor.pinkButton,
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
                            readOnly: _form.value.product[index].priceBreakup,
                            onChanged: (text) {
                              if (_form.value.product[index].priceBreakup)
                                return;
                              isUserTyping.value = true;

                              if (text.isEmpty) {
                                _form.value.product[index].basePrice = null;
                                _form.value.product[index].price = null;
                                _form.value.product[index].rate = null;
                                _form.value.product[index].total = null;
                              } else {
                                final cleanText = text
                                    .replaceAll(",", "")
                                    .replaceAll(" ", "");
                                double? basePrice;
                                try {
                                  basePrice = double.tryParse(cleanText);
                                } catch (e) {
                                  basePrice = null;
                                }

                                if (basePrice != null) {
                                  _form.value.product[index].basePrice =
                                      basePrice;

                                  if (!_form
                                      .value.product[index].priceBreakup) {
                                    _form.value.product[index].price =
                                        basePrice;
                                    _form.value.product[index].rate = basePrice;
                                    _form.value.product[index].total =
                                        basePrice;
                                  } else {
                                    _recalculateProductTotal(index, _form);
                                  }
                                }
                              }

                              final orderProducts = QuickOrderFormState()
                                  .order
                                  .value
                                  .orderProduct;
                              if (orderProducts != null) {
                                final orderProductIndex =
                                    orderProducts.indexWhere(
                                  (e) => e.id == _form.value.product[index].id,
                                );
                                if (orderProductIndex != -1) {
                                  orderProducts[orderProductIndex].price =
                                      _form.value.product[index].price;
                                  QuickOrderFormState().order.notifyListeners();
                                }
                              }

                              _form.notifyListeners();

                              Future.delayed(Duration(milliseconds: 100), () {
                                isUserTyping.value = false;
                              });
                            },
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d*')),
                            ],
                          );
                        },
                      ),
                      if (_form.value.product[index].priceBreakup &&
                          _form.value.product[index].priceBreakupFields !=
                              null &&
                          _form.value.product[index].priceBreakupFields!
                              .isNotEmpty) ...[
                        SizedBox(height: 10.h),
                        ..._form.value.product[index].priceBreakupFields!
                            .where((f) {
                          final customerImg =
                              _form.value.product[index].customerOwnFabricImage;
                          final hasFabricImage = ((customerImg != null &&
                              customerImg.isNotEmpty &&
                              customerImg.toLowerCase() != 'null' &&
                              customerImg.toLowerCase() != 'na'));
                          if (f.name == 'Fabric Price' && hasFabricImage) {
                            return false;
                          }
                          return true;
                        }).map((f) {
                          final currentIndex = _form
                              .value.product[index].priceBreakupFields!
                              .indexOf(f);
                          return HookBuilder(builder: (context) {
                            var isFixedField = useState<bool>(false);
                            final fieldNameController =
                                useTextEditingController();
                            final fieldPriceController =
                                useTextEditingController();
                            final isUserTypingPrice = useState<bool>(false);

                            useEffect(() {
                              if (isUserTypingPrice.value) return null;

                              Future.microtask(() {
                                fieldNameController.text = f.name;
                                final isFixed = f.name == 'Fabric Price' ||
                                    f.name == 'Making Charges' ||
                                    f.name == 'Trims Price';

                                if (f.price != null && f.price! > 0) {
                                  fieldPriceController.text =
                                      f.price.toString();
                                } else {
                                  fieldPriceController.text = '';
                                }

                                isFixedField.value = isFixed;
                              });
                              return null;
                            }, [f.name, f.price]);
                            return Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: isFixedField.value
                                        ? Container(
                                            height: tablet.value ? 56.h : 47.h,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Color(0xffe8e6ea),
                                                  width: 1.w),
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                            ),
                                            alignment: Alignment.centerLeft,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 12.w),
                                            child: ReusableText(
                                              text: f.name,
                                              maxLines: 2,
                                              textStyle: TextStyle(
                                                fontSize: tablet.value
                                                    ? 14.sp
                                                    : 12.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black,
                                              ),
                                            ),
                                          )
                                        : SizedBox(
                                            child: ReusableTextField(
                                              controller: fieldNameController,
                                              textFormFiledHeight:
                                                  tablet.value ? 62.h : 47.h,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 6.w,
                                                      vertical: 6.h),
                                              textStyle: TextStyle(
                                                fontSize: 12.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w400,
                                                color: Colors.black,
                                              ),
                                              hintText: "Enter Name",
                                              hintStyle: TextStyle(
                                                fontSize: tablet.value
                                                    ? 14.sp
                                                    : 12.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff8C8C8C),
                                              ),
                                              onChanged: (text) {
                                                _form
                                                    .value
                                                    .product[index]
                                                    .priceBreakupFields![
                                                        currentIndex]
                                                    .name = text;
                                                _form.notifyListeners();
                                              },
                                            ),
                                          ),
                                  ),
                                  SizedBox(width: 6.w),
                                  Expanded(
                                    child: SizedBox(
                                      child: ReusableTextField(
                                        textFormFiledHeight:
                                            tablet.value ? 62.h : 47.h,
                                        controller: fieldPriceController,
                                        inputType:
                                            TextInputType.numberWithOptions(
                                                decimal: true),
                                        textStyle: TextStyle(
                                          fontSize: 12.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                        hintText: 'Enter Price',
                                        hintStyle: TextStyle(
                                          fontSize:
                                              tablet.value ? 14.sp : 12.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff8C8C8C),
                                        ),
                                        onChanged: (text) {
                                          isUserTypingPrice.value = true;

                                          final cleanText = text
                                              .replaceAll(",", "")
                                              .replaceAll(" ", "");
                                          double? price;
                                          try {
                                            price = text.isEmpty
                                                ? 0
                                                : double.tryParse(cleanText);
                                          } catch (e) {
                                            price = 0;
                                          }

                                          _form
                                              .value
                                              .product[index]
                                              .priceBreakupFields![currentIndex]
                                              .price = price ?? 0;

                                          _form.notifyListeners();

                                          Future.delayed(
                                              Duration(milliseconds: 100), () {
                                            isUserTypingPrice.value = false;
                                          });
                                        },
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'^\d*\.?\d*')),
                                        ],
                                        suffixIconConstraints: BoxConstraints(
                                          maxWidth: 26.w,
                                          minWidth: 10.w,
                                          maxHeight: 47.h,
                                          minHeight: 24.h,
                                        ),
                                        suffixIcon: GestureDetector(
                                          onTap: () {
                                            if (isFixedField.value) {
                                              _form
                                                  .value
                                                  .product[index]
                                                  .priceBreakupFields![
                                                      currentIndex]
                                                  .price = 0;
                                            } else {
                                              final orderProductIndex =
                                                  QuickOrderFormState()
                                                          .order
                                                          .value
                                                          .orderProduct
                                                          ?.indexWhere((e) =>
                                                              e.id ==
                                                              _form
                                                                  .value
                                                                  .product[
                                                                      index]
                                                                  .id) ??
                                                      -1;
                                              _form.value.product[index]
                                                  .priceBreakupFields!
                                                  .remove(f);
                                              if (orderProductIndex != -1) {
                                                QuickOrderFormState()
                                                        .order
                                                        .value
                                                        .orderProduct![
                                                            orderProductIndex]
                                                        .priceBreakupFields =
                                                    List.from(_form
                                                            .value
                                                            .product[index]
                                                            .priceBreakupFields ??
                                                        []);
                                              }
                                            }

                                            _form.notifyListeners();
                                          },
                                          child: Container(
                                            color: Colors.transparent,
                                            height: 47.h,
                                            width: 24.w,
                                            child: ReusableCloseIcon(
                                              size: 20.sp,
                                              onTap: () {
                                                if (isFixedField.value) {
                                                  _form
                                                      .value
                                                      .product[index]
                                                      .priceBreakupFields![
                                                          currentIndex]
                                                      .price = 0;
                                                } else {
                                                  final orderProductIndex =
                                                      QuickOrderFormState()
                                                              .order
                                                              .value
                                                              .orderProduct
                                                              ?.indexWhere((e) =>
                                                                  e.id ==
                                                                  _form
                                                                      .value
                                                                      .product[
                                                                          index]
                                                                      .id) ??
                                                          -1;
                                                  _form.value.product[index]
                                                      .priceBreakupFields!
                                                      .remove(f);
                                                  if (orderProductIndex != -1) {
                                                    QuickOrderFormState()
                                                            .order
                                                            .value
                                                            .orderProduct![
                                                                orderProductIndex]
                                                            .priceBreakupFields =
                                                        List.from(_form
                                                                .value
                                                                .product[index]
                                                                .priceBreakupFields ??
                                                            []);
                                                  }
                                                }

                                                _form.notifyListeners();
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          });
                        }).toList(),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ReusableCloseIcon(
                            icon: Entypo.add_to_list,
                            onTap: () {
                              final defaultNames = [
                                'Fabric Price',
                                'Making Charges',
                                'Trims Price'
                              ];
                              final currentFields = _form.value.product[index]
                                      .priceBreakupFields ??
                                  [];
                              final existingNames =
                                  currentFields.map((f) => f.name).toList();

                              final img =
                                  _form.value.product[index].fabricImage;
                              final ownImg = _form
                                  .value.product[index].customerOwnFabricImage;
                              final hasFabricImage = ((img != null &&
                                      img.isNotEmpty &&
                                      img.toLowerCase() != 'null' &&
                                      img.toLowerCase() != 'na') ||
                                  (ownImg != null &&
                                      ownImg.isNotEmpty &&
                                      ownImg.toLowerCase() != 'null' &&
                                      ownImg.toLowerCase() != 'na'));

                              String? nextFieldName;
                              for (final name in defaultNames) {
                                if (!existingNames.contains(name)) {
                                  if (name == 'Fabric Price' && hasFabricImage)
                                    continue;
                                  nextFieldName = name;
                                  break;
                                }
                              }

                              if (nextFieldName == null ||
                                  nextFieldName.isEmpty) {
                                _form.value.product[index].priceBreakupFields
                                    ?.add(
                                  PriceBreakupField(
                                    name: '',
                                    price: null,
                                  ),
                                );
                              } else {
                                if (!existingNames.contains(nextFieldName)) {
                                  _form.value.product[index].priceBreakupFields
                                      ?.add(
                                    PriceBreakupField(
                                      name: nextFieldName,
                                      price: null,
                                    ),
                                  );
                                }
                              }

                              final orderProductIndex = QuickOrderFormState()
                                      .order
                                      .value
                                      .orderProduct
                                      ?.indexWhere((e) =>
                                          e.id ==
                                          _form.value.product[index].id) ??
                                  -1;
                              if (orderProductIndex != -1) {
                                QuickOrderFormState()
                                    .order
                                    .value
                                    .orderProduct![orderProductIndex]
                                    .priceBreakupFields = List.from(_form.value
                                        .product[index].priceBreakupFields ??
                                    []);
                              }
                              _form.notifyListeners();
                            },
                          ),
                        ),
                      ]
                    ],
                  ),
                ),
              );
            },
          ),
          SizedBox(
            height: 15.h,
          )
        ],
      ),
    );
  }
}
