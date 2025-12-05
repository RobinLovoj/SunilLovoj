part of 'bill_invoice_globle.dart';

class BillInvoicePage extends HookWidget {
  final bool is3DOrder;
  BillInvoicePage({this.is3DOrder = false});

  @override
  Widget build(BuildContext context) {
    var _selectedCheckBox = useState<List<String>>(['Invoice']);
    final tablet = useListenable(isTablet);
    var _showReadymadeOrCustomized = useCallback((int index) {
      switch (index) {
        case 0:
          return true;
        case 4:
          return true;
        case 1:
          return QuickOrderFormState().order.value.orderProduct != null &&
              QuickOrderFormState().order.value.orderProduct!.isNotEmpty;
        case 2:
          return QuickOrderFormState().order.value.orderAlteration != null &&
              QuickOrderFormState().order.value.orderAlteration!.isNotEmpty;
        case 3:
          return ((QuickOrderFormState().order.value.orderAccessories != null &&
                  QuickOrderFormState().order.value.orderAccessories!.isNotEmpty) ||
              (QuickOrderFormState().order.value.orderReadyMade != null &&
                  QuickOrderFormState().order.value.orderReadyMade!.isNotEmpty));
        default:
          return false;
      }
    });

    var _subtotalAmount = useCallback(() {
      double tempPrice = 0;
      if (form.value.product.isNotEmpty) {
        form.value.product.forEach((e) {
          if (e.priceBreakup == true && e.priceBreakupFields != null) {
            tempPrice += e.priceBreakupFields!.fold(0, (sum, f) => sum + (f.price ?? 0));
          } else {
            tempPrice += (e.price ?? 0);
          }
        });
      }
      if (form.value.alterProduct.isNotEmpty) {
        form.value.alterProduct.forEach((e) {
          tempPrice = tempPrice + (e.price ?? 0);
        });
      }
      if (form.value.readymade.readyMade.isNotEmpty) {
        form.value.readymade.readyMade.forEach((e) {
          tempPrice = tempPrice +
              (double.parse(e.productPrice ?? "0") *
                  (e.productSize != null && e.productSize!.entries.isNotEmpty
                      ? e.productSize!.entries.firstOrNull?.value ?? 1
                      : 1));
        });
      }
      if (form.value.readymade.accessories.isNotEmpty) {
        form.value.readymade.accessories.forEach((e) {
          tempPrice = tempPrice + (double.parse(e.accessoriesPrice ?? "0") * int.parse(e.quantity ?? '1'));
        });
      }
      return tempPrice.toStringAsFixed(2);
    });

    var _totalAmount = useCallback(() {
      double tempPrice = double.parse(_subtotalAmount());

      if (!form.value.isRadio && tempPrice > 0) {
        tempPrice = tempPrice + double.parse(form.value.deliveryCostController.text.toString().replaceAll("₹", ""));
      }
      return tempPrice.toStringAsFixed(2);
    });

    Future<bool> _isInternetReallySlow() async {
      try {
        final result = await InternetAddress.lookup('google.com').timeout(Duration(seconds: 3));
        return result.isEmpty || result[0].rawAddress.isEmpty;
      } catch (_) {
        return true;
      }
    }

    void _showSnackMessage(String message, {bool isError = true}) {
      ReusableSnackbar(
        message: message,
        isDefault: !isError,
        isError: isError,
      ).showSnackMessage();
    }

    Future<void> _handle3DOrderBillSuccess() async {
      final order = QuickOrderFormState().order.value;
      final hasCustomer = order.orderCustomer?.id?.isNotEmpty ?? false;
      final hasProducts = order.orderProduct?.isNotEmpty ?? false;
      final hasAlterations = order.orderAlteration?.isNotEmpty ?? false;

      final connectivityResult = await Connectivity().checkConnectivity();
      final isOnline = connectivityResult != ConnectivityResult.none;
      final isSlowOrOffline = !isOnline || await _isInternetReallySlow();

      if (!hasCustomer) {
        _showSnackMessage("Please Fill Order Details First");
        return;
      }

      if (hasProducts || hasAlterations) {
        if (!showComplete(3)) {
          _showSnackMessage("Please Fill Measurements for All Products");
          return;
        }
      }

      if (order.isBill == false) {
        _showSnackMessage("Please Fill the Bill details first");
        return;
      }

      if (isSlowOrOffline) {
        _showSnackMessage("Internet is unavailable or too slow. Order saved offline.", isError: false);
        context.replace('${AppRouteName.homeRouteName}/Designer');
        context.read<DrawerCubit>().changepageCubit(0);
        return;
      }

      // If we reach here, all conditions are met
      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderStatusMarkEvent(
          customerId: order.orderCustomer!.id ?? '',
          status: true,
          context: context,
          is3d: is3DOrder,
          onSuccess: () {
            context.replace('${AppRouteName.homeRouteName}/Designer');
            context.read<DrawerCubit>().changepageCubit(0);
          },
        ),
      );
    }

