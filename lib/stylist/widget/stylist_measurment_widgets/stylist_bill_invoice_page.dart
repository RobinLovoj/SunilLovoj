import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_invoice_form_model.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_customized_product.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_product_totoal.dart';
import 'package:lovoj/stylist/widget/stylist_measurment_widgets/stylist_alteration_products.dart';
import 'package:lovoj/stylist/local/stylist_alteration_cache.dart';

class StylistBillInvoicePage extends HookWidget {
  const StylistBillInvoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    var _selectedCheckBox = useState<List<String>>(['Invoice']);

    // Create expanded list dynamically based on form state
    List<BillInvoiceExpandedList> getExpandedList() {
      List<BillInvoiceExpandedList> list = [
        BillInvoiceExpandedList(
          title: 'Customised Order',
          child: StylistCustomizedProducts(),
        ),
      ];
      
      // Add alterations section if there are alteration products
      if (form.value.alterProduct.isNotEmpty) {
        print("🔍 DEBUG: Adding alterations section to expanded list - Count: ${form.value.alterProduct.length}");
        list.add(
          BillInvoiceExpandedList(
            title: 'Alterations',
            child: StylistAlterationProducts(),
          ),
        );
      } else {
        print("🔍 DEBUG: No alterations to add to expanded list - Count: ${form.value.alterProduct.length}");
      }
      
      list.add(
        BillInvoiceExpandedList(
          title: 'Total Cost',
          child: StylistProductTotalCost(),
        ),
      );
      
      return list;
    }

    useEffect(() {
      Future.microtask(() async {
        // Merge current form products with latest order products so all items appear
        final order = QuickOrderFormState().order.value;
        final existing = {for (final p in form.value.product) (p.id ?? ''): p};
        final List<BillProduct> merged = [];

        if (order.orderProduct != null && order.orderProduct!.isNotEmpty) {
          for (final e in order.orderProduct!) {
            final key = e.id ?? '';
            final prev = existing[key];
            final bp = BillProduct.fromJson(e.toJson());

            if (prev != null) {
              // Preserve user-edited fields
              bp.price = prev.price ?? bp.price;
              bp.basePrice = prev.basePrice ?? bp.basePrice;
              bp.rate = prev.rate ?? bp.rate;
              bp.total = prev.total ?? bp.total;
              bp.priceBreakup = prev.priceBreakup;
              bp.priceBreakupFields = prev.priceBreakupFields ?? bp.priceBreakupFields;
              bp.storeData = prev.storeData ?? bp.storeData;
              bp.stylistRollCombo = prev.stylistRollCombo ?? bp.stylistRollCombo;
              bp.selectedRoll = prev.selectedRoll ?? bp.selectedRoll;
            } else {
              // Default computed price if none provided
              if ((bp.price == null || bp.price == 0) && bp.fabric != null) {
                try {
                  bp.price = double.parse(bp.fabricQuantiy ?? '1') * double.parse(bp.fabric?.perMeterPrice ?? '0');
                  bp.basePrice = bp.basePrice ?? bp.price;
                  bp.rate = bp.rate ?? bp.price;
                  bp.total = bp.total ?? bp.price;
                } catch (_) {}
              }
            }

            merged.add(bp);
          }
        }

        form.value.product
          ..clear()
          ..addAll(merged);

        // Load alterations from multiple sources
        final existingAlterations = {for (final p in form.value.alterProduct) (p.id ?? ''): p};
        final List<BillAlterationProduct> mergedAlterations = [];

        // Preserve existing alterations that user has already modified
        print("🔍 DEBUG: Preserving ${existingAlterations.length} existing alterations");
        mergedAlterations.addAll(existingAlterations.values);

        // 1. First try to load from order state
        print("🔍 DEBUG: Checking alterations in order: ${order.orderAlteration?.length ?? 0}");
        if (order.orderAlteration != null && order.orderAlteration!.isNotEmpty) {
          print("🔍 DEBUG: Found ${order.orderAlteration!.length} alterations in order");
          for (final e in order.orderAlteration!) {
            final key = e.id ?? '';
            // Only add if not already in existing alterations
            if (!existingAlterations.containsKey(key)) {
              print("🔍 DEBUG: Adding new alteration from order - ID: ${e.id}, Name: ${e.alterProductName}");
              final bap = BillAlterationProduct(
                id: e.id,
                productName: e.alterProductName,
                price: 500.0,
                basePrice: 500.0,
                notes: null,
                description: null,
                imageUrl: e.alterfrontImages?.isNotEmpty == true ? e.alterfrontImages!.first : null,
                categories: null,
                rate: 500.0,
                total: 500.0,
                priceBreakup: false,
                priceBreakupFields: null,
              );
              mergedAlterations.add(bap);
            } else {
              print("🔍 DEBUG: Alteration already exists in form - ID: ${e.id}, Name: ${e.alterProductName}");
            }
          }
        }

        // 2. If no new alterations from order, try to load from cache
        if (mergedAlterations.length == existingAlterations.length) {
          final orderId = order.id ?? '';
          if (orderId.isNotEmpty) {
            print("🔍 DEBUG: Loading alterations from cache for order: $orderId");
            final cachedAlterations = await StylistAlterationCache.loadAlterations(orderId: orderId);
            print("🔍 DEBUG: Found ${cachedAlterations.length} alterations in cache");
            
            for (final e in cachedAlterations) {
              final key = e.id ?? '';
              // Only add if not already in existing alterations
              if (!existingAlterations.containsKey(key)) {
                print("🔍 DEBUG: Adding new alteration from cache - ID: ${e.id}, Name: ${e.alterProductName}");
                final bap = BillAlterationProduct(
                  id: e.id,
                  productName: e.alterProductName,
                  price: 500.0,
                  basePrice: 500.0,
                  notes: null,
                  description: null,
                  imageUrl: e.alterfrontImages?.isNotEmpty == true ? e.alterfrontImages!.first : null,
                  categories: null,
                  rate: 500.0,
                  total: 500.0,
                  priceBreakup: false,
                  priceBreakupFields: null,
                );
                mergedAlterations.add(bap);
              } else {
                print("🔍 DEBUG: Alteration already exists in form from cache - ID: ${e.id}, Name: ${e.alterProductName}");
              }
            }
          }
        }

        print("🔍 DEBUG: Final merged alterations: ${mergedAlterations.length} (${existingAlterations.length} preserved + ${mergedAlterations.length - existingAlterations.length} new)");
        form.value.alterProduct
          ..clear()
          ..addAll(mergedAlterations);
        form.notifyListeners();
      });
      return null;
    });

