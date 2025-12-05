part of 'bill_invoice_globle.dart';

class AlterationdOrder extends HookWidget with ValidationMixin {
  const AlterationdOrder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(form);
    final tablet = useListenable(isTablet);
    void _togglePriceBreakup(int index) {
      final value = !_form.value.alterProduct[index].priceBreakup;
      _form.value.alterProduct[index].priceBreakup = value;

      if (value) {
        final categories = _form.value.alterProduct[index].categories;
        final fabricImage = (categories != null &&
                categories.isNotEmpty &&
                categories.first.alterFrontImages != null &&
                categories.first.alterFrontImages!.isNotEmpty)
            ? categories.first.alterFrontImages!.first
            : null;
        final hasStoreFabricImage = fabricImage != null &&
            fabricImage.isNotEmpty &&
            fabricImage.toLowerCase() != 'null' &&
            fabricImage.toLowerCase() != 'na';
        _form.value.alterProduct[index].priceBreakupFields ??= [];
        if (_form.value.alterProduct[index].priceBreakupFields!.isEmpty) {
          _form.value.alterProduct[index].priceBreakupFields!.add(
            PriceBreakupField(
              name: hasStoreFabricImage ? 'Fabric Price' : 'Making Charges',
              price: 0,
            ),
          );
        }

        _form.value.alterProduct[index].basePrice = 0;
        _form.value.alterProduct[index].price = 0;
        _form.value.alterProduct[index].rate = 0;
        _form.value.alterProduct[index].total = 0;
      } else {
        final prevBase = _form.value.alterProduct[index].previousBasePrice ?? 0;
        _form.value.alterProduct[index].basePrice = prevBase;
        _form.value.alterProduct[index].price = prevBase;
        _form.value.alterProduct[index].rate = prevBase;
        _form.value.alterProduct[index].total = prevBase;
        _form.value.alterProduct[index].priceBreakupFields = null;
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
            separatorBuilder: (context, index) => SizedBox(
              height: 20.h,
            ),
            itemCount: _form.value.alterProduct.length,
            itemBuilder: (context, index) {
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.all(12.w),
                                height: tablet.value ? 52.h : 48.h,
                                width: 280.w,
                                decoration: BoxDecoration(
                                  color: Color(0xffFFAB07),
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: ReusableText(
                                  text: _form
                                      .value.alterProduct[index].productName,
                                  fontSize: tablet.value ? 20.sp : 18.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xffFFFFFF),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              if (_form.value.alterProduct[index].categories !=
                                      null &&
                                  _form.value.alterProduct[index].categories!
                                      .first.alterFrontImages!.isNotEmpty) ...[
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: 'Front',
                                          fontSize:
                                              tablet.value ? 18.sp : 16.sp,
                                          textAlign: TextAlign.start,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w600,
                                          maxLines: 1,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        ReusableImage(
                                          imageUrl: _form
                                              .value
                                              .alterProduct[index]
                                              .categories!
                                              .first
                                              .alterFrontImages![0],
                                          boxFit: BoxFit.cover,
                                          height: tablet.value ? 120.h : 97.h,
                                          width: tablet.value ? 120.w : 97.w,
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    if (_form
                                            .value
                                            .alterProduct[index]
                                            .categories!
                                            .first
                                            .alterFrontImages!
                                            .length >
                                        1)
                                      Row(
                                        children: [
                                          ReusableImage(
                                            imageUrl: _form
                                                .value
                                                .alterProduct[index]
                                                .categories!
                                                .first
                                                .alterFrontImages![1],
                                            boxFit: BoxFit.cover,
                                            height: 46.h,
                                            width: 47.w,
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          if (_form
                                                  .value
                                                  .alterProduct[index]
                                                  .categories!
                                                  .first
                                                  .alterFrontImages!
                                                  .length >
                                              2)
                                            Stack(
                                              children: [
                                                ReusableImage(
                                                  imageUrl: _form
                                                      .value
                                                      .alterProduct[index]
                                                      .categories!
                                                      .first
                                                      .alterFrontImages![2],
                                                  boxFit: BoxFit.cover,
                                                  height: 46.h,
                                                  width: 47.w,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                ),
                                                if (_form
                                                        .value
                                                        .alterProduct[index]
                                                        .categories!
                                                        .first
                                                        .alterFrontImages!
                                                        .length >
                                                    3)
                                                  Container(
                                                    height: 46.h,
                                                    width: 47.w,
                                                    decoration: BoxDecoration(
                                                      color: Colors.black
                                                          .withValues(
                                                              alpha: 0.5),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    child: Center(
                                                      child: ReusableText(
                                                        text:
                                                            '+${_form.value.alterProduct[index].categories!.first.alterFrontImages!.length - 3}',
                                                        color: AppColor.white,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 16.sp,
                                                      ),
                                                    ),
                                                  )
                                              ],
                                            ),
                                        ],
                                      ),
                                  ],
                                )
                              ],
                              if (_form.value.alterProduct[index].categories !=
                                      null &&
                                  _form.value.alterProduct[index].categories!
                                      .first.alterbackImages!.isNotEmpty) ...[
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: 'Back',
                                          fontSize:
                                              tablet.value ? 18.sp : 16.sp,
                                          textAlign: TextAlign.start,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w600,
                                          maxLines: 1,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        ReusableImage(
                                          imageUrl: _form
                                              .value
                                              .alterProduct[index]
                                              .categories!
                                              .first
                                              .alterbackImages![0],
                                          boxFit: BoxFit.cover,
                                          height: tablet.value ? 120.h : 97.h,
                                          width: tablet.value ? 120.h : 97.w,
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    if (_form
                                            .value
                                            .alterProduct[index]
                                            .categories!
                                            .first
                                            .alterbackImages!
                                            .length >
                                        1)
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 27.h,
                                          ),
                                          ReusableImage(
                                            imageUrl: _form
                                                .value
                                                .alterProduct[index]
                                                .categories!
                                                .first
                                                .alterbackImages![1],
                                            boxFit: BoxFit.cover,
                                            height: tablet.value ? 120.h : 46.h,
                                            width: tablet.value ? 120.w : 47.w,
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          if (_form
                                                  .value
                                                  .alterProduct[index]
                                                  .categories!
                                                  .first
                                                  .alterbackImages!
                                                  .length >
                                              2)
                                            Stack(
                                              children: [
                                                ReusableImage(
                                                  imageUrl: _form
                                                      .value
                                                      .alterProduct[index]
                                                      .categories!
                                                      .first
                                                      .alterbackImages![2],
                                                  boxFit: BoxFit.cover,
                                                  height: tablet.value
                                                      ? 120.h
                                                      : 46.h,
                                                  width: tablet.value
                                                      ? 120.w
                                                      : 47.w,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                ),
                                                if (_form
                                                        .value
                                                        .alterProduct[index]
                                                        .categories!
                                                        .first
                                                        .alterbackImages!
                                                        .length >
                                                    3)
                                                  Container(
                                                    height: tablet.value
                                                        ? 120.h
                                                        : 46.h,
                                                    width: tablet.value
                                                        ? 120.w
                                                        : 47.w,
                                                    decoration: BoxDecoration(
                                                      color: Colors.black
                                                          .withValues(
                                                              alpha: 0.5),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    child: Center(
                                                      child: ReusableText(
                                                        text:
                                                            '+${_form.value.alterProduct[index].categories!.first.alterbackImages!.length - 3}',
                                                        color: AppColor.white,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: tablet.value
                                                            ? 18.sp
                                                            : 16.sp,
                                                      ),
                                                    ),
                                                  )
                                              ],
                                            ),
                                        ],
                                      ),
                                  ],
                                )
                              ]
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () => _togglePriceBreakup(index),
                                child: Container(
                                  height: 24.w,
                                  color: Colors.transparent,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Price Breakup",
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
                                              value: _form
                                                      .value
                                                      .alterProduct[index]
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
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          ReusableText(
                            text: 'Total Amount',
                            fontSize: tablet.value ? 20 : 14.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Container(
                            width: double.maxFinite,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HookBuilder(
                                  builder: (context) {
                                    final controller =
                                        useTextEditingController();
                                    final isUserTyping = useState<bool>(false);

                                    useEffect(() {
                                      if (isUserTyping.value) return null;

                                      if (_form.value.alterProduct[index]
                                          .priceBreakup) {
                                        // Show sum of breakup fields
                                        double sum = 0;
                                        if (_form.value.alterProduct[index]
                                                .priceBreakupFields !=
                                            null) {
                                          for (var f in _form
                                              .value
                                              .alterProduct[index]
                                              .priceBreakupFields!) {
                                            sum += f.price ?? 0;
                                          }
                                        }
                                        final newText =
                                            sum > 0 ? sum.toString() : '';
                                        if (controller.text != newText) {
                                          controller.text = newText;
                                        }
                                      } else {
                                        double? priceToShow = _form
                                                .value
                                                .alterProduct[index]
                                                .basePrice ??
                                            _form.value.alterProduct[index]
                                                .price;
                                        if (priceToShow != null &&
                                            priceToShow > 0) {
                                          final newText =
                                              priceToShow.toString();
                                          if (controller.text != newText) {
                                            controller.text = newText;
                                          }
                                        } else if (controller.text.isNotEmpty) {
                                          controller.text = '';
                                        }
                                      }
                                      return null;
                                    }, [
                                      _form.value.alterProduct[index].basePrice,
                                      _form.value.alterProduct[index].price,
                                      _form.value.alterProduct[index]
                                          .priceBreakup,
                                      if (_form.value.alterProduct[index]
                                              .priceBreakupFields !=
                                          null)
                                        ..._form.value.alterProduct[index]
                                            .priceBreakupFields!
                                            .map((f) => f.price ?? 0),
                                    ]);

                                    return ReusableTextField(
                                      boderRadius: 12.r,
                                      controller: controller,
                                      validationType:
                                          TextFormFieldInputValidationType
                                              .Number,
                                      keyboard: TextInputType.numberWithOptions(
                                          decimal: true),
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
                                            fontSize:
                                                tablet.value ? 22.sp : 20.sp,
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
                                        borderRadius:
                                            BorderRadius.circular(15.w),
                                        borderSide: BorderSide(
                                          width: 1.w,
                                          color: Color(0xffe8e6ea),
                                        ),
                                      ),
                                      readOnly: _form.value.alterProduct[index]
                                          .priceBreakup,
                                      onChanged: (text) {
                                        if (_form.value.alterProduct[index]
                                            .priceBreakup) return;
                                        isUserTyping.value = true;
                                        if (text.isEmpty) {
                                          _form.value.alterProduct[index]
                                              .basePrice = null;
                                          _form.value.alterProduct[index]
                                              .price = null;
                                          _form.value.alterProduct[index].rate =
                                              0.0;
                                          _form.value.alterProduct[index]
                                              .total = 0.0;
                                        } else {
                                          final cleanText = text
                                              .replaceAll(",", "")
                                              .replaceAll(" ", "");
                                          double? basePrice =
                                              double.tryParse(cleanText);

                                          if (basePrice != null) {
                                            _form.value.alterProduct[index]
                                                .basePrice = basePrice;
                                            if (!_form.value.alterProduct[index]
                                                .priceBreakup) {
                                              _form.value.alterProduct[index]
                                                  .price = basePrice;
                                              _form.value.alterProduct[index]
                                                  .rate = basePrice;
                                              _form.value.alterProduct[index]
                                                  .total = basePrice;
                                            } else {
                                              // This branch is not needed, as the field is readOnly when priceBreakup is true
                                            }
                                          }
                                        }
                                        _form.notifyListeners();
                                        Future.delayed(
                                            Duration(milliseconds: 100), () {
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
                                SizedBox(height: 12),
                                if (_form.value.alterProduct[index]
                                            .priceBreakup ==
                                        true &&
                                    _form.value.alterProduct[index]
                                            .priceBreakupFields !=
                                        null &&
                                    _form.value.alterProduct[index]
                                        .priceBreakupFields!.isNotEmpty) ...[
                                  SizedBox(height: 10.h),
                                  ..._form.value.alterProduct[index]
                                      .priceBreakupFields!
                                      .where((f) {
                                        // Only show 'Fabric Price' if store fabricImage is present
                                        final categories = _form.value
                                            .alterProduct[index].categories;
                                        final fabricImage =
                                            (categories != null &&
                                                    categories.isNotEmpty &&
                                                    categories.first
                                                            .alterFrontImages !=
                                                        null &&
                                                    categories
                                                        .first
                                                        .alterFrontImages!
                                                        .isNotEmpty)
                                                ? categories.first
                                                    .alterFrontImages!.first
                                                : null;
                                        final hasStoreFabricImage =
                                            fabricImage != null &&
                                                fabricImage.isNotEmpty &&
                                                fabricImage.toLowerCase() !=
                                                    'null' &&
                                                fabricImage.toLowerCase() !=
                                                    'na';
                                        if (f.name == 'Fabric Price' &&
                                            !hasStoreFabricImage) {
                                          return false;
                                        }
                                        return true;
                                      })
                                      .toList()
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                        final f = entry.value;
                                        final currentIndex = entry.key;
                                        return HookBuilder(
                                          builder: (context) {
                                            final fieldNameController =
                                                useTextEditingController();
                                            final fieldPriceController =
                                                useTextEditingController();
                                            final isUserTypingPrice =
                                                useState<bool>(false);
                                            var isFixedField =
                                                useState<bool>(false);

                                            useEffect(() {
                                              if (isUserTypingPrice.value)
                                                return null;

                                              fieldNameController.text = f.name;

                                              final isFixed = f.name ==
                                                      'Fabric Price' ||
                                                  f.name == 'Making Charges' ||
                                                  f.name == 'Trims Price';
                                              isFixedField.value = isFixed;

                                              if (f.price != null &&
                                                  f.price != 0) {
                                                fieldPriceController.text =
                                                    f.price.toString();
                                              } else {
                                                fieldPriceController.text = '';
                                              }
                                              return null;
                                            }, [f.name, f.price]);

                                            return Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 10.h),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: isFixedField.value
                                                        ? Container(
                                                            height: 47.h,
                                                            decoration:
                                                                BoxDecoration(
                                                              border: Border.all(
                                                                  color: Color(
                                                                      0xffe8e6ea),
                                                                  width: 1.w),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          4.r),
                                                            ),
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        12.w),
                                                            child: ReusableText(
                                                              text: f.name,
                                                              maxLines: 2,
                                                              textStyle:
                                                                  TextStyle(
                                                                fontSize: 12.sp,
                                                                fontFamily:
                                                                    AppFont
                                                                        .poppins,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          )
                                                        : SizedBox(
                                                            child:
                                                                ReusableTextField(
                                                              controller:
                                                                  fieldNameController,
                                                              textFormFiledHeight:
                                                                  47.h,
                                                              contentPadding:
                                                                  EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          6.w,
                                                                      vertical:
                                                                          6.h),
                                                              textStyle:
                                                                  TextStyle(
                                                                fontSize: 12.sp,
                                                                fontFamily:
                                                                    AppFont
                                                                        .poppins,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                              hintText:
                                                                  "Enter Name",
                                                              hintStyle:
                                                                  TextStyle(
                                                                fontSize: 12.sp,
                                                                fontFamily:
                                                                    AppFont
                                                                        .poppins,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Color(
                                                                    0xff8C8C8C),
                                                              ),
                                                              onChanged:
                                                                  (text) {
                                                                _form
                                                                    .value
                                                                    .alterProduct[
                                                                        index]
                                                                    .priceBreakupFields![
                                                                        currentIndex]
                                                                    .name = text;
                                                                _form
                                                                    .notifyListeners();
                                                              },
                                                            ),
                                                          ),
                                                  ),
                                                  SizedBox(width: 6.w),
                                                  Expanded(
                                                    child: SizedBox(
                                                      child: Stack(
                                                        clipBehavior: Clip.none,
                                                        children: [
                                                          ReusableTextField(
                                                            textFormFiledHeight:
                                                                47.h,
                                                            controller:
                                                                fieldPriceController,
                                                            inputType: TextInputType
                                                                .numberWithOptions(
                                                                    decimal:
                                                                        true),
                                                            textStyle:
                                                                TextStyle(
                                                              fontSize: 12.sp,
                                                              fontFamily:
                                                                  AppFont
                                                                      .poppins,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                            hintText:
                                                                'Enter Price',
                                                            hintStyle:
                                                                TextStyle(
                                                              fontSize: 12.sp,
                                                              fontFamily:
                                                                  AppFont
                                                                      .poppins,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: Color(
                                                                  0xff8C8C8C),
                                                            ),
                                                            onChanged: (text) {
                                                              isUserTypingPrice
                                                                  .value = true;
                                                              final cleanText = text
                                                                  .replaceAll(
                                                                      ",", "")
                                                                  .replaceAll(
                                                                      " ", "");
                                                              _form
                                                                  .value
                                                                  .alterProduct[
                                                                      index]
                                                                  .priceBreakupFields![
                                                                      currentIndex]
                                                                  .price = cleanText
                                                                      .isEmpty
                                                                  ? null
                                                                  : double.tryParse(
                                                                      cleanText);
                                                              double totalPrice = _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .basePrice ??
                                                                  0;
                                                              _form
                                                                  .value
                                                                  .alterProduct[
                                                                      index]
                                                                  .priceBreakupFields!
                                                                  .forEach((f) {
                                                                totalPrice +=
                                                                    f.price ??
                                                                        0;
                                                              });
                                                              _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .price =
                                                                  totalPrice;
                                                              _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .rate =
                                                                  totalPrice;
                                                              _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .total =
                                                                  totalPrice;
                                                              _form
                                                                  .notifyListeners();
                                                              Future.delayed(
                                                                  Duration(
                                                                      milliseconds:
                                                                          100),
                                                                  () {
                                                                isUserTypingPrice
                                                                        .value =
                                                                    false;
                                                              });
                                                            },
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .allow(RegExp(
                                                                      r'^\d*\.?\d*')),
                                                            ],
                                                          ),
                                                          Positioned(
                                                            top: -5.h,
                                                            right: -5.w,
                                                            child:
                                                                ReusableCloseIcon(
                                                              size: 20.sp,
                                                              onTap: () {
                                                                if (isFixedField
                                                                    .value) {
                                                                  _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .priceBreakupFields![
                                                                          currentIndex]
                                                                      .price = 0;
                                                                } else {
                                                                  _form
                                                                      .value
                                                                      .alterProduct[
                                                                          index]
                                                                      .priceBreakupFields!
                                                                      .removeAt(
                                                                          currentIndex);
                                                                }

                                                                double totalPrice = _form
                                                                        .value
                                                                        .alterProduct[
                                                                            index]
                                                                        .basePrice ??
                                                                    0;
                                                                _form
                                                                    .value
                                                                    .alterProduct[
                                                                        index]
                                                                    .priceBreakupFields!
                                                                    .forEach(
                                                                        (f) {
                                                                  totalPrice +=
                                                                      f.price ??
                                                                          0;
                                                                });
                                                                _form
                                                                        .value
                                                                        .alterProduct[
                                                                            index]
                                                                        .price =
                                                                    totalPrice;
                                                                _form
                                                                        .value
                                                                        .alterProduct[
                                                                            index]
                                                                        .rate =
                                                                    totalPrice;
                                                                _form
                                                                        .value
                                                                        .alterProduct[
                                                                            index]
                                                                        .total =
                                                                    totalPrice;
                                                                _form
                                                                    .notifyListeners();
                                                              },
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      })
                                      .toList(),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ReusableCloseIcon(
                                      icon: Entypo.add_to_list,
                                      onTap: () {
                                        final currentFields = _form
                                                .value
                                                .alterProduct[index]
                                                .priceBreakupFields ??
                                            [];
                                        final existingNames = currentFields
                                            .map((f) => f.name)
                                            .toList();
                                        final defaultNames = [
                                          'Fabric Price',
                                          'Making Charges',
                                          'Trims Price'
                                        ];

                                        // Extract store fabric image from categories
                                        final categories = _form.value
                                            .alterProduct[index].categories;
                                        final fabricImage =
                                            (categories != null &&
                                                    categories.isNotEmpty &&
                                                    categories.first
                                                            .alterFrontImages !=
                                                        null &&
                                                    categories
                                                        .first
                                                        .alterFrontImages!
                                                        .isNotEmpty)
                                                ? categories.first
                                                    .alterFrontImages!.first
                                                : null;
                                        final hasStoreFabricImage =
                                            fabricImage != null &&
                                                fabricImage.isNotEmpty &&
                                                fabricImage.toLowerCase() !=
                                                    'null' &&
                                                fabricImage.toLowerCase() !=
                                                    'na';

                                        // Find the next field that is not present and is allowed
                                        String? nextFieldName;
                                        for (final name in defaultNames) {
                                          if (!existingNames.contains(name)) {
                                            if (name == 'Fabric Price' &&
                                                !hasStoreFabricImage)
                                              continue; // skip Fabric Price if store fabric image is not present
                                            nextFieldName = name;
                                            break;
                                          }
                                        }

                                        if (nextFieldName == null ||
                                            nextFieldName.isEmpty) {
                                          // All default fields are present, always add a custom field (allow multiple empty custom fields)
                                          currentFields.add(PriceBreakupField(
                                            name: '',
                                            price: null,
                                          ));
                                        } else {
                                          // Add the next default field only if it doesn't already exist
                                          if (!existingNames
                                              .contains(nextFieldName)) {
                                            currentFields.add(PriceBreakupField(
                                              name: nextFieldName,
                                              price: null,
                                            ));
                                          }
                                        }
                                        _form.notifyListeners();
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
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