    void saveBill() {
      final customer = QuickOrderFormState().order.value.orderCustomer!;
      String shippingAddressPincode = form.value.shippingAddressController.text;
      final RegExp pincodeRegex = RegExp(r'\b\d{6}\b');
      final match = pincodeRegex.firstMatch(shippingAddressPincode);

      if (match != null) {
        form.value.pincodeController.text = match.group(0)!;
      } else {
        form.value.pincodeController.text = '';
      }

      final customerSection = CustomerSection(
        customerName: customer.name,
        gender: customer.gender,
        email: customer.email,
        phoneNumber: customer.mobileNumber,
        dateOfBirth: customer.dateOfbirth,
        country: customer.country,
        gstTreatment: form.value.gst,
        business: form.value.gstTreatment == 'Business' ? form.value.gstInController.text : null,
        gstIn: form.value.gstInController.text,
        invoiceNumber: QuickOrderFormState().order.value.orderNumber,
        invoiceDate: form.value.invoiceDateController.text,
        shippingAddress: form.value.shippingAddressController.text,
        billingAddress: form.value.sameAsShipping
            ? form.value.shippingAddressController.text
            : form.value.billingAddressController.text,
        placeOfSupply: form.value.selectedValue,
        urgentOrder: form.value.urgentOrder,
      );

      final coastSection = CoastSection(
        pickupFromStore: form.value.pickFromStore,
        deliveryAddress: form.value.deliveryAddress,
        deliveryCoast: double.tryParse(form.value.deliveryCostController.text.replaceAll("₹", "")) ?? 0,
        coupon: form.value.couponController.text,
        subTotal: double.parse(_subtotalAmount()),
        deliveryCharges: double.tryParse(form.value.deliveryCostController.text.replaceAll("₹", "")) ?? 0,
        couponAmount: 0,
        cgst: 0,
        sgst: 0,
        totalAmount: double.parse(_totalAmount()),
        paymentAdvance: form.value.paymentCostController.text.trim().isNotEmpty
            ? double.parse(form.value.paymentCostController.text.replaceAll("₹", ""))
            : 0,
        pendingAmount: double.parse(_totalAmount()) -
            (form.value.paymentCostController.text.trim().isNotEmpty
                ? double.parse(form.value.paymentCostController.text.replaceAll("₹", ""))
                : 0),
        deliveryDate: form.value.deliveryDateController.text,
        alternationDate: form.value.aternateDateController.text,
        invoice: true,
        measurements: true,
        stylesAndFabrics: true,
      );

      List<ProductSection> productSections = [];

      for (var product in form.value.product) {
        // Calculate total price from price breakup fields
        double fabricPrice = product.priceBreakupFields?.firstWhereOrNull((e) => e.name == 'Fabric Price')?.price ?? 0;
        double makingCharges =
            product.priceBreakupFields?.firstWhereOrNull((e) => e.name == 'Making Charges')?.price ?? 0;
        double trimsPrice = product.priceBreakupFields?.firstWhereOrNull((e) => e.name == 'Trims Price')?.price ?? 0;

        // Get additional prices excluding the main categories
        List<AdditionalPrice> additionalPrices = product.priceBreakupFields
                ?.where((e) => !['Fabric Price', 'Making Charges', 'Trims Price'].contains(e.name))
                .map((e) => AdditionalPrice(
                      name: e.name,
                      price: e.price ?? 0,
                    ))
                .toList() ??
            [];

        Map<String, dynamic> priceBreakupMap = {
          'fabric_price': fabricPrice,
          'making_charges': makingCharges,
          'trims_price': trimsPrice,
        };
        // Add all additional fields
        if (product.priceBreakupFields != null) {
          for (var field in product.priceBreakupFields!) {
            if (!['Fabric Price', 'Making Charges', 'Trims Price'].contains(field.name) && field.name.isNotEmpty) {
              priceBreakupMap[field.name.snakeCase] = field.price ?? 0;
            }
          }
        }

        double totalPrice = product.price ??
            (fabricPrice +
                makingCharges +
                trimsPrice +
                additionalPrices.fold(0, (sum, item) => sum + (item.price ?? 0)));

        productSections.add(ProductSection(
          productId: product.id,
          quantity: product.quantity ?? 1,
          cgst: product.cgst ?? 0,
          sgst: product.sgst ?? 0,
          igst: product.igst ?? 0,
          price: totalPrice,
          priceBreakup: PriceBreakup(
            fabricPrice: fabricPrice,
            makingCharges: makingCharges,
            trimsPrice: trimsPrice,
            additionalPrice: additionalPrices,
          ),
        ));
      }

      for (var readyMade in form.value.readymade.readyMade) {
        double price = double.parse(readyMade.productPrice ?? "0");
        int quantity = readyMade.productSize?.entries.firstOrNull?.value ?? 1;

        productSections.add(ProductSection(
          productId: readyMade.productID,
          quantity: quantity,
          cgst: 0,
          sgst: 0,
          igst: 0,
          price: price * quantity,
        ));
      }

      for (var accessory in form.value.readymade.accessories) {
        double price = double.parse(accessory.accessoriesPrice ?? "0");
        int quantity = int.parse(accessory.quantity ?? '1');

        productSections.add(ProductSection(
          productId: accessory.productID,
          quantity: quantity,
          cgst: 0,
          sgst: 0,
          igst: 0,
          price: price * quantity,
        ));
      }

      // Build helper/embroidery product lists from toggles per product
      final List<String> helperProductIds = [];
      final List<String> embroideryProductIds = [];
      for (var p in form.value.product) {
        if ((p.dyer) == true && (p.id?.isNotEmpty ?? false)) {
          helperProductIds.add(p.id!);
        }
        if ((p.embroidery) == true && (p.id?.isNotEmpty ?? false)) {
          embroideryProductIds.add(p.id!);
        }
      }

      final request = BillandInvoiceRequest(
        customerId: customer.id,
        customersSection: [customerSection],
        coastSection: [coastSection],
        productSection: productSections,
        helperProducts: helperProductIds.isEmpty ? null : helperProductIds,
        embroideryProducts: embroideryProductIds.isEmpty ? null : embroideryProductIds,
      );

      // Debug log final request
      try { debugPrint("[Invoice][REQUEST] ${jsonEncode(request.toJson())}"); } catch (_) {}

      BlocProvider.of<QuickOrderBloc>(context).add(
        QuickOrderSaveBillEvent(
            context: context,
            request: request,
            is3d: is3DOrder,
            onSuccess: is3DOrder ? _handle3DOrderBillSuccess : null),
      );
    }