    return Scaffold(
      appBar: ReusableAppBar(
        onPressed: () {
          Navigator.pop(context);
        },
        title: ReusableText(
          text: 'Bill & Invoice',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) {
            // Do not clear form on back; state will be preserved in 'form'
          },
          child: BlocConsumer<StylistBloc, StylistState>(
            listener: (context, state) {},
            builder: (context, state) {
              return SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                  child: Column(
                                         children: [
                       ValueListenableBuilder(
                         valueListenable: form,
                         builder: (context, formValue, child) {
                           print("🔍 DEBUG: ValueListenableBuilder triggered - alterProduct count: ${formValue.alterProduct.length}");
                           final expandedList = getExpandedList();
                           return ListView.separated(
                             physics: NeverScrollableScrollPhysics(),
                             shrinkWrap: true,
                             separatorBuilder: (context, index) => SizedBox(
                               height: 20.h,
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
                              return Theme(
                                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                                  width: double.maxFinite,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
                                      borderRadius: BorderRadius.circular(12.w)),
                                  child: ExpansionTile(
                                    childrenPadding: EdgeInsets.zero,
                                    initiallyExpanded: true,
                                    onExpansionChanged: (value) {
                                      _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                                      if (_isStyleCustomerDetails.value) {
                                        _animationController.forward();
                                      } else {
                                        _animationController.reverse();
                                      }
                                    },
                                                                         title: ReusableText(
                                       text: expandedList[index].title,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff0E0E0E),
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
                                    tilePadding: EdgeInsets.zero,
                                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                                                                                                              children: [expandedList[index].child],
                                   ),
                                 ),
                               );
                             },
                           );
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
                            width: 200.w,
                            child: ReusableCheckBox(
                              checkBoxScale: 1.3,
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
                              titleFontSize: 16.sp,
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
                                    height: 52.h,
                                    width: 52.w,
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
                                    height: 52.h,
                                    width: 52.w,
                                    decoration: BoxDecoration(
                                      border: Border.all(width: 1.w, color: Color(0xffE8E6EA)),
                                      borderRadius: BorderRadius.circular(15),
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
                      SizedBox(
                        height: 20.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableButton(
                            isBoxDecoration: true,
                            width: 161.w,
                            hight: 52.h,
                            isLoading: state is StylistBillSavingState,
                            onPressed: () {
                              // Check if any products have zero price (excluding alterations)
                              final productsWithZeroPrice = form.value.product.where((e) => double.parse((e.price ?? '0').toString()) <= 0).toList();
                              if (form.value.product.isNotEmpty && productsWithZeroPrice.length == form.value.product.length) {
                                ReusableSnackbar(message: "Product Price Can't be zero", isDefault: false, isError: true)
                                    .showSnackMessage();
                                return;
                              }
                              
                              // Check if any alterations have zero price
                              final alterationsWithZeroPrice = form.value.alterProduct.where((e) => (e.price ?? 0) <= 0).toList();
                              if (form.value.alterProduct.isNotEmpty && alterationsWithZeroPrice.length == form.value.alterProduct.length) {
                                ReusableSnackbar(message: "Alteration Price Can't be zero", isDefault: false, isError: true)
                                    .showSnackMessage();
                                return;
                              }
                              if (double.parse(form.value.totoalAmount) <= 0) {
                                ReusableSnackbar(message: "Total Amount is Invalid", isDefault: false, isError: true)
                                    .showSnackMessage();
                                return;
                              }
                              if (double.parse(form.value.paymentCostController.text.trim().replaceAll('₹', '')) <= 0) {
                                ReusableSnackbar(
                                        message: "Payment Amount Recieved is Invalid", isDefault: false, isError: true)
                                    .showSnackMessage();
                                return;
                              }
                              if (form.value.paymentMethod == 'UPI' &&
                                  form.value.transactionIdController.text.trim().isEmpty) {
                                ReusableSnackbar(
                                        message: "UPI Transaction Id is Required", isDefault: false, isError: true)
                                    .showSnackMessage();
                                return;
                              }
                                                             // Fabric roll selection is optional on save; no validation gate here.
                              print("🔍 DEBUG: Saving bill with ${form.value.alterProduct.length} alterations");
                              for (int i = 0; i < form.value.alterProduct.length; i++) {
                                final alt = form.value.alterProduct[i];
                                print("🔍 DEBUG: Alteration $i - ID: ${alt.id}, Name: ${alt.productName}, Price: ${alt.price}");
                              }
                              
                              BlocProvider.of<StylistBloc>(context).add(
                                StylistSaveBillandInvoiceEvent(
                                  productBill: form.value.product.map((e) {
                                    return ProductBill(
                                      productId: e.id!,
                                      productPrice: e.price!.toString(),
                                      storeId: e.storeData?.id ?? '',
                                      roll: e.stylistRollCombo ?? [],
                                      fabricStoreId: e.fabric?.id ?? '',
                                    );
                                  }).toList(),
                                  alterationProducts: form.value.alterProduct.isNotEmpty ? form.value.alterProduct : null,
                                  order_id: QuickOrderFormState().order.value.appointemnt!.orderId ?? '',
                                  expected_delivery: form.value.deliveryDateController.text.replaceAll('-', '/'),
                                  onBillSaved: () {
                                    form.value.product.forEach((p) {
                                      int i =
                                          QuickOrderFormState().order.value.orderProduct!.indexWhere((e) => e.id == p.id);
                                      if (i > -1) {
                                        QuickOrderFormState().order.value.orderProduct![i].storeData = p.storeData;
                                      }
                                    });
                                    QuickOrderFormState().order.value.isBill = true;
                                    QuickOrderFormState().order.value.bill = form.value;
                                    QuickOrderFormState().order.notifyListeners();
                                    context.pop();
                                  },
                                ),
                              );
                            },
                            text: 'Save',
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            textColor: AppColor.whiteText,
                            borderSideColor: AppColor.pinkButtonShadowColor,
                            fontFamily: AppFont.poppins,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