    bool _isValidPrice(BillProduct product) {
      if (product.priceBreakup == true && product.priceBreakupFields != null) {
        final sum = product.priceBreakupFields!.fold(0.0, (sum, f) => sum + (f.price ?? 0));
        return sum > 0;
      } else {
        return product.price != null && product.price! > 0;
      }
    }

    bool _isValidAlterationPrice(BillAlterationProduct product) {
      if (product.priceBreakup == true && product.priceBreakupFields != null) {
        final sum = product.priceBreakupFields!.fold(0.0, (sum, f) => sum + (f.price ?? 0));
        return sum > 0;
      } else {
        return product.price != null && product.price! > 0;
      }
    }

    bool _validateCustomProductPrices(List<BillProduct> products) {
      if (products.isEmpty) return true;
      return products.every((product) => _isValidPrice(product));
    }

    bool _validateAlterationProductPrices(List<BillAlterationProduct> products) {
      if (products.isEmpty) return true;
      return products.every((product) => _isValidAlterationPrice(product));
    }

    void validateAndSave() {
      final hasCustomProducts = form.value.product.isNotEmpty;
      final hasAlterationProducts = form.value.alterProduct.isNotEmpty;
      final hasReadymadeProducts = form.value.readymade.readyMade.isNotEmpty;
      final hasAccessories = form.value.readymade.accessories.isNotEmpty;

      if (!hasCustomProducts && !hasAlterationProducts && !hasReadymadeProducts && !hasAccessories) {
        ReusableSnackbar(
          message: "Please Add Some Product to Continue",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }

      if ((!hasCustomProducts && !hasAlterationProducts) && (hasReadymadeProducts || hasAccessories)) {
        saveBill();
        return;
      }

      final customProductsValid = _validateCustomProductPrices(form.value.product);
      final alterationProductsValid = _validateAlterationProductPrices(form.value.alterProduct);

      if (!customProductsValid || !alterationProductsValid) {
        ReusableSnackbar(
          message: "Please Add Price for Products",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
        return;
      }
      saveBill();
    }

    useEffect(() {
      Future.microtask(() {
        form.value.alterProduct.clear();
        form.value.product.clear();

        final order = QuickOrderFormState().order.value;

        if (order.orderProduct != null && order.orderProduct!.isNotEmpty) {
          order.orderProduct!.forEach((e) {
            var billProduct = BillProduct.fromJson(e.toJson());
            billProduct.price = e.price;
            billProduct.rate = e.rate;
            billProduct.total = e.total;
            // UI fields: set from price or defaults
            billProduct.basePrice = e.price; // Use price as basePrice
            billProduct.priceBreakup = (e.priceBreakupFields != null && e.priceBreakupFields!.isNotEmpty);
            billProduct.priceBreakupFields = e.priceBreakupFields ?? [];
            billProduct.previousBasePrice = e.price; // Use price as previousBasePrice
            form.value.product.add(billProduct);
          });
        }

        if (order.orderAlteration != null && order.orderAlteration!.isNotEmpty) {
          order.orderAlteration!.forEach((e) {
            form.value.alterProduct.add(
              BillAlterationProduct(
                id: e.id,
                productName: e.alterProductName,
                categories: [
                  AlterationCategory(
                    name: e.alterProductName,
                    alterFrontImages: e.alterfrontImages,
                    alterbackImages: e.alterbackImages,
                  )
                ],
                // UI fields: set from available data or defaults
                price: 0, // Set to 0 or use a value if available
                basePrice: 0, // Set to 0 or use a value if available
                priceBreakup: false, // Default to false
                priceBreakupFields: [], // Default to empty list
                // Add more fields as needed
              ),
            );
          });
        }

        form.notifyListeners();
      });

      return null;
    }, [QuickOrderFormState().order.value]);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        onPressed: () {
          Navigator.pop(context);
        },
        title: ReusableText(
          text: is3DOrder ? '3D Order/Bill & Invoice' : 'Bill & Invoice',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            return ReusableButton(
              isBoxDecoration: true,
              width: tablet.value ? 228.w : 161.w,
              hight: tablet.value ? 54.h : 52.h,
              isLoading: (state is QuickOrderLoadingState) || (state is QuickOrderStatusMarkingState),
              onPressed: validateAndSave,
              text: 'Save',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              textColor: AppColor.whiteText,
              borderSideColor: AppColor.pinkButtonShadowColor,
              fontFamily: AppFont.poppins,
            );
          },
        ),
      ],
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {},
        builder: (context, state) {
          return ValueListenableBuilder(
            valueListenable: form,
            builder: (context, value, child) {
              return SafeArea(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Customer Details Section
                      Expanded(
                        flex: 9,
                        child: SingleChildScrollView(
                          physics: ClampingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                separatorBuilder: (context, index) => SizedBox(
                                  height: _showReadymadeOrCustomized(index) == true ? 20.h : 0,
                                ),
                                itemCount: expandedList.length,
                                itemBuilder: (context, index) {
                                  return HookBuilder(
                                    builder: (context) {
                                      final _animationController = useAnimationController(
                                        duration: Duration(milliseconds: 300),
                                        initialValue: 0,
                                      );
                                      var _isStyleCustomerDetails = useState<bool>(index == 0);
                                      useEffect(() {
                                        if (index == 0) {
                                          _animationController.forward();
                                        }
                                        return () {};
                                      }, []);
                                      return _showReadymadeOrCustomized(index)
                                          ? Theme(
                                              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  border: Border.all(color: const Color(0xffCBCBCB), width: 1.w),
                                                  borderRadius: BorderRadius.circular(12.w),
                                                ),
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(12.w),
                                                  child: ExpansionTile(
                                                    childrenPadding: EdgeInsets.zero,
                                                    initiallyExpanded: true,
                                                    onExpansionChanged: (value) {
                                                      _isStyleCustomerDetails.value = value;
                                                      if (value) {
                                                        _animationController.forward();
                                                      } else {
                                                        _animationController.reverse();
                                                      }
                                                    },
                                                    tilePadding: EdgeInsets.zero,
                                                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                                                    title: ReusableText(
                                                      text: expandedList[index].title,
                                                      fontSize: 20.sp,
                                                      fontWeight: FontWeight.w500,
                                                      color: const Color(0xff0E0E0E),
                                                      fontFamily: AppFont.poppins,
                                                    ),
                                                    trailing: AnimatedBuilder(
                                                      animation: _animationController,
                                                      builder: (context, child) => Transform.rotate(
                                                        angle: _animationController.value * 1.6,
                                                        child: Icon(
                                                          Icons.keyboard_arrow_right_outlined,
                                                          color: AppColor.pinkText,
                                                        ),
                                                      ),
                                                    ),
                                                    children: [
                                                      LayoutBuilder(
                                                        builder: (context, constraints) {
                                                          return ConstrainedBox(
                                                            constraints: BoxConstraints(
                                                              maxHeight: constraints.maxHeight > 0
                                                                  ? constraints.maxHeight
                                                                  : MediaQuery.of(context).size.height * 0.4,
                                                            ),
                                                            child: expandedList[index].child,
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            )
                                          : const SizedBox.shrink();
                                    },
                                  );
                                },
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: tablet.value ? 240.w : 200.w,
                                    child: ReusableCheckBox(
                                      checkBoxScale: tablet.value ? 1.6 : 1.3,
                                      onMultiSelect: (value) {
                                        _selectedCheckBox.value = value;
                                        _selectedCheckBox.notifyListeners();
                                      },
                                      isMultiCheckBox: true,
                                      checkTileHeight: 47.h,
                                      multiValues: _selectedCheckBox.value,
                                      optionList: ['Invoice', 'Measurements', 'Style/fabrics'],
                                      titleFontColor: Color(0xff0E0E0E),
                                      titleFontFamily: AppFont.poppins,
                                      titleFontSize: tablet.value ? 18.sp : 16.sp,
                                      titleFontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: Column(
                                      children: [
                                        Container(
                                          child: Container(
                                            margin: EdgeInsets.all(10),
                                            height: tablet.value ? 54.h : 52.h,
                                            width: tablet.value ? 54.w : 52.w,
                                            decoration: BoxDecoration(
                                              border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                              borderRadius: BorderRadius.circular(15),
                                            ),
                                            child: Image.asset(
                                              PngImages.pdfImg,
                                              alignment: Alignment.topRight,
                                              fit: BoxFit.fitHeight,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          child: Container(
                                            margin: EdgeInsets.all(10),
                                            height: tablet.value ? 54.h : 52.h,
                                            width: tablet.value ? 54.w : 52.w,
                                            decoration: BoxDecoration(
                                              border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                              borderRadius: BorderRadius.circular(15.r),
                                            ),
                                            child: IconButton(
                                                onPressed: () {},
                                                icon: Icon(
                                                  Icons.share_outlined,
                                                  color: AppColor.pinkButton,
                                                )),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 40.h,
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
