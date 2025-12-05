import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/model/my_order_details_res.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart'
    hide QuickOrderStatus, ReadymadeProductDatumProduct;
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/my_order_update_product_status.dart';
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/self_wrapping_stepper.dart';
import 'package:lovoj/my_order_screens/widget/show_fabric_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_measurement_poup.dart';
import 'package:lovoj/my_order_screens/widget/show_special_instruction_popup.dart';
import 'package:lovoj/my_order_screens/widget/show_style_popup.dart';
import 'package:lovoj/app/app_socket/app_socket.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/my_order_screens/mock_data/order_methods.dart';
import 'package:lovoj/my_order_screens/local/stepper_status_cache.dart';
import 'package:lovoj/app/events/order_step_bus.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/my_order_screens/repo/my_order_repo.dart';
// import 'package:lovoj/app/widgets/complete_qr_print_ui.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

bool? _parseBool(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is String) {
    final normalized = value.toLowerCase();
    if (normalized == 'true') return true;
    if (normalized == 'false') return false;
  }
  if (value is num) return value != 0;
  return null;
}

class MyOrderDetailsPage extends HookWidget {
  final String id;
  final String type;
  const MyOrderDetailsPage({
    super.key,
    required this.id,
    this.type = "b2b",
  });

  @override
  Widget build(BuildContext context) {
    // Force-override list of productIds that should be considered Delivered immediately
    final forceDelivered = useState<Set<String>>(<String>{});
    
    var details = useState<B2BOrder?>(null);
    final liveQos = useState<Map<String, dynamic>?>(null);
    final liveBlinkIndexProd = useState<Map<String, int?>>(<String, int?>{});
    
    // Listen to state changes to trigger rebuilds
    useValueListenable(liveQos);
    useValueListenable(liveBlinkIndexProd);
    
    // Debug: Log when liveQos or liveBlinkIndexProd changes
    useEffect(() {
      try { debugPrint('[PARENT][liveQos] Changed: ${liveQos.value}'); } catch (_) {}
      return null;
    }, [liveQos.value]);
    useEffect(() {
      try { debugPrint('[PARENT][liveBlinkIndexProd] Changed: ${liveBlinkIndexProd.value}'); } catch (_) {}
      return null;
    }, [liveBlinkIndexProd.value]);

    void loadDetails() {
      BlocProvider.of<MyOrderBloc>(context).add(MyOrderGetDetailsEvent(orderId: id, type: type));
    }

    void openOrderQR() {
      final d = details.value;
      if (d == null) return;
      final orderNumber = d.quickOrderStatus?.orderNumber ?? 'NA';
      final orderId = d.id ?? id;
      
      // Check for products in order: regular product, alteration product, or readymade product (for B2C/lovoj)
      final regularProduct = d.productData?.firstOrNull?.product?.firstOrNull;
      final alterationProduct = d.producAltreationtData?.firstOrNull?.product?.firstOrNull;
      final readymadeProduct = d.readymadeProductData?.firstOrNull?.products?.firstOrNull;
      
      // Get product ID from any available product type
      // For B2C orders, use readymadeProduct id or productNumber
      // If no product ID found, use orderId as fallback
      final pId = regularProduct?.id ?? 
          alterationProduct?.id ?? 
          readymadeProduct?.id ?? 
          readymadeProduct?.productNumber ?? 
          orderId; // Fallback to orderId if no product ID available
      
      if (pId.isEmpty) {
        // Show error if no product found and orderId is also empty
        ReusableSnackbar(message: "Product ID not available for QR code").showSnackMessage();
        return;
      }
      
      final customerName = d.billingData?.firstOrNull?.customersSection?.firstOrNull?.customerName ??
          d.customerData?.firstOrNull?.customerName ?? 'N/A';
      
      // Get product data from any available product type
      // For readymade products (B2C/lovoj), use readymadeProductImage instead of fabricImage
      final fabricImage = regularProduct?.fabricImage ?? 
          regularProduct?.customerOwnFabricImage ??
          readymadeProduct?.readymadeProductImage;
      final productName = regularProduct?.name ?? 
          alterationProduct?.name ?? 
          readymadeProduct?.productName;
      final fabricName = regularProduct?.fabricName;
      final fabricMaterial = regularProduct?.fabricMaterial;
      final unit = regularProduct?.quantityType;
      final qty = (regularProduct?.fabricQuantity ?? 0).toString();
      
      FixedQRCodeGenerator.showFixedOrderQRDialog(
        context: context,
        orderNumber: orderNumber,
        productId: pId,
        customerName: customerName,
        orderId: orderId,
        fabricImage: fabricImage,
        productName: productName,
        fabricName: fabricName,
        fabricMaterial: fabricMaterial,
        unit: unit,
        pId: pId,
        quantity: qty,
        qrflag: 'admin',
        createdTime: DateTime.tryParse(d.billingData?.firstOrNull?.createdAt ?? '') ?? DateTime.now(),
        deliveryDate:
            DateTime.tryParse(d.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate ?? '') ?? DateTime.now(),
      );
    }

    void updateProductStatus(String id, List<String> steps, List<String> currentStatus) {
      showEditStatusBottomSheet(
        context,
        steps: steps,
        completedSteps: currentStatus,
        onUpdateStatus: (step) {
          final raw = step.toLowerCase().replaceAll(" ", "");
          String role;
          if (raw == 'qc') {
            role = 'QC';
          } else if (raw == 'master') {
            role = 'mastertailor';
          } else if (raw == 'dyeing' || raw == 'helper') {
            role = 'helper';
          } else if (raw == 'delivered' || raw == 'delivery' || raw == 'delievery') {
            role = 'delivery';
          } else if (raw == 'cutting') {
            role = 'cutter';
          } else {
            role = raw; // cutter, stitching, embroidery, sourcing, dyeing, trims, etc.
          }
          BlocProvider.of<MyOrderBloc>(context).add(MyOrderProductStatusChangeEvent(
            productId: id,
            isCuttingDone: (details.value?.quickOrderStatus?.cutterStatus
                        ?.where((e) => e.productId == id && e.status == "Completed")
                        .length ??
                    0) >
                0,
            fabricDashNumber:
                details.value?.productData?.firstOrNull?.product?.firstWhereOrNull((e) => e.id == id)?.fabDashNumber,
            fabricQuantity: double.tryParse(
                details.value?.productData?.firstOrNull?.product?.firstWhereOrNull((e) => e.id == id)?.fabricQuantity
                        ?.toString() ??
                    ''),
            id: details.value?.id,
            role: role,
          ));

          // Note: QR API should be triggered by Cutter app on completion, not here.
        },
      );
    }

    useEffect(() {
      try { debugPrint('[SOCKET] Attempting connect: channel=designer_order_update, orderId='+id.toString()+', section=alteration'); } catch (_) {}
      Future.microtask(() {
        loadDetails();
      });
      return null;
    }, []);

    // Removed aggressive polling to avoid repeated screen refreshes; rely on socket.

    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: "Order Details",
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: BlocConsumer<MyOrderBloc, MyOrderState>(
        listener: (context, state) {
          if (state is MyOrderGetDetailsState && (state.details.b2BOrder?.length ?? 0) > 0) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              details.value = B2BOrder.fromJson(state.details.b2BOrder!.first.toJson());
              // Initialize liveQos and liveBlinkIndexProd from API data
              final qos = details.value?.quickOrderStatus;
              if (qos != null) {
                List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                  return (list ?? [])
                      .map((e) => {
                            'productId': (e as dynamic).productId,
                            'status': (e as dynamic).status,
                          })
                      .toList();
                }
                final mappedQos = <String, dynamic>{
                  'aligned': (qos.aligned ?? [])
                      .map((e) => {
                            'productId': e.productId,
                            'alignedTo': e.alignedTo,
                            'alignedStatus': e.alignedStatus,
                          })
                      .toList(),
                  'cutterStatus': mapStatus(qos.cutterStatus),
                  'mastertailorStatus': mapStatus(qos.mastertailorStatus),
                  'stitchingStatus': mapStatus(qos.stitchingStatus),
                  'QCStatus': mapStatus(qos.qcStatus),
                  'deliveryStatus': mapStatus(qos.deliveryStatus),
                };
                liveQos.value = mappedQos;
                try { debugPrint('[API][BLINK] Initialized QOS from API: ${mappedQos['aligned']}'); } catch (_) {}
                // Note: Child widgets will update liveBlinkIndexProd via useEffect listening to liveQos.value
              }
            });
          }
          if (state is MyOrderPorductStatusChangedEvent) {
            try {
              final upd = state.data.updatedOrder;
              if (upd?.deliveryStatus?.isNotEmpty == true && details.value != null) {
                final map = details.value!.toJson();
                final qos = (map['quickOrderStatus'] ?? {}) as Map<String, dynamic>;
                final List<dynamic> existing = (qos['deliveryStatus'] as List<dynamic>?) ?? <dynamic>[];
                for (final e in (upd!.deliveryStatus!)) {
                  if (e is Map) {
                    final pid = e['productId'] ?? e['productID'];
                    final exists = existing.any((x) => x is Map && ((x['productId'] ?? x['productID']) == pid));
                    if (!exists) {
                      final normalized = Map<String, dynamic>.from(e);
                      if (normalized['productId'] == null && normalized['productID'] != null) {
                        normalized['productId'] = normalized['productID'];
                      }
                      existing.add(normalized);
                    }
                    if (pid is String) forceDelivered.value = {...forceDelivered.value, pid};
                  }
                }
                qos['deliveryStatus'] = existing;
                map['quickOrderStatus'] = qos;
                details.value = B2BOrder.fromJson(map);
              }
            } catch (_) {}
            loadDetails();
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 0.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(color: Color(0xfff7f7f7)),
              child: state is MyOrderFetchingDetails
                  ? Center(
                      child: ReusableCircularProgress.dotProgressIndicator(),
                    )
                  : details.value == null
                      ? Center(
                          child: ReusableText(
                            text: "Something Went Wrong. Unable to get Order Details. Please try again later",
                            maxLines: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColor.greyText.withValues(alpha: 0.5),
                          ),
                        )
                      : CustomScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverToBoxAdapter(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                            _CustomerDetails(
                              orderNumber: details.value?.quickOrderStatus?.orderNumber ?? 'NA',
                              customerEmail: details.value?.customerData?.firstOrNull?.email ?? 'NA',
                              customerMobileNumber: details.value?.customerData?.firstOrNull?.phoneNumber ?? '',
                              customerName: details.value?.customerData?.firstOrNull?.customerName ?? '',
                            ),
                            SizedBox(
                              height: 12.h,
                            ),
                                      if (type.toLowerCase() == 'b2c')
                                        Builder(builder: (context) {
                                          final status = (details.value?.quickOrderStatus?.markedStatus ?? '').toLowerCase();
                                          final List<String> seq = [
                                            'Order',
                                            'Cutter',
                                            'F-Delivery',
                                            'F-Received',
                                            'Sourcing',
                                            'Dyeing',
                                            'Master',
                                            'Embroidery',
                                            'Stitching',
                                            'Finishing',
                                            'QC',
                                            'Delivery',
                                          ];
                        
                                          int progressIdx = 0;
                                          String s = status.replaceAll('-', ' ').toLowerCase();
                                          int idxFromStatus() {
                                            if (s.contains('deliver')) return seq.length - 1;
                                            if (s.contains('qc')) return seq.indexOf('QC');
                                            if (s.contains('finish')) return seq.indexOf('Finishing');
                                            if (s.contains('stitch')) return seq.indexOf('Stitching');
                                            if (s.contains('embro')) return seq.indexOf('Embroidery');
                                            if (s.contains('master')) return seq.indexOf('Master');
                                            if (s.contains('dye')) return seq.indexOf('Dyeing');
                                            if (s.contains('sourc')) return seq.indexOf('Sourcing');
                                            if (s.contains('fabric rec')) return seq.indexOf('Fabric Received');
                                            if (s.contains('fabric del')) return seq.indexOf('Fabric Delivery');
                                            if (s.contains('cutt')) return seq.indexOf('Cutter');
                                            if (s.contains('order')) return seq.indexOf('Order');
                                            if (s.contains('process')) return seq.indexOf('Cutter');
                                            return 0;
                                          }
                                          progressIdx = idxFromStatus();
                        
                                          final steps = List<StepData>.generate(seq.length, (i) {
                                            final label = seq[i];
                                            final top = i == 0
                                                ? (details.value?.customerData?.firstOrNull?.customerName ?? '...')
                                                : '...';
                                            return StepData(label, topLabel: top, done: i <= progressIdx);
                                          });
                                          return Padding(
                                            padding: EdgeInsets.only(bottom: 16.h),
                                            child: _ProductStatus(
                                              steps: steps,
                                              onEditTap: () {},
                                              showEdit: false,
                                              perRow: 4,
                                              blinkIndex: null,
                                              onQrTap: openOrderQR,
                                            ),
                                          );
                                        }),
                            if ((details.value?.productData?.firstOrNull?.product?.length ?? 0) > 0)
                              _OrderProductList(
                                products: details.value?.productData?.firstOrNull?.product ?? [],
                                measurements: details.value?.measurementData?.firstOrNull?.products ?? [],
                                specialInstructions:
                                    details.value?.specialInstructionData?.firstOrNull?.products ?? [],
                                orderNumber: details.value?.quickOrderStatus?.orderNumber ?? '',
                                orderDate: details.value?.billingData?.firstOrNull?.createdAt ?? '',
                                customer: details.value?.billingData?.firstOrNull?.customersSection?.firstOrNull
                                        ?.customerName ??
                                    'N/A',
                                deliveryDate: details
                                        .value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate ??
                                    '',
                                onEditState: updateProductStatus,
                                orderStatus: details.value?.quickOrderStatus,
                                orderId: details.value?.id ?? '',
                                liveQos: liveQos,
                                liveBlinkIndexProd: liveBlinkIndexProd,
                              ),
                            if ((details.value?.producAltreationtData?.firstOrNull?.product?.length ?? 0) > 0)
                              _OrderAlterationProductList(
                                products: details.value?.producAltreationtData?.firstOrNull?.product ?? [],
                                measurements: details.value?.measuremenAltreationtData?.firstOrNull?.products ?? [],
                                specialInstructions:
                                    details.value?.specialInstructionAltreationData?.firstOrNull?.products ?? [],
                                orderNumber: details.value?.quickOrderStatus?.orderNumber ?? '',
                                orderDate: details.value?.billingData?.firstOrNull?.createdAt ?? '',
                                customer: details.value?.billingData?.firstOrNull?.customersSection?.firstOrNull
                                        ?.customerName ??
                                    'N/A',
                                deliveryDate: details
                                        .value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate ??
                                    '',
                                onEditState: updateProductStatus,
                                orderStatus: details.value?.quickOrderStatus,
                                orderId: details.value?.id ?? '',
                                liveQos: liveQos,
                                liveBlinkIndexProd: liveBlinkIndexProd,
                              ),
                            if ((details.value?.readymadeProductData?.firstOrNull?.products?.length ?? 0) > 0)
                              _OrderReadymadeProductList(
                                products: details.value?.readymadeProductData?.firstOrNull?.products ?? [],
                                orderNumber: details.value?.quickOrderStatus?.orderNumber ?? '',
                                orderDate: details.value?.billingData?.firstOrNull?.createdAt ?? '',
                                customer: details.value?.billingData?.firstOrNull?.customersSection?.firstOrNull
                                        ?.customerName ??
                                    'N/A',
                                deliveryDate: details
                                        .value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate ??
                                    '',
                                orderStatus: details.value?.quickOrderStatus,
                              ),
                            if ((details.value?.readymadeAccessoriesData?.firstOrNull?.accessories?.length ?? 0) > 0)
                              _OrderReadymadeAcessoriesProductList(
                                products: details.value?.readymadeAccessoriesData?.firstOrNull?.accessories ?? [],
                                orderNumber: details.value?.quickOrderStatus?.orderNumber ?? '',
                                orderDate: details.value?.billingData?.firstOrNull?.createdAt ?? '',
                                customer: details.value?.billingData?.firstOrNull?.customersSection?.firstOrNull
                                        ?.customerName ??
                                    'N/A',
                                deliveryDate: details
                                        .value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryDate ??
                                    '',
                                orderStatus: details.value?.quickOrderStatus,
                              ),
                            SizedBox(
                              height: 16.h,
                            ),
                            if (details.value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.deliveryAddress ==
                                true)
                              Column(
                                children: [
                                  _ShippingAddress(
                                    address: details.value?.billingData?.firstOrNull?.customersSection?.firstOrNull
                                            ?.shippingAddress ??
                                        '',
                                  ),
                                  SizedBox(
                                    height: 12.h,
                                  )
                                ],
                              ),
                            _BillingDetails(
                              advance: (details.value?.billingData?.firstOrNull?.coastSection?.firstOrNull
                                          ?.paymentAdvance ??
                                      0)
                                  .toString(),
                              total:
                                  (details.value?.billingData?.firstOrNull?.coastSection?.firstOrNull?.totalAmount ??
                                          0)
                                      .toString(),
                              pending: (details.value?.billingData?.firstOrNull?.coastSection?.firstOrNull
                                          ?.pendingAmount ??
                                      0)
                                  .toString(),
                              onButtonTap: () {
                                final Map<String, dynamic> raw = Map<String, dynamic>.from(details.value!.toJson());
                                final qos = (raw['quickOrderStatus'] as Map?)?.cast<String, dynamic>();
                                if (qos != null) {
                                  List<dynamic> _toMaps(dynamic v) {
                                    if (v is List) {
                                      return v.map((e) {
                                        if (e is Map) return e;
                                        try {
                                          final toJson = (e as dynamic).toJson;
                                          return toJson is Function ? toJson() : e;
                                        } catch (_) {
                                          return e;
                                        }
                                      }).toList();
                                    }
                                    return [];
                                  }
                                  for (final key in ['aligned','cutterStatus','mastertailorStatus','stitchingStatus','QCStatus','deliveryStatus']) {
                                    qos[key] = _toMaps(qos[key]);
                                  }
                                }
                                final pd = (raw['productData'] as List?)?.cast<dynamic>();
                                if (pd != null) {
                                  for (final pdm in pd) {
                                    if (pdm is Map) {
                                      final plist = (pdm['product'] as List?)?.cast<dynamic>();
                                      if (plist != null) {
                                        for (int i = 0; i < plist.length; i++) {
                                          final p = plist[i];
                                          if (p is Map) {
                                            final fq = p['fabricQuantity'];
                                            if (fq is String) {
                                              final parsed = double.tryParse(fq);
                                              if (parsed != null) p['fabricQuantity'] = parsed;
                                            }
                                          } else {
                                            try {
                                              final m = (p as dynamic).toJson();
                                              final fq = m['fabricQuantity'];
                                              if (fq is String) {
                                                final parsed = double.tryParse(fq);
                                                if (parsed != null) m['fabricQuantity'] = parsed;
                                              }
                                              plist[i] = m;
                                            } catch (_) {}
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                                final mapped = OfflineCustomer.fromJson(raw);
                                final bill = mapped.billingData?.firstOrNull;
                                final event = MyOrderAdminDeliveryEvent(
                                  storeId: details.value?.quickOrderStatus?.storeId ?? bill?.storeId ?? 'NA',
                                  customerId: bill?.customerId ?? 'NA',
                                  productId: details.value?.quickOrderStatus?.productId ??
                                      details.value?.quickOrderStatus?.productAlterationId ?? 'NA',
                                  productIds: const [],
                                  invoiceId: bill?.id ?? 'NA',
                                );
                                final methods = OrderMethods(
                                  context,
                                  item: mapped,
                                  orderStatus: ValueNotifier<List<int>>([]),
                                  orderType: 'b2b',
                                  isDelete: false,
                                  onDeliveryChange: () => loadDetails(),
                                );
                                methods
                                    .showSheet(context, event, onSuccess: () {
                                  methods.updateOrderStatus();
                                })
                                    .then((deliveredIds) {
                                  try {
                                    if (deliveredIds is List<String> &&
                                        deliveredIds.isNotEmpty &&
                                        details.value != null) {
                                      final map = details.value!.toJson();
                                      final qos = (map['quickOrderStatus'] ?? {}) as Map<String, dynamic>;
                                      final List<dynamic> existing =
                                          (qos['deliveryStatus'] as List<dynamic>?) ?? <dynamic>[];
                                      final nowIso = DateTime.now().toIso8601String();
                                      for (final pid in deliveredIds) {
                                        final exists = existing.any((e) =>
                                            e is Map<String, dynamic> && e['productId'] == pid);
                                        if (!exists) {
                                          existing.add({
                                            'status': 'Completed',
                                            'productId': pid,
                                            'timmer': nowIso,
                                          });
                                        }
                                      }
                                      qos['deliveryStatus'] = existing;
                                      map['quickOrderStatus'] = qos;
                                      details.value = B2BOrder.fromJson(map);
                                    }
                                  } catch (_) {}
                                  // Always reload from server after local update
                                  loadDetails();
                                });
                              },
                              onMoreTap: () {},
                            ),
                            SizedBox(
                              height: 20.h,
                            )
                          ],
                              ),
                            ),
                          ],
                        ),
          ),);
        },
      ),
    );
  }
}

class _OrderReadymadeAcessoriesProductList extends HookWidget {
  final List<ReadyMadeAccessory> products;
  final QuickOrderStatus? orderStatus;
  final String orderNumber;
  final String orderDate;
  final String customer;
  final String deliveryDate;
  _OrderReadymadeAcessoriesProductList({
    required this.products,
    required this.orderNumber,
    required this.orderDate,
    required this.customer,
    required this.deliveryDate,
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
        children: List.generate(products.length, (index) {
          ReadyMadeAccessory item = products[index];
          return Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(bottom: 15.h),
            decoration: BoxDecoration(
              color: AppColor.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 8.r,
                  offset: Offset(0, 2),
                  color: AppColor.black.withAlpha(12),
                ),
              ],
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Color(0xff4e4e4e),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    child: ReusableText(
                      text: "P ID: ${orderNumber}/RA${index + 1}",
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableText(
                                    text: item.accessoriesName ?? 'NA',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  ReusableText(
                                    text: "Quantity: ${item.quantity}",
                                    fontWeight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                            Flexible(
                              flex: 6,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffe3e3e3),
                                  ),
                                ),
                                child: ReusableImage(
                                  imageUrl: item.readymadeAccessoriesImage ?? '',
                                  borderRadius: BorderRadius.circular(4.r),
                                  fullScreen: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Dash(
                          dashColor: Color(0xffCBCBCB),
                          dashLength: 4.w,
                          dashThickness: 1.h,
                          dashGap: 2.w,
                          length: double.infinity,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        _FabricDetails(
                          fabric: '',
                          material: '',
                          orderDate: orderDate,
                          deliveryDate: deliveryDate,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }));
  }
}

class _OrderReadymadeProductList extends HookWidget {
  final List<ReadymadeProductDatumProduct> products;
  final QuickOrderStatus? orderStatus;
  final String orderNumber;
  final String orderDate;
  final String customer;
  final String deliveryDate;
  _OrderReadymadeProductList({
    required this.products,
    required this.orderNumber,
    required this.orderDate,
    required this.customer,
    required this.deliveryDate,
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    var getProductQuanity = useCallback((ReadymadeProductDatumProduct item) {
      return item.size != null
          ? (item.size!.m != null
              ? "M : ${item.size!.m}"
              : item.size!.l != null
                  ? "L : ${item.size!.l}"
                  : item.size!.s != null
                      ? "S : ${item.size!.s}"
                      : item.size!.xl != null
                          ? "XL : ${item.size!.xl}"
                          : item.size!.xxl != null
                              ? "XXL : ${item.size!.xxl}"
                              : item.size!.xxxl != null
                                  ? "XXXL : ${item.size!.xxxl}"
                                  : item.size!.xs != null
                                      ? "XS : ${item.size!.xs}"
                                      : "M : 1")
          : "M : 1";
    }, []);
    // not new changes
    return Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(products.length, (index) {
          ReadymadeProductDatumProduct item = products[index];
          return Container(
            width: double.maxFinite,
            margin: EdgeInsets.only(bottom: 15.h),
            decoration: BoxDecoration(
              color: AppColor.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 8.r,
                  offset: Offset(0, 2),
                  color: AppColor.black.withAlpha(12),
                ),
              ],
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Color(0xff4e4e4e),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    child: ReusableText(
                      text: "P ID: ${orderNumber}/R${index + 1}",
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableText(
                                    text: item.productName ?? 'NA',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  ReusableText(
                                    text: "${getProductQuanity(item)}",
                                    fontWeight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                            Flexible(
                              flex: 6,
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xffe3e3e3),
                                  ),
                                ),
                                child: ReusableImage(
                                  imageUrl: item.readymadeProductImage ?? '',
                                  borderRadius: BorderRadius.circular(4.r),
                                  fullScreen: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Dash(
                          dashColor: Color(0xffCBCBCB),
                          dashLength: 4.w,
                          dashThickness: 1.h,
                          dashGap: 2.w,
                          length: double.infinity,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        _FabricDetails(
                          fabric: '',
                          material: '',
                          orderDate: orderDate,
                          deliveryDate: deliveryDate,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        }));
  }
}

class _OrderAlterationProductList extends HookWidget {
  final List<ProducAltreationtDatumProduct> products;
  final List<MeasuremenAltreationtDatumProduct> measurements;
  final List<SpecialInstructionDatumProduct> specialInstructions;
  final QuickOrderStatus? orderStatus;
  final String orderNumber;
  final String orderDate;
  final String customer;
  final String deliveryDate;
  final Function(String productId, List<String> steps, List<String> currentStatus) onEditState;
  final String orderId;
  final ValueNotifier<Map<String, dynamic>?> liveQos;
  final ValueNotifier<Map<String, int?>> liveBlinkIndexProd;
  _OrderAlterationProductList({
    required this.products,
    required this.measurements,
    required this.specialInstructions,
    required this.orderNumber,
    required this.onEditState,
    required this.orderDate,
    required this.customer,
    required this.deliveryDate,
    required this.orderStatus,
    required this.orderId,
    required this.liveQos,
    required this.liveBlinkIndexProd,
  });

  @override
  Widget build(BuildContext context) {
    // Listen to parent's liveQos and liveBlinkIndexProd changes to trigger rebuilds
    useValueListenable(liveQos);
    useValueListenable(liveBlinkIndexProd);
    final hasSocketData = useState<bool>(false);
    final liveStepIndexProd = useState<Map<String, int>>(<String, int>{});
    final liveStepIndex = useState<Map<String, int>>(<String, int>{});
    final cachedStepIndex = useState<Map<String, int>>(<String, int>{});
    final socketLogOnly = useState<bool>(false); // Enable real-time UI updates from socket
    final socket = useMemoized(() => LovojSocket(baseUrl: ApiUrls.serverUrl), []);
    final socketStream = useStream(useMemoized(() => socket.listen('designer_order_update'), [socket]));

    bool isStoreFabricProduct(String productId) {
      final dynamic product = products.firstWhereOrNull((p) => p.id == productId);
      bool? explicitFlag;
      try {
        explicitFlag = product?.isLovojFabric as bool?;
      } catch (_) {
        explicitFlag = null;
      }
      if (explicitFlag != null) return explicitFlag;
      final entry = orderStatus?.notAssignedProductIds?.firstWhereOrNull((e) => e.productId == productId);
      return entry?.isLovojFabric == true;
    }

    List<String> stepLabelsFor(String productId) {
      if (isStoreFabricProduct(productId)) {
        return const [
          'Order',
          'F-Delievery',
          'F-Received',
          'Cutter',
          'Sourcing',
          'Dyeing',
          'Master',
          'Embroidery',
          'Stitching',
          'Trims',
          'QC',
          'Delivery',
        ];
      }
      // For alteration orders, show only 5 steps: Order → Master → Stitching → QC → Delivery
      return const [
        'Order',
        'Master',
        'Stitching',
        'QC',
        'Delivery',
      ];
    }

    int? resolveIndexForLabel(List<String> labels, String target) {
      final lower = target.toLowerCase();
      for (int i = 0; i < labels.length; i++) {
        final l = labels[i].toLowerCase();
        if (l == lower) return i;
        if (lower == 'cutter' && (l == 'cutter' || l == 'cutting' || l == 'f-cutting')) return i;
        if (lower == 'delivery' && (l == 'delivery' || l == 'delievery')) return i;
      }
      return null;
    }

    // Convert API status to QOS format (like working code)
    Map<String, dynamic> statusToQos() {
      final s = orderStatus;
      if (s == null) return {};
      List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
        return (list ?? [])
            .map((e) => {
                  'productId': (e as dynamic).productId,
                  'status': (e as dynamic).status,
                })
            .toList();
      }
      return {
        'aligned': (s.aligned ?? [])
            .map((e) => {
                  'productId': e.productId,
                  'alignedTo': e.alignedTo,
                  'alignedStatus': e.alignedStatus,
                })
            .toList(),
        'cutterStatus': mapStatus(s.cutterStatus),
        'mastertailorStatus': mapStatus(s.mastertailorStatus),
        'stitchingStatus': mapStatus(s.stitchingStatus),
        'QCStatus': mapStatus(s.qcStatus),
        'deliveryStatus': mapStatus(s.deliveryStatus),
      };
    }

    String? computeBlinkTargetLabel(Map<String, dynamic> qos, String productId, List<String> labels) {
      bool hasStatus(List<dynamic>? arr, String status) => (arr ?? []).any(
            (e) => e is Map && (e['productId'] == productId || e['productID'] == productId) &&
                ((e['status']?.toString().toLowerCase() ?? '').contains(status.toLowerCase())),
          );
      bool hasAnyStatus(List<dynamic>? arr, List<String> statuses) {
        for (final s in statuses) {
          if (hasStatus(arr, s)) return true;
        }
        return false;
      }

      String? targetLabel;
      
      // Check if step is completed - don't blink if completed
      bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
            (e) => e is Map && (e['productId'] == productId || e['productID'] == productId) && e['status'] == 'Completed',
          );
      
      // Check aligned first - prioritize aligned-based blinking
      final aligned = ((qos['aligned'] as List?) ?? [])
          .whereType<Map>()
          .firstWhereOrNull((e) => (e['productId'] == productId || e['productID'] == productId));
      // Blink when aligned entry exists (alignedStatus can be true or false/null) AND step is NOT completed
      if (aligned != null) {
        final alignedStatus = aligned['alignedStatus'];
        final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
        final alignedStatusTrue = alignedStatus == true;
        final alignedStatusFalseOrNull = alignedStatus == false || alignedStatus == null;
        try { debugPrint('[BLINK][compute][alteration] pid=$productId alignedTo=$alignedTo alignedStatus=$alignedStatus'); } catch (_) {}
        // Blink if aligned entry exists (true or false/null) AND alignedTo is present AND step is NOT completed
        final bool shouldBlinkForRole = alignedStatusFalseOrNull || alignedStatusTrue;
        if (shouldBlinkForRole && alignedTo.isNotEmpty) {
          int? stepForRole(String? role) {
            switch (role) {
              case 'cutter':
              case 'cutt':
                return !isCompletedIn(qos['cutterStatus']) ? 1 : null;
              case 'mastertailor':
              case 'master':
                return !isCompletedIn(qos['mastertailorStatus']) ? (labels.contains('Dyeing') ? 2 : 2) : null;
              case 'helper':
              case 'help':
                return !isCompletedIn(qos['mastertailorStatus']) ? (labels.contains('Dyeing') ? 2 : 2) : null;
              case 'stitching':
              case 'stitch':
                return !isCompletedIn(qos['stitchingStatus']) ? 3 : null;
              case 'qc':
                return !isCompletedIn(qos['QCStatus']) ? 4 : null;
              case 'trims':
              case 'trim':
                return 4; // Trims step index
              case 'delivery':
              case 'deliv':
                return !isCompletedIn(qos['deliveryStatus']) ? (labels.contains('Delievery') ? 5 : 5) : null;
            }
            return null;
          }
          final idx = stepForRole(alignedTo);
          if (idx != null) {
            // Map index to label
            if (idx == 1) targetLabel = 'Cutter';
            else if (idx == 2) targetLabel = labels.contains('Dyeing') ? 'Dyeing' : 'Master';
            else if (idx == 3) targetLabel = 'Stitching';
            else if (idx == 4) targetLabel = alignedTo.contains('trim') ? 'Trims' : 'QC';
            else if (idx == 5) targetLabel = labels.contains('Delievery') ? 'Delievery' : 'Delivery';
            try { debugPrint('[BLINK][compute][alteration] pid=$productId will blink for label=$targetLabel idx=$idx'); } catch (_) {}
          }
        }
      }
      
      // Fallback to status-based blinking if no aligned-based blink was set
      if (targetLabel == null) {
        if (hasAnyStatus(qos['cutterStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel = 'Cutter';
        }
        if (hasAnyStatus(qos['mastertailorStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= labels.contains('Dyeing') ? 'Dyeing' : 'Master';
        }
        if (hasAnyStatus(qos['stitchingStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= 'Stitching';
        }
        if (hasAnyStatus(qos['QCStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= 'QC';
        }
        if (hasAnyStatus(qos['deliveryStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= labels.contains('Delievery') ? 'Delievery' : 'Delivery';
        }
      }
      return targetLabel;
    }

    void updateBlinkIndexFromQos(Map<String, dynamic> qos) {
      try { debugPrint('[BlinkMap][alteration] updateBlinkIndexFromQos called with qos: $qos'); } catch (_) {}
      final map = Map<String, int?>.from(liveBlinkIndexProd.value);
      try { debugPrint('[BlinkMap][alteration] Current liveBlinkIndexProd.value: ${liveBlinkIndexProd.value}'); } catch (_) {}
      bool changed = false;
      for (final p in products) {
        final pid = p.id;
        if (pid == null) continue;
        final labels = stepLabelsFor(pid);
        try { debugPrint('[BlinkMap][alteration] Processing pid=$pid, labels=$labels'); } catch (_) {}
        final target = computeBlinkTargetLabel(qos, pid, labels);
        final newIdx = target == null ? null : resolveIndexForLabel(labels, target);
        final oldIdx = map[pid];
        if (newIdx != oldIdx) {
          changed = true;
          map[pid] = newIdx;
          try { debugPrint('[BlinkMap][alteration] CHANGED: pid=$pid label=$target idx=$newIdx oldIdx=$oldIdx'); } catch (_) {}
        } else {
          try { debugPrint('[BlinkMap][alteration] NO CHANGE: pid=$pid label=$target idx=$newIdx oldIdx=$oldIdx'); } catch (_) {}
        }
        try { debugPrint('[BlinkMap][alteration] pid='+pid.toString()+' label='+(target ?? 'null')+' idx='+(newIdx?.toString() ?? 'null')+' oldIdx='+(oldIdx?.toString() ?? 'null')); } catch (_) {}
      }
      if (changed) {
        // Defer ValueNotifier update to avoid setState during build
        Future.microtask(() {
          liveBlinkIndexProd.value = map;
          try { debugPrint('[BlinkMap][alteration] Updated blink map: $map'); } catch (_) {}
        });
      } else {
        try { debugPrint('[BlinkMap][alteration] No changes, blink map unchanged: $map'); } catch (_) {}
      }
    }
    
    // Initialize blink index from parent's liveQos when it changes (API or Socket)
    // Use useValueListenable to reactively listen to liveQos changes
    final currentQos = useValueListenable(liveQos);
    useEffect(() {
      final qos = currentQos;
      if (qos != null && qos.isNotEmpty) {
        try { debugPrint('[BLINK][alteration] liveQos changed, calling updateBlinkIndexFromQos'); } catch (_) {}
        // Defer the update to avoid setState during build
        Future.microtask(() {
          updateBlinkIndexFromQos(qos);
          try { debugPrint('[BLINK][alteration] Initialized from parent liveQos'); } catch (_) {}
        });
      }
      return null;
    }, [currentQos]);
    
    useEffect(() {
      try { debugPrint('[SOCKET] Attempting connect: channel=designer_order_update, orderId='+orderId.toString()+', section=product'); } catch (_) {}
      final login = context.read<GlobalDataCubit>().loginModel;
      final storeId = login?.user?.storeId ?? login?.worker?.storeId;
      final joinRole = 'admin';
      // Preload cached steps (local) for instant UI while waiting for server
      Future.microtask(() async {
        try {
          final ordNum = orderNumber;
          final sId = (storeId ?? '').toString();
          final Map<String, int> map = {};
          for (final p in products) {
            final pid = p.id;
            if (pid != null) {
              final v = await StepperStatusCache.getStep(storeId: sId, orderNumber: ordNum, productId: pid);
              if (v != null) map[pid] = v;
            }
          }
          cachedStepIndex.value = map;
          try { debugPrint('[BUS][cache-load] order='+ordNum+' entries='+map.length.toString()); } catch (_) {}
        } catch (_) {}
      });
      // Prime qos from API status so blink works even before first socket payload (like working code)
      try {
        if (liveQos.value == null && orderStatus != null) {
          liveQos.value = statusToQos();
          try { debugPrint('[SOCKET][alteration] Initialized liveQos from API status'); } catch (_) {}
        }
      } catch (_) {}
      // Register onAny handler FIRST to ensure it catches all events
      try { debugPrint('[SOCKET][alteration] Registering onAny handler BEFORE onConnect...'); } catch (_) {}
      socket.onAny((event, data) {
        try { debugPrint('[SOCKET][ANY][alteration] Event: $event, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
        try {
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          try { debugPrint('[SOCKET][alteration] payload received, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
          try { debugPrint('[SOCKET][alteration] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}'); } catch (_) {}
          try { debugPrint('[SOCKET][alteration] Checking socketLogOnly.value: ${socketLogOnly.value}, will process: ${!socketLogOnly.value}'); } catch (_) {}
          if (!socketLogOnly.value) {
            try { debugPrint('[SOCKET][alteration] Processing socket payload...'); } catch (_) {}
            final rawQos = payload['quickOrderStatus'];
            try { debugPrint('[SOCKET][alteration] rawQos type: ${rawQos.runtimeType}, is Map: ${rawQos is Map<String, dynamic>}'); } catch (_) {}
            if (rawQos is Map<String, dynamic>) {
              try { debugPrint('[SOCKET][alteration] Processing quickOrderStatus'); } catch (_) {}
              // Normalize QOS format to ensure aligned array is in correct format
              List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                return (list ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'status': e['status'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'status': (e as dynamic).status,
                      };
                    })
                    .toList();
              }
              final qos = <String, dynamic>{
                'aligned': (rawQos['aligned'] ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'alignedTo': e['alignedTo'],
                          'alignedStatus': e['alignedStatus'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'alignedTo': (e as dynamic).alignedTo,
                        'alignedStatus': (e as dynamic).alignedStatus,
                      };
                    })
                    .toList(),
                'cutterStatus': mapStatus(rawQos['cutterStatus']),
                'mastertailorStatus': mapStatus(rawQos['mastertailorStatus']),
                'stitchingStatus': mapStatus(rawQos['stitchingStatus']),
                'QCStatus': mapStatus(rawQos['QCStatus']),
                'deliveryStatus': mapStatus(rawQos['deliveryStatus']),
              };
              try { debugPrint('[SOCKET][BLINK][onAny] Normalized QOS aligned: ${qos['aligned']}'); } catch (_) {}
              // Update liveQos first
              liveQos.value = qos;
              hasSocketData.value = true;
              
              // Silently call API in background to get latest data (user won't notice)
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
              // compute per-product step like product card
              try {
                final Map<String, int> updated = Map<String, int>.from(liveStepIndexProd.value);
                int stepFor(String pid) {
                  int s = -1;
                  bool present(List<dynamic>? arr) => (arr ?? []).any(
                        (e) => e is Map && ((e['productId'] ?? e['productID']) == pid),
                      );
                  if (present(qos['cutterStatus'])) s = 1;
                  if (present(qos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                  if (present(qos['stitchingStatus'])) s = s < 3 ? 3 : s;
                  if (present(qos['QCStatus'])) s = s < 4 ? 4 : s;
                  if (present(qos['deliveryStatus'])) s = s < 5 ? 5 : s;
                  return s;
                }
                for (final p in products) {
                  final pid = p.id;
                  if (pid != null) {
                    final cs = stepFor(pid);
                    if (cs >= 0) updated[pid] = cs;
                  }
                }
                liveStepIndexProd.value = updated;
              } catch (_) {}
              // IMPORTANT: Call updateBlinkIndexFromQos directly after updating liveQos
              // This ensures blink index is updated immediately without waiting for useEffect
              try { debugPrint('[SOCKET][BLINK][onAny] Calling updateBlinkIndexFromQos with qos: $qos'); } catch (_) {}
              updateBlinkIndexFromQos(qos);
              try { debugPrint('[SOCKET][BLINK][onAny] After updateBlinkIndexFromQos, liveBlinkIndexProd.value: ${liveBlinkIndexProd.value}'); } catch (_) {}
            } else if (payload.containsKey('_id') || payload.containsKey('productData')) {
              // Socket sent full order doc (no quickOrderStatus). Refresh details once and map to qos.
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  var res = await repo.getOrderDetails(orderId, 'b2b');
                  res = res;
                  bool mapped = false;
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                        hasSocketData.value = true;
                        mapped = true;
                      }
                    } catch (_) {}
                  });
                  if (!mapped) {
                    final res2 = await repo.getOrderDetails(orderId, 'b2c');
                    res2.whenOrNull(success: (details) {
                      try {
                        final b2c = details.b2BOrder?.firstOrNull;
                        final s2 = b2c?.quickOrderStatus;
                        if (s2 != null) {
                          List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                            return (list ?? [])
                                .map((e) => {
                                      'productId': (e as dynamic).productId,
                                      'status': (e as dynamic).status,
                                    })
                                .toList();
                          }
                          final mappedQos2 = <String, dynamic>{
                            'aligned': (s2.aligned ?? [])
                                .map((e) => {
                                      'productId': e.productId,
                                      'alignedTo': e.alignedTo,
                                      'alignedStatus': e.alignedStatus,
                                    })
                                .toList(),
                            'cutterStatus': mapStatus(s2.cutterStatus),
                            'mastertailorStatus': mapStatus(s2.mastertailorStatus),
                            'stitchingStatus': mapStatus(s2.stitchingStatus),
                            'QCStatus': mapStatus(s2.qcStatus),
                            'deliveryStatus': mapStatus(s2.deliveryStatus),
                          };
                          liveQos.value = mappedQos2;
                        updateBlinkIndexFromQos(mappedQos2);
                          hasSocketData.value = true;
                        }
                      } catch (_) {}
                    });
                  }
                } catch (_) {}
              });
            }
          }
        } catch (_) {}
      });
      // Listen to local bus for instant step updates from role screens
      final sub = OrderStepBus.instance.stream.listen((evt) {
        try {
          final matchOrder = (evt.orderId != null && evt.orderId == orderId) || (evt.orderNumber == orderNumber);
          final matchProduct = products.any((p) => p.id == evt.productId);
          if ((matchOrder || matchProduct) && (evt.productId).isNotEmpty) {
            try { debugPrint('[BUS][recv] orderId='+(evt.orderId ?? '')+' order='+evt.orderNumber+' productId='+evt.productId+' step='+evt.step.toString()); } catch (_) {}
            final m = Map<String, int>.from(liveStepIndexProd.value);
            m[evt.productId] = evt.step;
            liveStepIndexProd.value = m;
            final c = Map<String, int>.from(cachedStepIndex.value);
            c[evt.productId] = evt.step;
            cachedStepIndex.value = c;
          }
        } catch (_) {}
      });
      socket.onConnect(() async {
        try { debugPrint('[SOCKET][alteration] onConnect OK, storeId: $storeId'); } catch (_) {}
        if (storeId != null) {
          socket.emit('join-store', {'storeId': storeId, 'role': joinRole});
          try { debugPrint('[SOCKET] emit join-store: storeId='+storeId.toString()+' role='+joinRole.toString()); } catch (_) {}
          try {
            socket.emit('join-store', {'storeId': storeId, 'role': 'designer'});
            debugPrint('[SOCKET] emit join-store: storeId='+storeId.toString()+' role=designer');
          } catch (_) {}
          // delayed re-join to avoid race with server room binding
          Future.delayed(const Duration(milliseconds: 500), () {
            try {
              socket.emit('join-store', {'storeId': storeId, 'role': joinRole});
              socket.emit('join-store', {'storeId': storeId, 'role': 'designer'});
              debugPrint('[SOCKET] re-join-store after delay');
            } catch (_) {}
          });
        }
        try {
          final health = await socket.checkDesignerOrderUpdate(storeId: storeId, role: joinRole, timeout: const Duration(seconds: 5));
          try { debugPrint(health.toString()); } catch (_) {}
        } catch (_) {}
        try {
          // Explicit listener to ensure we log payloads immediately when they arrive
          socket.socket.on('designer_order_update', (data) {
            try {
              if (data == null) {
                debugPrint('[SOCKET][direct] payload: <null>');
              } else {
                final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
                debugPrint('[SOCKET][direct] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}');
              }
            } catch (_) {}
          });
        } catch (_) {}
      });
      try { debugPrint('[SOCKET][alteration] Socket setup complete, isConnected: ${socket.isConnected()}'); } catch (_) {}
      if (!socket.isConnected()) {
        try { debugPrint('[SOCKET][alteration] Socket not connected, calling connect()...'); } catch (_) {}
        socket.connect();
      } else {
        try { debugPrint('[SOCKET][alteration] Socket already connected'); } catch (_) {}
      }
      return () {
        try { debugPrint('[SOCKET][alteration] Cleaning up socket...'); } catch (_) {}
        try { sub.cancel(); } catch (_) {}
        socket.dispose();
      };
    }, [socket]);
    useEffect(() {
      final data = socketStream.data;
      if (data == null) return null;
      try {
        if (data is Map) {
          try { debugPrint('[SOCKET] designer_order_update received'); } catch (_) {}
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          try { debugPrint('[SOCKET] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}'); } catch (_) {}
          if (socketLogOnly.value) { return null; }
          if (payload['quickOrderStatus'] is Map<String, dynamic>) {
            final rawQos = (payload['quickOrderStatus'] as Map<String, dynamic>);
            try { debugPrint('[SOCKET] quickOrderStatus keys: ${rawQos.keys}'); } catch (_) {}
            // Normalize QOS format to ensure aligned array is in correct format
            List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
              return (list ?? [])
                  .map((e) {
                    if (e is Map) {
                      return {
                        'productId': e['productId'] ?? e['productID'],
                        'status': e['status'],
                      };
                    }
                    return {
                      'productId': (e as dynamic).productId,
                      'status': (e as dynamic).status,
                    };
                  })
                  .toList();
            }
            final qos = <String, dynamic>{
              'aligned': (rawQos['aligned'] ?? [])
                  .map((e) {
                    if (e is Map) {
                      return {
                        'productId': e['productId'] ?? e['productID'],
                        'alignedTo': e['alignedTo'],
                        'alignedStatus': e['alignedStatus'],
                      };
                    }
                    return {
                      'productId': (e as dynamic).productId,
                      'alignedTo': (e as dynamic).alignedTo,
                      'alignedStatus': (e as dynamic).alignedStatus,
                    };
                  })
                  .toList(),
              'cutterStatus': mapStatus(rawQos['cutterStatus']),
              'mastertailorStatus': mapStatus(rawQos['mastertailorStatus']),
              'stitchingStatus': mapStatus(rawQos['stitchingStatus']),
              'QCStatus': mapStatus(rawQos['QCStatus']),
              'deliveryStatus': mapStatus(rawQos['deliveryStatus']),
            };
            try { debugPrint('[SOCKET][BLINK] Normalized QOS aligned: ${qos['aligned']}'); } catch (_) {}
            liveQos.value = qos;
            updateBlinkIndexFromQos(qos);
            hasSocketData.value = true;
            // compute per-product step like product card
            try {
              final Map<String, int> updated = Map<String, int>.from(liveStepIndex.value);
              int stepFor(String pid) {
                int s = -1;
                bool present(List<dynamic>? arr) => (arr ?? []).any(
                      (e) => e is Map && ((e['productId'] ?? e['productID']) == pid),
                    );
                if (present(qos['cutterStatus'])) s = 1;
                if (present(qos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                if (present(qos['stitchingStatus'])) s = s < 3 ? 3 : s;
                if (present(qos['QCStatus'])) s = s < 4 ? 4 : s;
                if (present(qos['deliveryStatus'])) s = s < 5 ? 5 : s;
                return s;
              }
              for (final p in products) {
                final pid = p.id;
                if (pid != null) {
                  final cs = stepFor(pid);
                  if (cs >= 0) updated[pid] = cs;
                }
              }
              liveStepIndex.value = updated;
            } catch (_) {}
          } else {
            try { debugPrint('[SOCKET] quickOrderStatus missing or invalid'); } catch (_) {}
          }
        }
      } catch (_) {}
      return null;
    }, [socketStream.data]);

    // Lightweight fallback polling (no full rebuild)
    useEffect(() {
      Timer? timer;
      Future<void> poll() async {
        if (hasSocketData.value == true) return;
        try {
          final repo = sl<MyOrderRepo>();
          var res = await repo.getOrderDetails(orderId, 'b2b');
          bool mapped = false;
          res.whenOrNull(success: (details) {
            try {
              final b = details.b2BOrder?.firstOrNull;
              final s = b?.quickOrderStatus;
              if (s != null) {
                List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                  return (list ?? [])
                      .map((e) => {
                            'productId': (e as dynamic).productId,
                            'status': (e as dynamic).status,
                          })
                      .toList();
                }
                final qos = <String, dynamic>{
                  'aligned': (s.aligned ?? [])
                      .map((e) => {
                            'productId': e.productId,
                            'alignedTo': e.alignedTo,
                            'alignedStatus': e.alignedStatus,
                          })
                      .toList(),
                  'cutterStatus': mapStatus(s.cutterStatus),
                  'mastertailorStatus': mapStatus(s.mastertailorStatus),
                  'stitchingStatus': mapStatus(s.stitchingStatus),
                  'QCStatus': mapStatus(s.qcStatus),
                  'deliveryStatus': mapStatus(s.deliveryStatus),
                };
                liveQos.value = qos;
                updateBlinkIndexFromQos(qos);
                mapped = true;
              }
            } catch (_) {}
          });
          if (!mapped) {
            final res2 = await repo.getOrderDetails(orderId, 'b2c');
            res2.whenOrNull(success: (details) {
              try {
                final b = details.b2BOrder?.firstOrNull;
                final s = b?.quickOrderStatus;
                if (s != null) {
                  List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                    return (list ?? [])
                        .map((e) => {
                              'productId': (e as dynamic).productId,
                              'status': (e as dynamic).status,
                            })
                        .toList();
                  }
                  final qos = <String, dynamic>{
                    'aligned': (s.aligned ?? [])
                        .map((e) => {
                              'productId': e.productId,
                              'alignedTo': e.alignedTo,
                              'alignedStatus': e.alignedStatus,
                            })
                        .toList(),
                    'cutterStatus': mapStatus(s.cutterStatus),
                    'mastertailorStatus': mapStatus(s.mastertailorStatus),
                    'stitchingStatus': mapStatus(s.stitchingStatus),
                    'QCStatus': mapStatus(s.qcStatus),
                    'deliveryStatus': mapStatus(s.deliveryStatus),
                  };
                  liveQos.value = qos;
                  updateBlinkIndexFromQos(qos);
                }
              } catch (_) {}
            });
          }
        } catch (_) {}
      }
      timer = Timer.periodic(const Duration(seconds: 2), (_) => poll());
      return () {
        timer?.cancel();
      };
    }, [orderId, hasSocketData.value]);
    var getCurrentStatus = useCallback((String id) {
      // Prefer live socket status when available
      final qos = liveQos.value;
      bool has(List<dynamic>? arr) => (arr ?? []).any((e) => e is Map && e['productId'] == id);
      if (qos != null) {
        if (has(qos['deliveryStatus'])) return 'delivery';
        if (has(qos['QCStatus'])) return 'qc';
        if (has(qos['stitchingStatus'])) return 'stitching';
        if (has(qos['mastertailorStatus'])) return 'master';
        if (has(qos['cutterStatus'])) return 'cutter';
        return 'order';
      }
      if (orderStatus?.deliveryStatus?.indexWhere((e) => e.productId == id) != -1) return 'delivery';
      if (orderStatus?.qcStatus?.indexWhere((e) => e.productId == id) != -1) return 'qc';
      if (orderStatus?.stitchingStatus?.indexWhere((e) => e.productId == id) != -1) return 'stitching';
      if (orderStatus?.mastertailorStatus?.indexWhere((e) => e.productId == id) != -1) return 'master';
      if (orderStatus?.cutterStatus?.indexWhere((e) => e.productId == id) != -1) return 'cutter';
      return 'order';
    }, [orderStatus, liveQos.value]);

    var getWorkerNameForStep = useCallback((String productId, String step) {
      final defaultStoreName = context.read<GlobalDataCubit>().loginModel?.user?.name ?? '...';
      final qos = liveQos.value;
      String? fromAligned(String label) {
        final a = ((qos?['aligned'] as List?) ?? [])
            .whereType<Map>()
            .firstWhereOrNull((e) => (e['productId'] == productId));
        if (a == null) return null;
        final at = (a['alignedTo']?.toString() ?? '').toLowerCase();
        final name = (a['workerName']?.toString() ?? '').trim();
        if (label == 'Dyeing' && at.contains('help')) return name.isNotEmpty ? name : null;
        if (label == 'Master' && at.contains('master')) return name.isNotEmpty ? name : null;
        if (label == 'Embroidery' && at.contains('embro')) return name.isNotEmpty ? name : null;
        if (label == 'Stitching' && at.contains('stitch')) return name.isNotEmpty ? name : null;
        if (label == 'QC' && at.contains('qc')) return name.isNotEmpty ? name : null;
        if (label == 'Trims' && at.contains('trim')) return name.isNotEmpty ? name : null;
        if ((label == 'Delivery' || label == 'Delievery') && at.contains('deliv')) return name.isNotEmpty ? name : null;
        if (label == 'Cutter' && at.contains('cutt')) return name.isNotEmpty ? name : null;
        return null;
      }
      String? fromStatus(String label) {
        List<dynamic>? arr;
        switch (label) {
          case 'Cutter':
            arr = qos?['cutterStatus'];
            break;
          case 'Master':
          case 'Dyeing':
            arr = qos?['mastertailorStatus'];
            break;
          case 'Embroidery':
          case 'Stitching':
            arr = qos?['stitchingStatus'];
            break;
          case 'QC':
            arr = qos?['QCStatus'];
            break;
          case 'Delivery':
          case 'Delievery':
            arr = qos?['deliveryStatus'];
            break;
        }
        final m = (arr ?? [])
            .whereType<Map>()
            .firstWhereOrNull((e) => (e['productId'] == productId || e['productID'] == productId));
        final name = (m?['workerName']?.toString() ?? '').trim();
        return name.isNotEmpty ? name : null;
      }
      String? liveNameFor(String label) => fromAligned(label) ?? fromStatus(label);

      // fallback to static orderStatus when live not available
      final String? staticName = (() {
        bool deliveredDone() => (orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId) != null);
        switch (step) {
          case 'Order':
            return customer;
          case 'Cutting':
          case 'Cutter':
          case 'F-Cutting': {
            // First check liveQos for worker name (even if completed)
            final qos = liveQos.value;
            if (qos != null) {
              final aligned = ((qos['aligned'] as List?) ?? [])
                  .cast<dynamic>()
                  .whereType<Map>()
                  .firstWhereOrNull((e) => e['productId'] == productId);
              if (aligned != null) {
                final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
                final workerName = (aligned['workerName']?.toString() ?? '').trim();
                if (alignedTo.contains('cutt') && workerName.isNotEmpty) {
                  return workerName;
                }
              }
            }
            // Fallback to orderStatus
            final aligned = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo = (aligned?.alignedTo ?? '').toLowerCase();
            // Return worker name even if step is completed - don't check alignedStatus
            if (alignedTo.contains('cutt')) return aligned?.workerName ?? '...';
            final worker = orderStatus?.cutterStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Sourcing':
          case 'Dyeing':
          case 'Master': {
            // First check liveQos for worker name (even if completed)
            final qos = liveQos.value;
            if (qos != null) {
              final aligned = ((qos['aligned'] as List?) ?? [])
                  .cast<dynamic>()
                  .whereType<Map>()
                  .firstWhereOrNull((e) => e['productId'] == productId);
              if (aligned != null) {
                final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
                final workerName = (aligned['workerName']?.toString() ?? '').trim();
                if (step == 'Dyeing' && alignedTo.contains('help') && workerName.isNotEmpty) {
                  return workerName;
                }
                if (step == 'Master' && alignedTo.contains('master') && workerName.isNotEmpty) {
                  return workerName;
                }
              }
            }
            // Fallback to orderStatus
            final aligned = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo = (aligned?.alignedTo ?? '').toLowerCase();
            // Return worker name even if step is completed - don't check alignedStatus
            if (step == 'Dyeing' && alignedTo.contains('help')) return aligned?.workerName ?? '...';
            if (step == 'Master' && alignedTo.contains('master')) return aligned?.workerName ?? '...';
            final worker = orderStatus?.mastertailorStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Embroidery':
          case 'Stitching': {
            // Show workerName for both accepted (false) and completed (true)
            final aligned2 = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo2 = (aligned2?.alignedTo ?? '').toLowerCase();
            final workerName = aligned2?.workerName?.trim();
            // Show workerName if alignedStatus is true (completed) OR false (accepted) - just check if workerName exists
            if (workerName != null && workerName.isNotEmpty) {
              if (step == 'Embroidery' && alignedTo2.contains('embro')) return workerName;
              if (step == 'Stitching' && alignedTo2.contains('stitch')) return workerName;
            }
            final worker = orderStatus?.stitchingStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Trims': {
            // Show workerName for both accepted (false) and completed (true)
            final alignedT = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedToT = (alignedT?.alignedTo ?? '').toLowerCase();
            final workerName = alignedT?.workerName?.trim();
            // Show workerName if alignedTo matches and workerName exists (for both accepted and completed)
            if (alignedToT.contains('trim') && workerName != null && workerName.isNotEmpty) {
              return workerName;
            }
            final workerT = orderStatus?.stitchingStatus?.firstWhereOrNull((e) => e.productId == productId);
            return workerT?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'QC': {
            // Show workerName for both accepted (false) and completed (true)
            final alignedQ = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedToQ = (alignedQ?.alignedTo ?? '').toLowerCase();
            final workerName = alignedQ?.workerName?.trim();
            // Show workerName if alignedTo matches and workerName exists (for both accepted and completed)
            if (alignedToQ.contains('qc') && workerName != null && workerName.isNotEmpty) {
              return workerName;
            }
            final worker = orderStatus?.qcStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Delievery': {
            // Show workerName for both accepted (false) and completed (true)
            final alignedD = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedToD = (alignedD?.alignedTo ?? '').toLowerCase();
            final workerName = alignedD?.workerName?.trim();
            // Show workerName if alignedTo matches and workerName exists (for both accepted and completed)
            if (alignedToD.contains('deliv') && workerName != null && workerName.isNotEmpty) {
              return workerName;
            }
            final worker = orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? '...';
          }
          default:
            return '...';
        }
      })();

      return liveNameFor(step) ?? staticName ?? '...';
    }, [orderStatus, liveQos.value, customer]);

    var isDone = useCallback((String productId, String stepStatus) {
      if (stepStatus == 'Order') return orderStatus?.markedStatus == 'Completed';
      // Prefer product-card style live step index when available
      // NOTE: These indices are persisted in SharedPreferences via StepperStatusCache,
      // so once a step index has been reached it never goes backwards (even after app restart).
      int? mapLabel(String label) {
        switch (label) {
          case 'Cutter':
          case 'Cutting':
            return 1;
          case 'Dyeing':
          case 'Master':
            // Treat Dyeing + Master as the same persisted level (2)
            return 2;
          case 'Embroidery':
          case 'Stitching':
            return 3;
          case 'QC':
            return 4;
          case 'Delivery':
          case 'Delievery':
            return 5;
          default:
            return null;
        }
      }
      // Also consider cached step index (written by product card / other screens)
      final cachedIdx = cachedStepIndex.value[productId];
      final mapped = mapLabel(stepStatus);
      if (cachedIdx != null && mapped != null && mapped <= cachedIdx) {
        return true;
      }
      final liveIdx = liveStepIndex.value[productId];
      final stepIdx = mapLabel(stepStatus);
      if (liveIdx != null && stepIdx != null) {
        return stepIdx <= liveIdx;
      }
      final qos = liveQos.value;
      // For DONE calculation we consider only real completion, not accept/in-progress.
      bool completedOnly(List<dynamic>? arr) => (arr ?? []).any((e) {
            if (e is! Map) return false;
            if ((e['productId'] ?? e['productID']) != productId) return false;
            final st = (e['status']?.toString() ?? '').toLowerCase();
            if (st.isEmpty) return false;
            return st == 'completed' || st.contains('complete');
          });
      // Check the specific step that is being asked about, not all steps
      if (qos != null) {
        bool isCompleted = false;
        switch (stepStatus) {
          case 'Sourcing':
          case 'Dyeing':
          case 'Master':
            // Treat helper/master alignedStatus==true as completed
            final aligned = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatus = aligned['alignedStatus'] == true;
            
            // Dyeing is completed if:
            // 1. Helper alignedStatus==true (Dyeing completed by helper)
            // 2. Master alignedStatus==true/false (Master accepted/completed means Dyeing was already done)
            // 3. mastertailorStatus has any entry (means Dyeing was done)
            final helperCompleted = (stepStatus == 'Dyeing') &&
                (alignedTo.contains('help') && alignedStatus);
            // If Master has accepted/completed, Dyeing must have been completed first
            final masterAcceptedOrCompleted = (stepStatus == 'Dyeing') &&
                (alignedTo.contains('master'));
            final helperCompletedInStatus = (stepStatus == 'Dyeing') &&
                completedOnly(qos['mastertailorStatus']);
            
            // Master is completed if mastertailor alignedStatus==true OR if mastertailorStatus has Completed for Master
            final masterCompleted = (stepStatus == 'Master') &&
                (alignedTo.contains('master') && alignedStatus);
            final masterCompletedInStatus = (stepStatus == 'Master') &&
                completedOnly(qos['mastertailorStatus']);
            
            // For Dyeing: check helper alignment OR Master alignment (Master accepting means Dyeing was done) OR mastertailorStatus
            // For Master: check master alignment AND mastertailorStatus
            isCompleted = (stepStatus == 'Dyeing') 
                ? (helperCompleted || masterAcceptedOrCompleted || helperCompletedInStatus)
                : (masterCompleted || masterCompletedInStatus);
            break;
          case 'Embroidery':
          case 'Stitching':
            // Treat embroidery/stitching similar to Dyeing/Master:
            // - Stitching accept/completion implies Embroidery was already done.
            final aligned2 = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final alignedTo2 = (aligned2['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatus2 = aligned2['alignedStatus'] == true;

            // Embroidery completed explicitly on embroidery role
            final embCompletedByAlign = (stepStatus == 'Embroidery') &&
                (alignedTo2.contains('embro') && alignedStatus2);
            // If alignedTo is stitching, we assume Embroidery was already done (can't go to stitching without embroidery)
            final embImpliedByStitch = (stepStatus == 'Embroidery') &&
                alignedTo2.contains('stitch');

            final stitchingCompletedByAlign = (stepStatus == 'Stitching') &&
                (alignedTo2.contains('stitch') && alignedStatus2);

            final stitchingCompletedInStatus = completedOnly(qos['stitchingStatus']);

            isCompleted = (stepStatus == 'Embroidery')
                ? (embCompletedByAlign || embImpliedByStitch || stitchingCompletedInStatus)
                : (stitchingCompletedByAlign || stitchingCompletedInStatus);
            break;
          case 'Trims': {
            final alignedT = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final alignedToT = (alignedT['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatusT = alignedT['alignedStatus'] == true;
            final trimsCompleted = (stepStatus == 'Trims') &&
                (alignedToT.contains('trim') && alignedStatusT);
            // Agar QC ya Delivery COMPLETE ho chuka hai, ya alignment QC/Delivery par aa chuka hai,
            // to Trims ko bhi done maanenge (flow Trims se aage badh chuka hai).
            final qcOrDeliveryCompleted =
                completedOnly(qos['QCStatus']) ||
                    completedOnly(qos['deliveryStatus']) ||
                    alignedToT.contains('qc') ||
                    alignedToT.contains('deliv');
            // Also check if trimsStatus array exists and has completed status
            final trimsInStatus = completedOnly(qos['trimsStatus']);
            isCompleted = trimsCompleted || trimsInStatus || qcOrDeliveryCompleted;
            break;
          }
          case 'QC': {
            final alignedQ = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final qcCompleted = ((alignedQ['alignedTo']?.toString() ?? '').toLowerCase().contains('qc')) &&
                (alignedQ['alignedStatus'] == true);
            isCompleted = qcCompleted || completedOnly(qos['QCStatus']);
            break;
          }
          case 'Delivery':
          case 'Delievery': {
            final alignedD = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final delCompleted = ((alignedD['alignedTo']?.toString() ?? '').toLowerCase().contains('deliv')) &&
                (alignedD['alignedStatus'] == true);
            isCompleted = delCompleted || completedOnly(qos['deliveryStatus']);
            break;
          }
          case 'Cutter':
          case 'Cutting': {
            final alignedC = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final cutterCompleted = ((alignedC['alignedTo']?.toString() ?? '').toLowerCase().contains('cutt')) &&
                (alignedC['alignedStatus'] == true);
            isCompleted = cutterCompleted || completedOnly(qos['cutterStatus']);
            break;
          }
          default:
            isCompleted = false;
        }
        return isCompleted;
      }
      // Fallback: Check specific step status from orderStatus (API data)
      // Don't mark all previous steps as completed - check each step individually
      final aligned = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
      final aTo = (aligned?.alignedTo ?? '').toLowerCase();
      final aOk = aligned?.alignedStatus == true;
      
      // Check if THIS specific step is completed based on aligned status
      if (aOk) {
        // If Master is completed, Dyeing must have been completed first
        if (stepStatus == 'Dyeing' && (aTo.contains('help') || aTo.contains('master'))) return true;
        if (stepStatus == 'Master' && aTo.contains('master')) return true;
        if (stepStatus == 'Embroidery' && aTo.contains('embro')) return true;
        if (stepStatus == 'Stitching' && aTo.contains('stitch')) return true;
        if (stepStatus == 'Trims' && aTo.contains('trim')) return true;
        if (stepStatus == 'QC' && aTo.contains('qc')) return true;
        if (stepStatus == 'Delivery' && aTo.contains('deliv')) return true;
        if (stepStatus == 'Cutter' && aTo.contains('cutt')) return true;
      }
      // Also check if Master is accepted/completed (even if alignedStatus is false for Master, if alignedTo is master, Dyeing was done)
      if (stepStatus == 'Dyeing') {
        final alignedForDyeing = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
        final alignedToForDyeing = (alignedForDyeing?.alignedTo ?? '').toLowerCase();
        // If alignedTo is 'master', it means Master accepted/completed, so Dyeing must have been done
        if (alignedToForDyeing.contains('master')) return true;
      }
      
      // Check mastertailorStatus array for Dyeing/Master completion (even when alignedTo changes)
      // This ensures Dyeing shows as completed even when Master accepts
      if (stepStatus == 'Dyeing' || stepStatus == 'Master') {
        final mastertailorStatus = orderStatus?.mastertailorStatus;
        if (mastertailorStatus != null) {
          // For Dyeing: check if there's any completed entry (Dyeing stays completed even when alignedTo changes to master)
          // For Master: check if there's any completed entry
          final completed = mastertailorStatus.any((e) => 
            e.productId == productId && 
            (e.status?.toString().toLowerCase() == 'completed' || 
             e.status?.toString().toLowerCase().contains('complete') == true ||
             e.status?.toString().toLowerCase().contains('accept') == true ||
             e.status?.toString().toLowerCase().contains('inprogress') == true ||
             e.status?.toString().toLowerCase().contains('in-progress') == true)
          );
          if (completed) return true;
        }
        // Also check liveQos.value for mastertailorStatus (more up-to-date)
        final liveQosValue = liveQos.value;
        if (liveQosValue != null) {
          final liveMastertailorStatus = liveQosValue['mastertailorStatus'] as List?;
          if (liveMastertailorStatus != null) {
            final liveCompleted = liveMastertailorStatus.any((e) => 
              e is Map && 
              (e['productId'] ?? e['productID']) == productId && 
              (e['status']?.toString().toLowerCase() == 'completed' || 
               e['status']?.toString().toLowerCase().contains('complete') == true ||
               e['status']?.toString().toLowerCase().contains('accept') == true ||
               e['status']?.toString().toLowerCase().contains('inprogress') == true ||
               e['status']?.toString().toLowerCase().contains('in-progress') == true)
            );
            if (liveCompleted) return true;
          }
        }
      }
      
      // Check currentStatus for specific step
      final currentStatus = getCurrentStatus(productId);
      if (stepStatus == 'Delivery' && currentStatus == 'delivery') return true;
      if (stepStatus == 'QC' && currentStatus == 'qc') return true;
      if (stepStatus == 'Stitching' && currentStatus == 'stitching') return true;
      if (stepStatus == 'Master' && currentStatus == 'master') return true;
      if (stepStatus == 'Cutter' && currentStatus == 'cutter') return true;
      
      return false;
    }, [orderStatus, liveQos.value]);

    // Helper function to get step availability time and check if overdue
    String? getStepElapsedTime(String productId, String stepLabel, List<String> stepSequence, {bool useIsDoneFor = false, List<String>? customSequence}) {
      // Don't show time if step is done
      // _OrderProductList only has isDone, not isDoneFor
      final isStepDone = isDone(productId, stepLabel);
      if (isStepDone) return null;
      
      // Get order creation time from orderDate parameter
      final orderCreatedAt = orderDate;
      if (orderCreatedAt == null || orderCreatedAt.isEmpty) return null;
      
      DateTime? stepAvailableTime;
      final stepIndex = stepSequence.indexOf(stepLabel);
      if (stepIndex == -1) return null;
      
      // Check if previous step is done (step is available)
      bool isStepAvailable = false;
      if (stepIndex == 0) {
        // Order step is always available from order creation
        isStepAvailable = true;
        stepAvailableTime = DateTime.tryParse(orderCreatedAt);
      } else {
        // Check if previous step is completed
        final prevStep = stepSequence[stepIndex - 1];
        final isPrevDone = isDone(productId, prevStep);
        
        if (!isPrevDone) return null; // Step not available yet
        
        isStepAvailable = true;
        
        // Find when previous step was completed
        DateTime? prevCompletedTime;
        
        // Map step labels to status fields
        if (prevStep == 'Order') {
          // Order completion is markedStatus
          if (orderStatus?.markedStatus == 'Completed') {
            prevCompletedTime = DateTime.tryParse(orderCreatedAt);
          }
        } else if (prevStep == 'Cutter') {
          final cutter = orderStatus?.cutterStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = cutter?.timmer1 ?? cutter?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Master' || prevStep == 'Dyeing') {
          final master = orderStatus?.mastertailorStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = master?.timmer1 ?? master?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Stitching' || prevStep == 'Embroidery') {
          final stitch = orderStatus?.stitchingStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = stitch?.timmer1 ?? stitch?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'QC') {
          final qc = orderStatus?.qcStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = qc?.timmer1 ?? qc?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Delivery') {
          final del = orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId);
          final timmerStr = del?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'F-Delievery' || prevStep == 'F-Received' || prevStep == 'Sourcing') {
          // These steps don't have status tracking, use order creation time
          prevCompletedTime = DateTime.tryParse(orderCreatedAt);
        }
        
        stepAvailableTime = prevCompletedTime ?? DateTime.tryParse(orderCreatedAt);
      }
      
      if (!isStepAvailable || stepAvailableTime == null) return null;
      
      final now = DateTime.now();
      final elapsed = now.difference(stepAvailableTime);
      final twoHours = Duration(hours: 2);
      
      if (elapsed > twoHours) {
        // Format as "H:MM minutes"
        final totalMinutes = elapsed.inMinutes;
        final hours = totalMinutes ~/ 60;
        final minutes = totalMinutes % 60;
        return '${hours}H:${minutes.toString().padLeft(2, '0')}M';
      }
      
      return null;
    }

    String _normalizeStrict(String? value) => value?.trim().toLowerCase() ?? '';
    String _normalizeLoose(String? value) =>
        value == null ? '' : value.replaceAll(RegExp(r'[^a-z0-9]'), '').toLowerCase();

    bool _matchesAnyId(String? target, Iterable<String?> candidates) {
      if (target == null || target.trim().isEmpty) return false;
      final normTarget = _normalizeStrict(target);
      final looseTarget = _normalizeLoose(target);
      for (final candidate in candidates) {
        if (candidate == null || candidate.trim().isEmpty) continue;
        final normCandidate = _normalizeStrict(candidate);
        if (normCandidate.isNotEmpty && normCandidate == normTarget) return true;
        final looseCandidate = _normalizeLoose(candidate);
        if (looseCandidate.isNotEmpty && looseCandidate == looseTarget) return true;
      }
      return false;
    }

    NotAssignedProductId? _findNotAssignedEntry(String productId, dynamic product) {
      String? safeGet(dynamic obj, String prop) {
        if (obj == null) return null;
        try {
          switch (prop) {
            case 'productNumber':
              final value = (obj as dynamic).productNumber;
              return value?.toString();
            case 'fabDashNumber':
              final value = (obj as dynamic).fabDashNumber;
              return value?.toString();
            default:
              return null;
          }
        } catch (e) {
          // Property doesn't exist on this type, return null
          return null;
        }
      }

      final candidates = <String?>{
        productId,
        product?.id?.toString(),
        safeGet(product, 'productNumber'),
        product?.name?.toString(),
        safeGet(product, 'fabDashNumber'),
      };
      candidates.removeWhere((element) => element == null || element!.trim().isEmpty);
      if (candidates.isEmpty) return null;
      return orderStatus?.notAssignedProductIds?.firstWhereOrNull(
        (entry) => _matchesAnyId(entry.productId?.toString(), candidates),
      );
    }

    var getStepsForProduct = useCallback((String productId) {
      // For alteration orders, only 5 steps: Order → Master → Stitching → QC → Delivery
      final stepSequence = ['Order', 'Master', 'Stitching', 'QC', 'Delivery'];
      final dynamic productEntry = products.firstWhereOrNull((p) => p.id == productId);
      final notAssignedEntry = _findNotAssignedEntry(productId, productEntry);
      
      // Safe property access for dynamic objects
      bool? safeGetBool(dynamic obj, String prop) {
        if (obj == null) return null;
        try {
          switch (prop) {
            case 'isHelper':
              return (obj as dynamic).isHelper as bool?;
            case 'isEmbroidery':
              return (obj as dynamic).isEmbroidery as bool?;
            default:
              return null;
          }
        } catch (_) {
          return null;
        }
      }
      
      try {
        debugPrint('[Stepper][Alteration] id=$productId');
      } catch (_) {}
      
      // Only 5 steps for alteration: Order → Master → Stitching → QC → Delivery
      final steps = [
        StepData('Order', topLabel: getWorkerNameForStep(productId, 'Order'), done: isDone(productId, 'Order')),
        StepData('Master', topLabel: getWorkerNameForStep(productId, 'Master'), done: isDone(productId, 'Master')),
        StepData('Stitching',
            topLabel: getWorkerNameForStep(productId, 'Stitching'), done: isDone(productId, 'Stitching')),
        StepData('QC', topLabel: getWorkerNameForStep(productId, 'QC'), done: isDone(productId, 'QC')),
        StepData('Delivery', topLabel: getWorkerNameForStep(productId, 'Delivery'), done: isDone(productId, 'Delivery')),
      ];
      
      // Add overdue info to each step
      return steps.map((step) {
        final elapsedTime = step.isDisabled ? null : getStepElapsedTime(productId, step.label, stepSequence, useIsDoneFor: true, customSequence: stepSequence);
        final isOverdue = elapsedTime != null && !step.isDisabled;
        return StepData(
          step.label,
          topLabel: step.topLabel,
          done: step.done,
          isOverdue: isOverdue,
          elapsedTimeText: elapsedTime,
          isDisabled: step.isDisabled,
        );
      }).toList();
    }, [orderStatus, orderDate, liveQos.value]);

    // Ensure parent widget rebuilds when liveQos changes
    useValueListenable(liveQos); // This triggers rebuild when liveQos.value changes
    
    // Continuous API polling every second (silent, user won't notice)
    useEffect(() {
      Timer? pollTimer;
      Future<void> pollApi() async {
        try {
          final repo = sl<MyOrderRepo>();
          final res = await repo.getOrderDetails(orderId, 'b2b');
          res.whenOrNull(success: (details) {
            try {
              final b = details.b2BOrder?.firstOrNull;
              final s = b?.quickOrderStatus;
              if (s != null) {
                List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                  return (list ?? [])
                      .map((e) => {
                            'productId': (e as dynamic).productId,
                            'status': (e as dynamic).status,
                          })
                      .toList();
                }
                final mappedQos = <String, dynamic>{
                  'aligned': (s.aligned ?? [])
                      .map((e) => {
                            'productId': e.productId,
                            'alignedTo': e.alignedTo,
                            'alignedStatus': e.alignedStatus,
                          })
                      .toList(),
                  'cutterStatus': mapStatus(s.cutterStatus),
                  'mastertailorStatus': mapStatus(s.mastertailorStatus),
                  'stitchingStatus': mapStatus(s.stitchingStatus),
                  'QCStatus': mapStatus(s.qcStatus),
                  'deliveryStatus': mapStatus(s.deliveryStatus),
                };
                liveQos.value = mappedQos;
                updateBlinkIndexFromQos(mappedQos);
              }
            } catch (_) {}
          });
        } catch (_) {}
      }
      // Start polling immediately, then every 1 second
      pollApi();
      pollTimer = Timer.periodic(const Duration(seconds: 1), (_) => pollApi());
      return () {
        pollTimer?.cancel();
      };
    }, [orderId]);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(products.length, (index) {
        // Socket handled at list scope; use `liveQos` from parent
        ProducAltreationtDatumProduct item = products[index];
        final productId = item.id ?? '';
        MeasuremenAltreationtDatumProduct? mItem = measurements.firstWhereOrNull((e) => e.productId == productId);
        SpecialInstructionDatumProduct? sItem = specialInstructions.firstWhereOrNull((e) => e.productId == productId);

        final steps = getStepsForProduct(productId);
        
        // Compute blinkIndex inline (like working code) - EXACT SAME LOGIC AS WORKING CODE
        // Always use liveQos.value directly to get latest data (not qosValue which might be stale)
        final computedBlinkIndex = (() {
          final qos = liveQos.value ?? statusToQos(); // Always use latest liveQos.value
          if (qos.isEmpty) return null;
          
          final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                (e) => (e is Map) && ((e['productId'] ?? e['productID']) == productId),
                orElse: () => null,
              ) as Map?;
          
          if (aligned == null) return null;
          
          final alignedTo = aligned['alignedTo']?.toString().toLowerCase();
          final alignedStatusTrue = aligned['alignedStatus'] == true;
          final alignedStatusFalseOrNull = aligned['alignedStatus'] == false || aligned['alignedStatus'] == null;
          
          // Check if step is completed (only "Completed" status, not "Accepted" or "InProgress")
          bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
                (e) => e is Map && ((e['productId'] ?? e['productID']) == productId) && 
                (e['status']?.toString().toLowerCase() == 'completed' || 
                 e['status']?.toString().toLowerCase().contains('complete') == true),
              );
          
          // Check if step is accepted/in-progress (for blink logic - should blink when accepted but not completed)
          bool isAcceptedOrInProgress(List<dynamic>? list) => (list ?? []).any(
                (e) => e is Map && ((e['productId'] ?? e['productID']) == productId) && 
                (e['status']?.toString().toLowerCase().contains('accept') == true ||
                 e['status']?.toString().toLowerCase().contains('inprogress') == true ||
                 e['status']?.toString().toLowerCase().contains('in-progress') == true ||
                 e['status']?.toString().toLowerCase().contains('started') == true),
              );
          
          int? stepForRole(String? role) {
            if (role == null) return null;
            final labels = stepLabelsFor(productId);
            final roleLower = role.toLowerCase();
            
            // Handle mastertailor -> Master (not Dyeing)
            if (roleLower == 'mastertailor' || roleLower == 'master') {
              // Check if Master step is completed
              if (isCompletedIn(qos['mastertailorStatus'])) return null;
              // For mastertailor, always use Master step (not Dyeing)
              return resolveIndexForLabel(labels, 'Master');
            }
            
            // Handle helper -> Dyeing
            if (roleLower == 'helper' || roleLower == 'help') {
              if (isCompletedIn(qos['mastertailorStatus'])) return null;
              return resolveIndexForLabel(labels, 'Dyeing');
            }
            
            // Handle embroidery
            if (roleLower.contains('embro')) {
              if (isCompletedIn(qos['stitchingStatus'])) return null;
              return resolveIndexForLabel(labels, 'Embroidery');
            }
            
            // Handle other roles
            switch (roleLower) {
              case 'cutter':
              case 'cutt':
                return !isCompletedIn(qos['cutterStatus']) ? resolveIndexForLabel(labels, 'Cutter') : null;
              case 'stitching':
              case 'stitch':
                return !isCompletedIn(qos['stitchingStatus']) ? resolveIndexForLabel(labels, 'Stitching') : null;
              case 'qc':
                return !isCompletedIn(qos['QCStatus']) ? resolveIndexForLabel(labels, 'QC') : null;
              case 'trims':
              case 'trim':
                // Check if Trims is completed - if yes, don't blink
                final trimsStatus = qos['trimsStatus'] as List?;
                final isTrimsCompleted = trimsStatus != null ? isCompletedIn(trimsStatus) : false;
                // If completed, don't blink (will show pink)
                if (isTrimsCompleted) return null;
                // If accepted (alignedStatus == true), should blink orange
                return resolveIndexForLabel(labels, 'Trims');
              case 'delivery':
              case 'deliv':
                return !isCompletedIn(qos['deliveryStatus']) ? resolveIndexForLabel(labels, labels.contains('Delievery') ? 'Delievery' : 'Delivery') : null;
            }
            return null;
          }
          
          // Blink logic (alteration):
          // - alignedStatus == false / null  → ACCEPTED / pending → blink ON
          // - alignedStatus == true          → COMPLETED          → blink OFF
          // stepForRole already ensures that if step is really completed in status arrays,
          // it returns null (so no blink).
          final int? stepIdx = stepForRole(alignedTo);
          // Blink sirf jab alignedStatus false/null ho aur stepIdx non-null ho
          final bool shouldBlinkForRole = alignedStatusFalseOrNull && stepIdx != null;
          final idx = shouldBlinkForRole ? stepIdx : null;
          return idx;
        })();
        
        return Container(
          width: double.maxFinite,
          margin: EdgeInsets.only(bottom: 15.h),
          decoration: BoxDecoration(
            color: AppColor.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 8.r,
                offset: Offset(0, 2),
                color: AppColor.black.withAlpha(12),
              ),
            ],
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Color(0xff4e4e4e),
                  ),
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  child: ReusableText(
                    text: "P ID: ${orderNumber}/A${index + 1}",
                    color: AppColor.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.maxFinite,
                        child: ReusableText(
                          text: "${item.name}",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            flex: 6,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: "Front Side",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                SizedBox(
                                  height: 6.h,
                                ),
                                GridView.builder(
                                  shrinkWrap: true,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisExtent: 60.h,
                                    crossAxisSpacing: 6.w,
                                    mainAxisSpacing: 4.h,
                                  ),
                                  itemCount: item.categories?.firstOrNull?.alteration?.firstOrNull?.alterationFrontImage
                                          ?.length ??
                                      0,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String url = item.categories?.firstOrNull?.alteration?.firstOrNull
                                            ?.alterationFrontImage?[index] ??
                                        '';
                                    return ReusableImage(
                                      imageUrl: url,
                                      fullScreen: true,
                                    );
                                  },
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Flexible(
                            flex: 6,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableText(
                                  text: "Back Side",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                SizedBox(
                                  height: 6.h,
                                ),
                                GridView.builder(
                                  shrinkWrap: true,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisExtent: 60.h,
                                    crossAxisSpacing: 6.w,
                                    mainAxisSpacing: 4.h,
                                  ),
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: item.categories?.firstOrNull?.alteration?.firstOrNull?.alterationBackImage
                                          ?.length ??
                                      0,
                                  itemBuilder: (context, index) {
                                    String url = item.categories?.firstOrNull?.alteration?.firstOrNull
                                            ?.alterationBackImage?[index] ??
                                        '';
                                    return ReusableImage(
                                      imageUrl: url,
                                      fullScreen: true,
                                    );
                                  },
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Dash(
                        dashColor: Color(0xffCBCBCB),
                        dashLength: 4.w,
                        dashThickness: 1.h,
                        dashGap: 2.w,
                        length: double.infinity,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      _ProductStatus(
                        onEditTap: () {
                          final List<String> _steps = steps.map((e) => e.label).toList();
                          final List<String> _currentSelected = steps.where((e) => e.done).map((e) => e.label).toList();
                          debugPrint("[Alteration] Steps --> ${_steps} ${_currentSelected}");
                          onEditState(item.id ?? '', _steps, _currentSelected);
                        },
                        steps: steps,
                        perRow: 5, // For alteration orders, show all 5 steps in one horizontal row
                        blinkIndex: computedBlinkIndex,
                        onQrTap: () {
                          final orderIdStr = orderId;
                          FixedQRCodeGenerator.showFixedOrderQRDialog(
                            context: context,
                            orderNumber: orderNumber,
                            productId: item.id ?? '',
                            customerName: customer,
                            orderId: orderIdStr,
                            productName: item.name ?? '',
                            createdTime: DateTime.tryParse(orderDate) ?? DateTime.now(),
                            deliveryDate: DateTime.tryParse(deliveryDate) ?? DateTime.now(),
                            qrflag: 'admin',
                            pId: item.id ?? '',
                          );
                        },
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Dash(
                        dashColor: Color(0xffCBCBCB),
                        dashLength: 4.w,
                        dashThickness: 1.h,
                        dashGap: 2.w,
                        length: double.infinity,
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      _FabricDetails(
                        fabric: '',
                        material: '',
                        orderDate: orderDate,
                        deliveryDate: deliveryDate,
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      _ProductActions(
                        hideFabric: true,
                        onActionTap: (type) {
                          switch (type) {
                            case 'measurement':
                              if (mItem != null) {
                                showMeasurementBottomSheet(
                                  context,
                                  measurements:
                                      (mItem.mesurments ?? []).map((m) => Mesurment.fromJson(m.toJson())).toList(),
                                  readymadePref: mItem.measurmentSizePreference ?? '',
                                  voiceNote: mItem.measurmentVoiceRecording ?? [],
                                );
                              } else {
                                ReusableSnackbar(message: "No Measurements for this product available")
                                    .showSnackMessage();
                              }

                              break;
                            case 'special instructions':
                              if (sItem != null) {
                                showSpecialInstructionsBottomSheet(
                                  context,
                                  specialInstructions: (sItem.specialInstructions ?? [])
                                      .map((s) => SpecialInstruction.fromJson(s.toJson()))
                                      .toList(),
                                );
                              } else {
                                ReusableSnackbar(message: "No Measurements for this product available")
                                    .showSnackMessage();
                              }

                              break;
                            default:
                          }
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _OrderProductList extends HookWidget {
  final List<ProductDatumProduct> products;
  final List<MeasuremenAltreationtDatumProduct> measurements;
  final List<SpecialInstructionDatumProduct> specialInstructions;
  final QuickOrderStatus? orderStatus;
  final String orderNumber;
  final String orderDate;
  final String customer;
  final String deliveryDate;
  final Function(String productId, List<String> steps, List<String> currentStatus) onEditState;
  final String orderId;
  final ValueNotifier<Map<String, dynamic>?> liveQos;
  final ValueNotifier<Map<String, int?>> liveBlinkIndexProd;
  _OrderProductList({
    required this.products,
    required this.measurements,
    required this.specialInstructions,
    required this.orderNumber,
    required this.onEditState,
    required this.orderDate,
    required this.customer,
    required this.deliveryDate,
    required this.orderStatus,
    required this.orderId,
    required this.liveQos,
    required this.liveBlinkIndexProd,
  });
  @override
  Widget build(BuildContext context) {
    // Listen to parent's liveQos and liveBlinkIndexProd changes to trigger rebuilds
    useValueListenable(liveQos);
    useValueListenable(liveBlinkIndexProd);
    final liveStepIndexProd = useState<Map<String, int>>(<String, int>{});

    bool isStoreFabricProduct(String productId) {
      final product = products.firstWhereOrNull((p) => p.id == productId);
      final bool? explicitFlag = product?.isLovojFabric;
      if (explicitFlag != null) return explicitFlag;
      final entry = orderStatus?.notAssignedProductIds?.firstWhereOrNull((e) => e.productId == productId);
      return entry?.isLovojFabric == true;
    }

    List<String> stepLabelsFor(String productId) {
      if (isStoreFabricProduct(productId)) {
        return const [
          'Order',
          'F-Delievery',
          'F-Received',
          'Cutter',
          'Sourcing',
          'Dyeing',
          'Master',
          'Embroidery',
          'Stitching',
          'Trims',
          'QC',
          'Delivery',
        ];
      }
      return const [
        'Order',
        'Cutter',
        'Dyeing',
        'Master',
        'Embroidery',
        'Stitching',
        'Trims',
        'QC',
        'Delivery',
      ];
    }

    int? resolveIndexForLabel(List<String> labels, String target) {
      final lower = target.toLowerCase();
      for (int i = 0; i < labels.length; i++) {
        final l = labels[i].toLowerCase();
        if (l == lower) return i;
        if (lower == 'cutter' && (l == 'cutter' || l == 'cutting' || l == 'f-cutting')) return i;
        if (lower == 'delivery' && (l == 'delivery' || l == 'delievery')) return i;
      }
      return null;
    }

    // Convert API status to QOS format (like working code)
    Map<String, dynamic> statusToQos() {
      final s = orderStatus;
      if (s == null) return {};
      List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
        return (list ?? [])
            .map((e) => {
                  'productId': (e as dynamic).productId,
                  'status': (e as dynamic).status,
                })
            .toList();
      }
      return {
        'aligned': (s.aligned ?? [])
            .map((e) => {
                  'productId': e.productId,
                  'alignedTo': e.alignedTo,
                  'alignedStatus': e.alignedStatus,
                })
            .toList(),
        'cutterStatus': mapStatus(s.cutterStatus),
        'mastertailorStatus': mapStatus(s.mastertailorStatus),
        'stitchingStatus': mapStatus(s.stitchingStatus),
        'QCStatus': mapStatus(s.qcStatus),
        'deliveryStatus': mapStatus(s.deliveryStatus),
      };
    }

    String? computeBlinkTargetLabel(Map<String, dynamic> qos, String productId, List<String> labels) {
      bool hasStatus(List<dynamic>? arr, String status) => (arr ?? []).any(
            (e) => e is Map && (e['productId'] == productId || e['productID'] == productId) &&
                ((e['status']?.toString().toLowerCase() ?? '').contains(status.toLowerCase())),
          );
      bool hasAnyStatus(List<dynamic>? arr, List<String> statuses) {
        for (final s in statuses) {
          if (hasStatus(arr, s)) return true;
        }
        return false;
      }

      String? targetLabel;
      
      // Check if step is completed - don't blink if completed
      bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
            (e) => e is Map && (e['productId'] == productId || e['productID'] == productId) && e['status'] == 'Completed',
          );
      
      // Check aligned first - prioritize aligned-based blinking
      final aligned = ((qos['aligned'] as List?) ?? [])
          .whereType<Map>()
          .firstWhereOrNull((e) => (e['productId'] == productId || e['productID'] == productId));
      // Blink when aligned entry exists (alignedStatus can be true or false/null) AND step is NOT completed
      if (aligned != null) {
        final alignedStatus = aligned['alignedStatus'];
        final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
        final alignedStatusTrue = alignedStatus == true;
        final alignedStatusFalseOrNull = alignedStatus == false || alignedStatus == null;
        try { debugPrint('[BLINK][compute][product-alt] pid=$productId alignedTo=$alignedTo alignedStatus=$alignedStatus'); } catch (_) {}
        // Blink if aligned entry exists (true or false/null) AND alignedTo is present AND step is NOT completed
        final bool shouldBlinkForRole = alignedStatusFalseOrNull || alignedStatusTrue;
        if (shouldBlinkForRole && alignedTo.isNotEmpty) {
          int? stepForRole(String? role) {
            switch (role) {
              case 'cutter':
              case 'cutt':
                return !isCompletedIn(qos['cutterStatus']) ? 1 : null;
              case 'mastertailor':
              case 'master':
                return !isCompletedIn(qos['mastertailorStatus']) ? (labels.contains('Dyeing') ? 2 : 2) : null;
              case 'helper':
              case 'help':
                return !isCompletedIn(qos['mastertailorStatus']) ? (labels.contains('Dyeing') ? 2 : 2) : null;
              case 'stitching':
              case 'stitch':
                return !isCompletedIn(qos['stitchingStatus']) ? 3 : null;
              case 'qc':
                return !isCompletedIn(qos['QCStatus']) ? 4 : null;
              case 'trims':
              case 'trim':
                return 4; // Trims step index
              case 'delivery':
              case 'deliv':
                return !isCompletedIn(qos['deliveryStatus']) ? (labels.contains('Delievery') ? 5 : 5) : null;
            }
            return null;
          }
          final idx = stepForRole(alignedTo);
          if (idx != null) {
            // Map index to label
            if (idx == 1) targetLabel = 'Cutter';
            else if (idx == 2) targetLabel = labels.contains('Dyeing') ? 'Dyeing' : 'Master';
            else if (idx == 3) targetLabel = 'Stitching';
            else if (idx == 4) targetLabel = alignedTo.contains('trim') ? 'Trims' : 'QC';
            else if (idx == 5) targetLabel = labels.contains('Delievery') ? 'Delievery' : 'Delivery';
            try { debugPrint('[BLINK][compute][product-alt] pid=$productId will blink for label=$targetLabel idx=$idx'); } catch (_) {}
          }
        }
      }
      
      // Fallback to status-based blinking if no aligned-based blink was set
      if (targetLabel == null) {
        if (hasAnyStatus(qos['cutterStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel = 'Cutter';
        }
        if (hasAnyStatus(qos['mastertailorStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= labels.contains('Dyeing') ? 'Dyeing' : 'Master';
        }
        if (hasAnyStatus(qos['stitchingStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= 'Stitching';
        }
        if (hasAnyStatus(qos['QCStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= 'QC';
        }
        if (hasAnyStatus(qos['deliveryStatus'], const ['accepted', 'inprogress', 'in-progress', 'in progress', 'started'])) {
          targetLabel ??= labels.contains('Delievery') ? 'Delievery' : 'Delivery';
        }
      }
      return targetLabel;
    }

    void updateBlinkIndexFromQos(Map<String, dynamic> qos) {
      try { debugPrint('[BlinkMap][product-alt] updateBlinkIndexFromQos called with qos: $qos'); } catch (_) {}
      final map = Map<String, int?>.from(liveBlinkIndexProd.value);
      try { debugPrint('[BlinkMap][product-alt] Current liveBlinkIndexProd.value: ${liveBlinkIndexProd.value}'); } catch (_) {}
      bool changed = false;
      for (final p in products) {
        final pid = p.id;
        if (pid == null) continue;
        final labels = stepLabelsFor(pid);
        try { debugPrint('[BlinkMap][product-alt] Processing pid=$pid, labels=$labels'); } catch (_) {}
        final target = computeBlinkTargetLabel(qos, pid, labels);
        final newIdx = target == null ? null : resolveIndexForLabel(labels, target);
        final oldIdx = map[pid];
        if (newIdx != oldIdx) {
          changed = true;
          map[pid] = newIdx;
          try { debugPrint('[BlinkMap][product-alt] CHANGED: pid=$pid label=$target idx=$newIdx oldIdx=$oldIdx'); } catch (_) {}
        } else {
          try { debugPrint('[BlinkMap][product-alt] NO CHANGE: pid=$pid label=$target idx=$newIdx oldIdx=$oldIdx'); } catch (_) {}
        }
        try { debugPrint('[BlinkMap][product-alt] pid='+pid.toString()+' label='+(target ?? 'null')+' idx='+(newIdx?.toString() ?? 'null')+' oldIdx='+(oldIdx?.toString() ?? 'null')); } catch (_) {}
      }
      if (changed) {
        // Defer ValueNotifier update to avoid setState during build
        Future.microtask(() {
          liveBlinkIndexProd.value = map;
          try { debugPrint('[BlinkMap][product-alt] Updated blink map: $map'); } catch (_) {}
        });
      } else {
        try { debugPrint('[BlinkMap][product-alt] No changes, blink map unchanged: $map'); } catch (_) {}
      }
    }
    
    // Initialize blink index from parent's liveQos when it changes (API or Socket)
    // Use useValueListenable to reactively listen to liveQos changes
    final currentQos = useValueListenable(liveQos);
    useEffect(() {
      final qos = currentQos;
      if (qos != null && qos.isNotEmpty) {
        try { debugPrint('[BLINK][product-alt] liveQos changed, calling updateBlinkIndexFromQos'); } catch (_) {}
        // Defer the update to avoid setState during build
        Future.microtask(() {
          updateBlinkIndexFromQos(qos);
          try { debugPrint('[BLINK][product-alt] Initialized from parent liveQos'); } catch (_) {}
        });
      }
      return null;
    }, [currentQos]);

    final socketLogOnly = useState<bool>(false); // Enable real-time UI updates from socket
    final socket = useMemoized(() => LovojSocket(baseUrl: ApiUrls.serverUrl), []);
    final socketStream = useStream(useMemoized(() => socket.listen('designer_order_update'), [socket]));
    useEffect(() {
      try { debugPrint('[SOCKET] Attempting connect: channel=designer_order_update, orderId='+orderId.toString()+', section=product'); } catch (_) {}
      final login = context.read<GlobalDataCubit>().loginModel;
      final storeId = login?.user?.storeId ?? login?.worker?.storeId;
      final joinRole = 'admin';
      // Prime qos from API status so blink works even before first socket payload (like working code)
      try {
        if (liveQos.value == null && orderStatus != null) {
          liveQos.value = statusToQos();
          try { debugPrint('[SOCKET][product-alt] Initialized liveQos from API status'); } catch (_) {}
        }
      } catch (_) {}
      // Register onAny handler FIRST to ensure it catches all events
      try { debugPrint('[SOCKET][product-alt] Registering onAny handler BEFORE onConnect...'); } catch (_) {}
      socket.onAny((event, data) {
        try { debugPrint('[SOCKET][ANY][product-alt] Event: $event, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
        try {
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          try { debugPrint('[SOCKET][product-alt] payload received, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
          try { debugPrint('[SOCKET][product-alt] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}'); } catch (_) {}
          try { debugPrint('[SOCKET][product-alt] Checking socketLogOnly.value: ${socketLogOnly.value}, will process: ${!socketLogOnly.value}'); } catch (_) {}
          if (!socketLogOnly.value) {
            try { debugPrint('[SOCKET][product-alt] Processing socket payload...'); } catch (_) {}
            final qos = payload['quickOrderStatus'];
            try { debugPrint('[SOCKET][product-alt] qos type: ${qos.runtimeType}, is Map: ${qos is Map<String, dynamic>}'); } catch (_) {}
            if (qos is Map<String, dynamic>) {
              try { debugPrint('[SOCKET][product-alt] Processing quickOrderStatus'); } catch (_) {}
              // Normalize QOS format to ensure aligned array is in correct format
              List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                return (list ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'status': e['status'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'status': (e as dynamic).status,
                      };
                    })
                    .toList();
              }
              final normalizedQos = <String, dynamic>{
                'aligned': (qos['aligned'] ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'alignedTo': e['alignedTo'],
                          'alignedStatus': e['alignedStatus'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'alignedTo': (e as dynamic).alignedTo,
                        'alignedStatus': (e as dynamic).alignedStatus,
                      };
                    })
                    .toList(),
                'cutterStatus': mapStatus(qos['cutterStatus']),
                'mastertailorStatus': mapStatus(qos['mastertailorStatus']),
                'stitchingStatus': mapStatus(qos['stitchingStatus']),
                'QCStatus': mapStatus(qos['QCStatus']),
                'deliveryStatus': mapStatus(qos['deliveryStatus']),
              };
              // Update liveQos first
              liveQos.value = normalizedQos;
              // compute per-product step like product card
              try {
                final Map<String, int> updated = Map<String, int>.from(liveStepIndexProd.value);
                int stepFor(String pid) {
                  int s = -1;
                  bool present(List<dynamic>? arr) => (arr ?? []).any((e) => e is Map && ((e['productId'] ?? e['productID']) == pid));
                  if (present(normalizedQos['cutterStatus'])) s = 1;
                  if (present(normalizedQos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                  if (present(normalizedQos['stitchingStatus'])) s = s < 3 ? 3 : s;
                  if (present(normalizedQos['QCStatus'])) s = s < 4 ? 4 : s;
                  if (present(normalizedQos['deliveryStatus'])) s = s < 5 ? 5 : s;
                  return s;
                }
                for (final p in products) {
                  final pid = p.id;
                  if (pid != null) {
                    final cs = stepFor(pid);
                    if (cs >= 0) updated[pid] = cs;
                  }
                }
                liveStepIndexProd.value = updated;
              } catch (_) {}
              // IMPORTANT: Call updateBlinkIndexFromQos directly after updating liveQos
              // This ensures blink index is updated immediately without waiting for useEffect
              try { debugPrint('[SOCKET][BLINK][onAny][product-alt] Calling updateBlinkIndexFromQos with normalizedQos: $normalizedQos'); } catch (_) {}
              updateBlinkIndexFromQos(normalizedQos);
              try { debugPrint('[SOCKET][BLINK][onAny][product-alt] After updateBlinkIndexFromQos, liveBlinkIndexProd.value: ${liveBlinkIndexProd.value}'); } catch (_) {}
              
              // Silently call API in background to get latest data (user won't notice)
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
            } else if (payload.containsKey('_id') || payload.containsKey('productData')) {
              // Socket sent full order doc (no quickOrderStatus). Refresh details once and map to qos.
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
            }
          }
        } catch (_) {}
      });
      // Listen to local bus for instant step updates
      final busSub = OrderStepBus.instance.stream.listen((evt) {
        try {
          final matchOrder = (evt.orderId != null && evt.orderId == orderId) || (evt.orderNumber == orderNumber);
          final matchProduct = products.any((p) => p.id == evt.productId);
          if ((matchOrder || matchProduct) && (evt.productId).isNotEmpty) {
            try { debugPrint('[BUS][recv] orderId='+(evt.orderId ?? '')+' order='+evt.orderNumber+' productId='+evt.productId+' step='+evt.step.toString()); } catch (_) {}
            final m = Map<String, int>.from(liveStepIndexProd.value);
            m[evt.productId] = evt.step;
            liveStepIndexProd.value = m;
          }
        } catch (_) {}
      });
      socket.onConnect(() async {
        try { debugPrint('[SOCKET][product-alt] onConnect OK, storeId: $storeId'); } catch (_) {}
        if (storeId != null) {
          socket.emit('join-store', {'storeId': storeId, 'role': joinRole});
          try { debugPrint('[SOCKET][product-alt] emit join-store: storeId='+storeId.toString()+' role='+joinRole.toString()); } catch (_) {}
          try {
            socket.emit('join-store', {'storeId': storeId, 'role': 'designer'});
            debugPrint('[SOCKET][product-alt] emit join-store: storeId='+storeId.toString()+' role=designer');
          } catch (_) {}
          // delayed re-join to avoid race with server room binding
          Future.delayed(const Duration(milliseconds: 500), () {
            try {
              socket.emit('join-store', {'storeId': storeId, 'role': joinRole});
              socket.emit('join-store', {'storeId': storeId, 'role': 'designer'});
              debugPrint('[SOCKET][product-alt] re-join-store after delay');
            } catch (_) {}
          });
        }
        try {
          final health = await socket.checkDesignerOrderUpdate(storeId: storeId, role: joinRole, timeout: const Duration(seconds: 5));
          try { debugPrint('[SOCKET][product-alt] health check: ${health.toString()}'); } catch (_) {}
        } catch (_) {}
      });
      // Register onAny handler BEFORE connecting to ensure it catches all events
      try { debugPrint('[SOCKET][product-alt] Registering onAny handler...'); } catch (_) {}
      socket.onAny((event, data) {
        try { debugPrint('[SOCKET][ANY][product-alt] Event: $event, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
        try {
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          try { debugPrint('[SOCKET][product-alt] payload received, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
          try { debugPrint('[SOCKET][product-alt] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}'); } catch (_) {}
          try { debugPrint('[SOCKET][product-alt] Checking socketLogOnly.value: ${socketLogOnly.value}, will process: ${!socketLogOnly.value}'); } catch (_) {}
          if (!socketLogOnly.value) {
            try { debugPrint('[SOCKET][product-alt] Processing socket payload...'); } catch (_) {}
            final qos = payload['quickOrderStatus'];
            try { debugPrint('[SOCKET][product-alt] qos type: ${qos.runtimeType}, is Map: ${qos is Map<String, dynamic>}'); } catch (_) {}
            if (qos is Map<String, dynamic>) {
              try { debugPrint('[SOCKET][product-alt] Processing quickOrderStatus'); } catch (_) {}
              // Normalize QOS format to ensure aligned array is in correct format
              List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                return (list ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'status': e['status'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'status': (e as dynamic).status,
                      };
                    })
                    .toList();
              }
              final normalizedQos = <String, dynamic>{
                'aligned': (qos['aligned'] ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'alignedTo': e['alignedTo'],
                          'alignedStatus': e['alignedStatus'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'alignedTo': (e as dynamic).alignedTo,
                        'alignedStatus': (e as dynamic).alignedStatus,
                      };
                    })
                    .toList(),
                'cutterStatus': mapStatus(qos['cutterStatus']),
                'mastertailorStatus': mapStatus(qos['mastertailorStatus']),
                'stitchingStatus': mapStatus(qos['stitchingStatus']),
                'QCStatus': mapStatus(qos['QCStatus']),
                'deliveryStatus': mapStatus(qos['deliveryStatus']),
              };
              // Update liveQos first
              liveQos.value = normalizedQos;
              // compute per-product step like product card
              try {
                final Map<String, int> updated = Map<String, int>.from(liveStepIndexProd.value);
                int stepFor(String pid) {
                  int s = -1;
                  bool present(List<dynamic>? arr) => (arr ?? []).any((e) => e is Map && ((e['productId'] ?? e['productID']) == pid));
                  if (present(normalizedQos['cutterStatus'])) s = 1;
                  if (present(normalizedQos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                  if (present(normalizedQos['stitchingStatus'])) s = s < 3 ? 3 : s;
                  if (present(normalizedQos['QCStatus'])) s = s < 4 ? 4 : s;
                  if (present(normalizedQos['deliveryStatus'])) s = s < 5 ? 5 : s;
                  return s;
                }
                for (final p in products) {
                  final pid = p.id;
                  if (pid != null) {
                    final cs = stepFor(pid);
                    if (cs >= 0) updated[pid] = cs;
                  }
                }
                liveStepIndexProd.value = updated;
              } catch (_) {}
              // IMPORTANT: Call updateBlinkIndexFromQos directly after updating liveQos
              // This ensures blink index is updated immediately without waiting for useEffect
              try { debugPrint('[SOCKET][BLINK][onAny][product-alt] Calling updateBlinkIndexFromQos with normalizedQos: $normalizedQos'); } catch (_) {}
              updateBlinkIndexFromQos(normalizedQos);
              try { debugPrint('[SOCKET][BLINK][onAny][product-alt] After updateBlinkIndexFromQos, liveBlinkIndexProd.value: ${liveBlinkIndexProd.value}'); } catch (_) {}
              
              // Silently call API in background to get latest data (user won't notice)
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
            } else if (payload.containsKey('_id') || payload.containsKey('productData')) {
              // Socket sent full order doc (no quickOrderStatus). Refresh details once and map to qos.
              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
            }
          }
        } catch (_) {}
      });
      try { debugPrint('[SOCKET][product-alt] Socket setup complete, isConnected: ${socket.isConnected()}'); } catch (_) {}
      if (!socket.isConnected()) {
        try { debugPrint('[SOCKET][product-alt] Socket not connected, calling connect()...'); } catch (_) {}
        socket.connect();
      } else {
        try { debugPrint('[SOCKET][product-alt] Socket already connected'); } catch (_) {}
      }
      return () {
        try { debugPrint('[SOCKET][product-alt] Cleaning up socket...'); } catch (_) {}
        try { busSub.cancel(); } catch (_) {}
        socket.dispose();
      };
    }, [socket]);
    useEffect(() {
      final data = socketStream.data;
      try { debugPrint('[SOCKET][product-alt][stream] useEffect triggered, data: ${data != null ? 'not null' : 'null'}, socketLogOnly: ${socketLogOnly.value}'); } catch (_) {}
      if (data == null) return null;
      try {
        if (data is Map) {
          try { debugPrint('[SOCKET][product-alt][stream] designer_order_update received'); } catch (_) {}
          final Map<String, dynamic> payload = data is Map<String, dynamic> ? data : json.decode(json.encode(data));
          try { debugPrint('[SOCKET][product-alt][stream] payload (pretty):\n${const JsonEncoder.withIndent('  ').convert(payload)}'); } catch (_) {}
          if (!socketLogOnly.value) {
            try { debugPrint('[SOCKET][product-alt][stream] Processing payload...'); } catch (_) {}
            if (payload['quickOrderStatus'] is Map<String, dynamic>) {
              final rawQos = (payload['quickOrderStatus'] as Map<String, dynamic>);
              try { debugPrint('[SOCKET][product-alt][stream] quickOrderStatus keys: ${rawQos.keys}'); } catch (_) {}
              // Normalize QOS format to ensure aligned array is in correct format
              List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                return (list ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'status': e['status'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'status': (e as dynamic).status,
                      };
                    })
                    .toList();
              }
              final normalizedQos = <String, dynamic>{
                'aligned': (rawQos['aligned'] ?? [])
                    .map((e) {
                      if (e is Map) {
                        return {
                          'productId': e['productId'] ?? e['productID'],
                          'alignedTo': e['alignedTo'],
                          'alignedStatus': e['alignedStatus'],
                        };
                      }
                      return {
                        'productId': (e as dynamic).productId,
                        'alignedTo': (e as dynamic).alignedTo,
                        'alignedStatus': (e as dynamic).alignedStatus,
                      };
                    })
                    .toList(),
                'cutterStatus': mapStatus(rawQos['cutterStatus']),
                'mastertailorStatus': mapStatus(rawQos['mastertailorStatus']),
                'stitchingStatus': mapStatus(rawQos['stitchingStatus']),
                'QCStatus': mapStatus(rawQos['QCStatus']),
                'deliveryStatus': mapStatus(rawQos['deliveryStatus']),
              };
              try { debugPrint('[SOCKET][product-alt][stream] Normalized QOS aligned: ${normalizedQos['aligned']}'); } catch (_) {}
              try { debugPrint('[SOCKET][product-alt][stream] Updating liveQos.value with aligned: ${normalizedQos['aligned']}'); } catch (_) {}
              liveQos.value = normalizedQos;
              try { debugPrint('[SOCKET][product-alt][stream] liveQos.value updated, should trigger rebuild'); } catch (_) {}
              // IMPORTANT: Call updateBlinkIndexFromQos directly after updating liveQos
              try { debugPrint('[SOCKET][product-alt][stream] Calling updateBlinkIndexFromQos with normalizedQos: $normalizedQos'); } catch (_) {}
              updateBlinkIndexFromQos(normalizedQos);

              Future.microtask(() async {
                try {
                  final repo = sl<MyOrderRepo>();
                  final res = await repo.getOrderDetails(orderId, 'b2b');
                  res.whenOrNull(success: (details) {
                    try {
                      final b = details.b2BOrder?.firstOrNull;
                      final s = b?.quickOrderStatus;
                      if (s != null) {
                        List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                          return (list ?? [])
                              .map((e) => {
                                    'productId': (e as dynamic).productId,
                                    'status': (e as dynamic).status,
                                  })
                              .toList();
                        }
                        final mappedQos = <String, dynamic>{
                          'aligned': (s.aligned ?? [])
                              .map((e) => {
                                    'productId': e.productId,
                                    'alignedTo': e.alignedTo,
                                    'alignedStatus': e.alignedStatus,
                                  })
                              .toList(),
                          'cutterStatus': mapStatus(s.cutterStatus),
                          'mastertailorStatus': mapStatus(s.mastertailorStatus),
                          'stitchingStatus': mapStatus(s.stitchingStatus),
                          'QCStatus': mapStatus(s.qcStatus),
                          'deliveryStatus': mapStatus(s.deliveryStatus),
                        };
                        liveQos.value = mappedQos;
                        updateBlinkIndexFromQos(mappedQos);
                      }
                    } catch (_) {}
                  });
                } catch (_) {}
              });
              
              // compute per-product step like product card
              try {
                final Map<String, int> updated = Map<String, int>.from(liveStepIndexProd.value);
                int stepFor(String pid) {
                  int s = -1;
                  bool present(List<dynamic>? arr) => (arr ?? []).any((e) => e is Map && ((e['productId'] ?? e['productID']) == pid));
                  if (present(normalizedQos['cutterStatus'])) s = 1;
                  if (present(normalizedQos['mastertailorStatus'])) s = s < 2 ? 2 : s;
                  if (present(normalizedQos['stitchingStatus'])) s = s < 3 ? 3 : s;
                  if (present(normalizedQos['QCStatus'])) s = s < 4 ? 4 : s;
                  if (present(normalizedQos['deliveryStatus'])) s = s < 5 ? 5 : s;
                  return s;
                }
                for (final p in products) {
                  final pid = p.id;
                  if (pid != null) {
                    final cs = stepFor(pid);
                    if (cs >= 0) updated[pid] = cs;
                  }
                }
                liveStepIndexProd.value = updated;
              } catch (_) {}
            } else {
              try { debugPrint('[SOCKET][product-alt][stream] quickOrderStatus missing or invalid'); } catch (_) {}
            }
          }
        }
      } catch (_) {}
      return null;
    }, [socketStream.data]);
    // (unused) intentionally omitted in alteration list; rely on factory flow mapping above
    var getWorkerNameForStep = useCallback((String productId, String step) {
      final defaultStoreName = context.read<GlobalDataCubit>().loginModel?.user?.name ?? '...';
      final qos = liveQos.value;
      String? fromAligned(String label) {
        final a = ((qos?['aligned'] as List?) ?? [])
            .whereType<Map>()
            .firstWhereOrNull((e) => (e['productId'] == productId));
        if (a == null) return null;
        final at = (a['alignedTo']?.toString() ?? '').toLowerCase();
        final name = (a['workerName']?.toString() ?? '').trim();
        if ((label == 'Cutter' || label == 'Cutting') && at.contains('cutt')) return name.isNotEmpty ? name : null;
        if (label == 'Dyeing' && at.contains('help')) return name.isNotEmpty ? name : null;
        if (label == 'Master' && at.contains('master')) return name.isNotEmpty ? name : null;
        if (label == 'Embroidery' && at.contains('embro')) return name.isNotEmpty ? name : null;
        if (label == 'Stitching' && at.contains('stitch')) return name.isNotEmpty ? name : null;
        if (label == 'QC' && at.contains('qc')) return name.isNotEmpty ? name : null;
        if ((label == 'Delivery' || label == 'Delievery') && at.contains('deliv')) return name.isNotEmpty ? name : null;
        return null;
      }
      String? fromStatus(String label) {
        List<dynamic>? arr;
        switch (label) {
          case 'Cutting':
          case 'Cutter':
          case 'F-Cutting':
            arr = qos?['cutterStatus'];
            break;
          case 'Master':
          case 'Dyeing':
            arr = qos?['mastertailorStatus'];
            break;
          case 'Embroidery':
          case 'Stitching':
            arr = qos?['stitchingStatus'];
            break;
          case 'QC':
            arr = qos?['QCStatus'];
            break;
          case 'Delivery':
          case 'Delievery':
            arr = qos?['deliveryStatus'];
            break;
        }
        final m = (arr ?? [])
            .whereType<Map>()
            .firstWhereOrNull((e) => (e['productId'] == productId || e['productID'] == productId));
        final name = (m?['workerName']?.toString() ?? '').trim();
        return name.isNotEmpty ? name : null;
      }
      String? liveNameFor(String label) => fromAligned(label) ?? fromStatus(label);

      // fallback: static orderStatus
      bool deliveredDone() => (orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId) != null);
      final String? staticName = (() {
        switch (step) {
          case 'Order':
            return customer;
          case 'Cutting':
          case 'Cutter':
          case 'F-Cutting': {
            // First check liveQos for worker name (even if completed)
            final qos = liveQos.value;
            if (qos != null) {
              final aligned = ((qos['aligned'] as List?) ?? [])
                  .cast<dynamic>()
                  .whereType<Map>()
                  .firstWhereOrNull((e) => e['productId'] == productId);
              if (aligned != null) {
                final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
                final workerName = (aligned['workerName']?.toString() ?? '').trim();
                if (alignedTo.contains('cutt') && workerName.isNotEmpty) {
                  return workerName;
                }
              }
            }
            // Fallback to orderStatus
            final aligned = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo = (aligned?.alignedTo ?? '').toLowerCase();
            // Return worker name even if step is completed - don't check alignedStatus
            if (alignedTo.contains('cutt')) return aligned?.workerName ?? '...';
            final worker = orderStatus?.cutterStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'F-Delievery':
          case 'F-Received':
          case 'Sourcing':
          case 'Dyeing':
          case 'Master': {
            // First check liveQos for worker name (even if completed)
            final qos = liveQos.value;
            if (qos != null) {
              final aligned = ((qos['aligned'] as List?) ?? [])
                  .cast<dynamic>()
                  .whereType<Map>()
                  .firstWhereOrNull((e) => e['productId'] == productId);
              if (aligned != null) {
                final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
                final workerName = (aligned['workerName']?.toString() ?? '').trim();
                if (step == 'Dyeing' && alignedTo.contains('help') && workerName.isNotEmpty) {
                  return workerName;
                }
                if (step == 'Master' && alignedTo.contains('master') && workerName.isNotEmpty) {
                  return workerName;
                }
              }
            }
            // Fallback to orderStatus
            final aligned = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo = (aligned?.alignedTo ?? '').toLowerCase();
            // Return worker name even if step is completed - don't check alignedStatus
            if (step == 'Dyeing' && alignedTo.contains('help')) return aligned?.workerName ?? '...';
            if (step == 'Master' && alignedTo.contains('master')) return aligned?.workerName ?? '...';
            final worker = orderStatus?.mastertailorStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Embroidery':
          case 'Finishing':
          case 'Stitching': {
            final aligned2 = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            final alignedTo2 = (aligned2?.alignedTo ?? '').toLowerCase();
            if ((aligned2?.alignedStatus ?? false)) {
              if (step == 'Embroidery' && alignedTo2.contains('embro')) return aligned2?.workerName ?? '...';
              if (step == 'Stitching' && alignedTo2.contains('stitch')) return aligned2?.workerName ?? '...';
            }
            final worker = orderStatus?.stitchingStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Trims':
          case 'QC': {
            final alignedQ = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            if ((alignedQ?.alignedStatus ?? false) && ((alignedQ?.alignedTo ?? '').toLowerCase().contains('qc'))) {
              return alignedQ?.workerName ?? '...';
            }
            final worker = orderStatus?.qcStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? (deliveredDone() ? defaultStoreName : '...');
          }
          case 'Delievery':
          case 'Delivery': {
            final alignedD = orderStatus?.aligned?.firstWhereOrNull((e) => e.productId == productId);
            if ((alignedD?.alignedStatus ?? false) && ((alignedD?.alignedTo ?? '').toLowerCase().contains('deliv'))) {
              return alignedD?.workerName ?? '...';
            }
            final worker = orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId);
            return worker?.workerName ?? '...';
          }
          default:
            return '...';
        }
      })();

      return liveNameFor(step) ?? staticName ?? '...';
    }, [orderStatus, liveQos.value, customer]);

    bool isDoneFor(String productId, String stepStatus, List<String> sequence) {
      if (stepStatus == 'Order') return (orderStatus?.markedStatus == 'Completed');
      // Prefer product-card style live step index when available
      // Same persisted indices as alteration list (stored in SharedPreferences via StepperStatusCache)
      int? mapLabel(String label) {
        switch (label) {
          case 'Cutter':
          case 'Cutting':
            return 1;
          case 'Dyeing':
          case 'Master':
            return 2;
          case 'Embroidery':
          case 'Stitching':
            return 3;
          case 'Trims':
          case 'QC':
            return 4;
          case 'Delivery':
          case 'Delievery':
            return 5;
          default:
            return null;
        }
      }
      final liveIdx = liveStepIndexProd.value[productId];
      final stepIdx = mapLabel(stepStatus);
      if (liveIdx != null && stepIdx != null) {
        return stepIdx <= liveIdx;
      }
      // If we have live socket payload, check the specific step that is being asked about
      final qos = liveQos.value;
      bool completedFor(List<dynamic>? arr) => (arr ?? []).any(
            (e) => e is Map && e['productId'] == productId && e['status'] == 'Completed',
          );
      if (qos != null) {
        // Check the specific step that is being asked about, not all steps
        bool isCompleted = false;
        switch (stepStatus) {
          case 'Cutter':
          case 'Cutting':
            // Also treat alignment with alignedTo cutter and alignedStatus true as completed
            final alignedC = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final cutterCompleted = ((alignedC['alignedTo']?.toString() ?? '').toLowerCase().contains('cutt')) &&
                (alignedC['alignedStatus'] == true);
            isCompleted = cutterCompleted || completedFor(qos['cutterStatus']);
            break;
          case 'Sourcing':
          case 'Dyeing':
          case 'Master':
            // Treat helper/master alignment + mastertailorStatus as persistent completion,
            // mirroring alteration list logic (and combined with cached/live index above).
            final aligned = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final alignedTo = (aligned['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatus = aligned['alignedStatus'] == true;

            // Dyeing is completed if:
            // 1. Helper alignedStatus==true (Dyeing completed by helper)
            // 2. Master accepted/completed (alignedTo contains 'master')
            // 3. mastertailorStatus has any entry for this product
            final helperCompleted = (stepStatus == 'Dyeing') &&
                (alignedTo.contains('help') && alignedStatus);
            final masterAcceptedOrCompletedForDyeing = (stepStatus == 'Dyeing') &&
                alignedTo.contains('master');
            final helperCompletedInStatus = (stepStatus == 'Dyeing') &&
                completedFor(qos['mastertailorStatus']);

            // Master is completed if mastertailor alignedStatus==true OR if mastertailorStatus has Completed for Master
            final masterCompleted = (stepStatus == 'Master') &&
                (alignedTo.contains('master') && alignedStatus);
            final masterCompletedInStatus = (stepStatus == 'Master') &&
                completedFor(qos['mastertailorStatus']);

            isCompleted = (stepStatus == 'Dyeing')
                ? (helperCompleted || masterAcceptedOrCompletedForDyeing || helperCompletedInStatus)
                : (masterCompleted || masterCompletedInStatus);
            break;
          case 'Embroidery':
          case 'Stitching':
            // Treat embroidery/stitching similar to Dyeing/Master:
            // - Stitching accept/completion implies Embroidery was already done.
            final aligned2 = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final alignedTo2 = (aligned2['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatus2 = aligned2['alignedStatus'] == true;

            final embCompletedByAlign = (stepStatus == 'Embroidery') &&
                (alignedTo2.contains('embro') && alignedStatus2);
            final embImpliedByStitch = (stepStatus == 'Embroidery') &&
                alignedTo2.contains('stitch');

            final stitchingCompletedByAlign = (stepStatus == 'Stitching') &&
                (alignedTo2.contains('stitch') && alignedStatus2);

            final stitchingCompletedInStatus = completedFor(qos['stitchingStatus']);

            isCompleted = (stepStatus == 'Embroidery')
                ? (embCompletedByAlign || embImpliedByStitch || stitchingCompletedInStatus)
                : (stitchingCompletedByAlign || stitchingCompletedInStatus);
            break;
          case 'Trims': {
            final alignedT = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => (e['productId'] == productId) ||
                      ((e['alignedTo']?.toString() ?? '').toLowerCase().contains('trim')),
                  orElse: () => {},
                );
            final alignedToT = (alignedT['alignedTo']?.toString() ?? '').toLowerCase();
            final alignedStatusT = alignedT['alignedStatus'] == true;
            final trimsCompletedByAlign = (stepStatus == 'Trims') &&
                (alignedToT.contains('trim') && alignedStatusT);
            // Agar QC ya Delivery tak pahunch chuke hain (status arrays me entry) YA alignment QC/Delivery par aa chuka hai,
            // to Trims ko bhi done maanenge.
            final qcOrDeliveryCompleted =
                completedFor(qos['QCStatus']) ||
                    completedFor(qos['deliveryStatus']) ||
                    alignedToT.contains('qc') ||
                    alignedToT.contains('deliv');
            // TrimsStatus array se bhi completion check kar lo (agar backend future me bheje)
            final trimsCompletedInStatus = completedFor(qos['trimsStatus']);
            isCompleted = trimsCompletedByAlign || trimsCompletedInStatus || qcOrDeliveryCompleted;
            break;
          }
          case 'QC':
            // Alignment to QC with completed
            final alignedQ = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final qcCompleted = ((alignedQ['alignedTo']?.toString() ?? '').toLowerCase().contains('qc')) &&
                (alignedQ['alignedStatus'] == true);
            isCompleted = qcCompleted || completedFor(qos['QCStatus']);
            break;
          case 'Delivery':
          case 'Delievery':
            final alignedD = ((qos['aligned'] as List?) ?? [])
                .cast<dynamic>()
                .whereType<Map>()
                .firstWhere(
                  (e) => e['productId'] == productId,
                  orElse: () => {},
                );
            final delCompleted = ((alignedD['alignedTo']?.toString() ?? '').toLowerCase().contains('deliv')) &&
                (alignedD['alignedStatus'] == true);
            isCompleted = delCompleted || completedFor(qos['deliveryStatus']);
            break;
          default:
            isCompleted = false;
        }
        return isCompleted;
      }
      // Fallback to static mapping when no live data.
      // Mark steps completed ONLY when status == 'Completed', not merely present.
      String? completedLabel;
      bool hasCompleted(List<dynamic>? arr) => (arr ?? const <dynamic>[]).any((s) {
            try {
              final pid = (s as dynamic).productId ?? (s as dynamic)['productId'] ?? (s as dynamic)['productID'];
              final st = ((s as dynamic).status ?? (s as dynamic)['status'])?.toString().toLowerCase();
              return pid == productId && st == 'completed';
            } catch (_) {
              return false;
            }
          });
      if (hasCompleted(orderStatus?.deliveryStatus)) {
        completedLabel = sequence.isNotEmpty ? sequence.last : 'Delivery';
      } else if (hasCompleted(orderStatus?.qcStatus)) {
        completedLabel = 'QC';
      } else if (hasCompleted(orderStatus?.stitchingStatus)) {
        completedLabel = 'Stitching';
      } else if (hasCompleted(orderStatus?.mastertailorStatus)) {
        completedLabel = 'Master';
      } else if (hasCompleted(orderStatus?.cutterStatus)) {
        completedLabel = 'Cutter';
      } else {
        completedLabel = null;
      }
      try { debugPrint('[MyOrder][fallback-complete] productId='+productId+' label='+(completedLabel ?? 'null')); } catch (_) {}
      // If aligned says completed for a role, treat that step as completed too
      final aligned = orderStatus?.aligned?.firstWhereOrNull((a) => a.productId == productId);
      final aTo = (aligned?.alignedTo ?? '').toLowerCase();
      if (aligned?.alignedStatus == true) {
        if (aTo.contains('help')) completedLabel = 'Dyeing';
        if (aTo.contains('master')) completedLabel = 'Master';
        if (aTo.contains('embro')) completedLabel = 'Embroidery';
        if (aTo.contains('stitch')) completedLabel = 'Stitching';
        if (aTo.contains('trim')) completedLabel = 'Trims';
        if (aTo.contains('qc')) completedLabel = 'QC';
        if (aTo.contains('cutt')) completedLabel = 'Cutter';
        if (aTo.contains('deliv')) completedLabel = sequence.isNotEmpty ? sequence.last : 'Delivery';
      }
      // Don't mark all previous steps as completed - check each step individually
      // Only return true if THIS specific step matches the completedLabel
      if (completedLabel == null) return false;
      return stepStatus == completedLabel;
    }

    // Helper function to get step availability time and check if overdue
    String? getStepElapsedTime(String productId, String stepLabel, List<String> stepSequence, {bool useIsDoneFor = false, List<String>? customSequence}) {
      // Don't show time if step is done
      final isStepDone = useIsDoneFor && customSequence != null 
          ? isDoneFor(productId, stepLabel, customSequence)
          : false; // Alteration list doesn't have isDone, only isDoneFor
      if (isStepDone) return null;
      
      // Get order creation time from orderDate parameter
      final orderCreatedAt = orderDate;
      if (orderCreatedAt == null || orderCreatedAt.isEmpty) return null;
      
      DateTime? stepAvailableTime;
      final stepIndex = stepSequence.indexOf(stepLabel);
      if (stepIndex == -1) return null;
      
      // Check if previous step is done (step is available)
      bool isStepAvailable = false;
      if (stepIndex == 0) {
        // Order step is always available from order creation
        isStepAvailable = true;
        stepAvailableTime = DateTime.tryParse(orderCreatedAt);
      } else {
        // Check if previous step is completed
        final prevStep = stepSequence[stepIndex - 1];
        final isPrevDone = useIsDoneFor && customSequence != null
            ? isDoneFor(productId, prevStep, customSequence)
            : false;
        
        if (!isPrevDone) return null; // Step not available yet
        
        isStepAvailable = true;
        
        // Find when previous step was completed
        DateTime? prevCompletedTime;
        
        // Map step labels to status fields
        if (prevStep == 'Order') {
          // Order completion is markedStatus
          if (orderStatus?.markedStatus == 'Completed') {
            prevCompletedTime = DateTime.tryParse(orderCreatedAt);
          }
        } else if (prevStep == 'Cutter') {
          final cutter = orderStatus?.cutterStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = cutter?.timmer1 ?? cutter?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Master' || prevStep == 'Dyeing') {
          final master = orderStatus?.mastertailorStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = master?.timmer1 ?? master?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Stitching' || prevStep == 'Embroidery') {
          final stitch = orderStatus?.stitchingStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = stitch?.timmer1 ?? stitch?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'QC') {
          final qc = orderStatus?.qcStatus?.firstWhereOrNull((e) => e.productId == productId && e.status == 'Completed');
          final timmerStr = qc?.timmer1 ?? qc?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'Delivery') {
          final del = orderStatus?.deliveryStatus?.firstWhereOrNull((e) => e.productId == productId);
          final timmerStr = del?.timmer;
          prevCompletedTime = timmerStr != null ? DateTime.tryParse(timmerStr) : null;
        } else if (prevStep == 'F-Delievery' || prevStep == 'F-Received' || prevStep == 'Sourcing') {
          // These steps don't have status tracking, use order creation time
          prevCompletedTime = DateTime.tryParse(orderCreatedAt);
        }
        
        stepAvailableTime = prevCompletedTime ?? DateTime.tryParse(orderCreatedAt);
      }
      
      if (!isStepAvailable || stepAvailableTime == null) return null;
      
      final now = DateTime.now();
      final elapsed = now.difference(stepAvailableTime);
      final twoHours = Duration(hours: 2);
      
      if (elapsed > twoHours) {
        // Format as "Hh:MMm" for better readability
        final totalMinutes = elapsed.inMinutes;
        final hours = totalMinutes ~/ 60;
        final minutes = totalMinutes % 60;
        return '${hours}H:${minutes.toString().padLeft(2, '0')}M';
      }
      
      return null;
    }

    var getStepsForProduct = useCallback((String productId) {
      final dynamic product = products.firstWhereOrNull((p) => p.id == productId);
      final bool isStoreFabric = _parseBool(product?.isLovojFabric) == true ||
          (orderStatus?.notAssignedProductIds
                  ?.firstWhereOrNull((e) => e.productId == productId)
                  ?.isLovojFabric ==
              true);
      String _normalizeStrict(String? value) => value?.trim().toLowerCase() ?? '';
      String _normalizeLoose(String? value) =>
          value == null ? '' : value.replaceAll(RegExp(r'[^a-z0-9]'), '').toLowerCase();
      bool _matchesAnyId(String? target, Iterable<String?> candidates) {
        if (target == null || target.trim().isEmpty) return false;
        final normTarget = _normalizeStrict(target);
        final looseTarget = _normalizeLoose(target);
        for (final candidate in candidates) {
          if (candidate == null || candidate.trim().isEmpty) continue;
          final normCandidate = _normalizeStrict(candidate);
          if (normCandidate.isNotEmpty && normCandidate == normTarget) return true;
          final looseCandidate = _normalizeLoose(candidate);
          if (looseCandidate.isNotEmpty && looseCandidate == looseTarget) return true;
        }
        return false;
      }

      NotAssignedProductId? _findNotAssignedEntry(String productId, dynamic product) {
        final candidates = <String?>{
          productId,
          product?.id,
          product?.name,
        };
        candidates.removeWhere((element) => element == null || element!.trim().isEmpty);
        if (candidates.isEmpty) return null;
        return orderStatus?.notAssignedProductIds?.firstWhereOrNull(
          (entry) => _matchesAnyId(entry.productId?.toString(), candidates),
        );
      }

      final notAssignedEntry = _findNotAssignedEntry(productId, product);
      final bool dyeingAvailable = _parseBool(notAssignedEntry?.isHelper) ?? true;
      final bool embroideryAvailable = _parseBool(notAssignedEntry?.isEmbroidery) ?? true;
      try {
        debugPrint('[Stepper][Alteration] id=$productId entryHelper=${notAssignedEntry?.isHelper} entryEmb=${notAssignedEntry?.isEmbroidery}');
      } catch (_) {}
      const String notAvailableText = 'Not Available';
      if (isStoreFabric) {
        try {
          debugPrint('[MyOrder][Flow] productId='+productId+' => isLovojFabric=true (fabric flow)');
        } catch (_) {}
        final seq = [
          'Order',
          'F-Delievery',
          'F-Received',
          'Cutter',
          'Sourcing',
          'Dyeing',
          'Master',
          'Embroidery',
          'Stitching',
          'Trims',
          'QC',
          'Delivery',
        ];
        final steps = [
          StepData('Order', topLabel: getWorkerNameForStep(productId, 'Order'), done: isDoneFor(productId, 'Order', seq)),
          StepData('F-Delievery',
              topLabel: getWorkerNameForStep(productId, 'F-Delievery'),
              done: isDoneFor(productId, 'F-Delievery', seq)),
          StepData('F-Received',
              topLabel: getWorkerNameForStep(productId, 'F-Received'),
              done: isDoneFor(productId, 'F-Received', seq)),
          StepData('Cutter', topLabel: getWorkerNameForStep(productId, 'Cutter'), done: isDoneFor(productId, 'Cutter', seq)),
          StepData('Sourcing',
              topLabel: getWorkerNameForStep(productId, 'Sourcing'), done: isDoneFor(productId, 'Sourcing', seq)),
          StepData(
            'Dyeing',
            topLabel: dyeingAvailable ? getWorkerNameForStep(productId, 'Dyeing') : notAvailableText,
            done: dyeingAvailable ? isDoneFor(productId, 'Dyeing', seq) : false,
            isDisabled: !dyeingAvailable,
          ),
          StepData('Master', topLabel: getWorkerNameForStep(productId, 'Master'), done: isDoneFor(productId, 'Master', seq)),
          StepData(
            'Embroidery',
            topLabel: embroideryAvailable ? getWorkerNameForStep(productId, 'Embroidery') : notAvailableText,
            done: embroideryAvailable ? isDoneFor(productId, 'Embroidery', seq) : false,
            isDisabled: !embroideryAvailable,
          ),
          StepData('Stitching',
              topLabel: getWorkerNameForStep(productId, 'Stitching'), done: isDoneFor(productId, 'Stitching', seq)),
          StepData('Trims',
              topLabel: getWorkerNameForStep(productId, 'Trims'), done: isDoneFor(productId, 'Trims', seq)),
          StepData('QC', topLabel: getWorkerNameForStep(productId, 'QC'), done: isDoneFor(productId, 'QC', seq)),
          StepData('Delivery',
              topLabel: getWorkerNameForStep(productId, 'Delivery'), done: isDoneFor(productId, 'Delivery', seq)),
        ];
        
        // Add overdue info to each step
        return steps.map((step) {
          final elapsedTime = step.isDisabled
              ? null
              : getStepElapsedTime(productId, step.label, seq, useIsDoneFor: true, customSequence: seq);
          final isOverdue = elapsedTime != null && !step.isDisabled;
          return StepData(
            step.label,
            topLabel: step.topLabel,
            done: step.done,
            isOverdue: isOverdue,
            elapsedTimeText: elapsedTime,
            isDisabled: step.isDisabled,
          );
        }).toList();
      } else {
        try {
          debugPrint('[MyOrder][Flow] productId='+productId+' => isLovojFabric=false (factory flow)');
        } catch (_) {}
        final seq = [
          'Order',
          'Cutter',
          'Dyeing',
          'Master',
          'Embroidery',
          'Stitching',
          'Trims',
          'QC',
          'Delivery',
        ];
        final steps = [
          StepData('Order', topLabel: getWorkerNameForStep(productId, 'Order'), done: isDoneFor(productId, 'Order', seq)),
          StepData('Cutter', topLabel: getWorkerNameForStep(productId, 'Cutter'), done: isDoneFor(productId, 'Cutter', seq)),
          StepData(
            'Dyeing',
            topLabel: dyeingAvailable ? getWorkerNameForStep(productId, 'Dyeing') : notAvailableText,
            done: dyeingAvailable ? isDoneFor(productId, 'Dyeing', seq) : false,
            isDisabled: !dyeingAvailable,
          ),
          StepData('Master', topLabel: getWorkerNameForStep(productId, 'Master'), done: isDoneFor(productId, 'Master', seq)),
          StepData(
            'Embroidery',
            topLabel: embroideryAvailable ? getWorkerNameForStep(productId, 'Embroidery') : notAvailableText,
            done: embroideryAvailable ? isDoneFor(productId, 'Embroidery', seq) : false,
            isDisabled: !embroideryAvailable,
          ),
          StepData('Stitching',
              topLabel: getWorkerNameForStep(productId, 'Stitching'), done: isDoneFor(productId, 'Stitching', seq)),
          StepData('Trims',
              topLabel: getWorkerNameForStep(productId, 'Trims'), done: isDoneFor(productId, 'Trims', seq)),
          StepData('QC', topLabel: getWorkerNameForStep(productId, 'QC'), done: isDoneFor(productId, 'QC', seq)),
          StepData('Delivery',
              topLabel: getWorkerNameForStep(productId, 'Delivery'), done: isDoneFor(productId, 'Delivery', seq)),
        ];
        
        // Add overdue info to each step
        return steps.map((step) {
          final elapsedTime = step.isDisabled
              ? null
              : getStepElapsedTime(productId, step.label, seq, useIsDoneFor: true, customSequence: seq);
          final isOverdue = elapsedTime != null && !step.isDisabled;
          return StepData(
            step.label,
            topLabel: step.topLabel,
            done: step.done,
            isOverdue: isOverdue,
            elapsedTimeText: elapsedTime,
            isDisabled: step.isDisabled,
          );
        }).toList();
      }
    }, [orderStatus, products, liveQos.value]);

    // Ensure parent widget rebuilds when liveQos changes
    useValueListenable(liveQos); // This triggers rebuild when liveQos.value changes
    
    // Continuous API polling every second (silent, user won't notice)
    useEffect(() {
      Timer? pollTimer;
      Future<void> pollApi() async {
        try {
          final repo = sl<MyOrderRepo>();
          final res = await repo.getOrderDetails(orderId, 'b2b');
          res.whenOrNull(success: (details) {
            try {
              final b = details.b2BOrder?.firstOrNull;
              final s = b?.quickOrderStatus;
              if (s != null) {
                List<Map<String, dynamic>> mapStatus(List<dynamic>? list) {
                  return (list ?? [])
                      .map((e) => {
                            'productId': (e as dynamic).productId,
                            'status': (e as dynamic).status,
                          })
                      .toList();
                }
                final mappedQos = <String, dynamic>{
                  'aligned': (s.aligned ?? [])
                      .map((e) => {
                            'productId': e.productId,
                            'alignedTo': e.alignedTo,
                            'alignedStatus': e.alignedStatus,
                          })
                      .toList(),
                  'cutterStatus': mapStatus(s.cutterStatus),
                  'mastertailorStatus': mapStatus(s.mastertailorStatus),
                  'stitchingStatus': mapStatus(s.stitchingStatus),
                  'QCStatus': mapStatus(s.qcStatus),
                  'deliveryStatus': mapStatus(s.deliveryStatus),
                };
                // Force update to trigger rebuild
                liveQos.value = Map<String, dynamic>.from(mappedQos); // Create new instance to trigger notifyListeners
                updateBlinkIndexFromQos(mappedQos);
                // Force widget rebuild by notifying listeners
                try { debugPrint('[API][POLL][product-alt] Updated liveQos, should trigger rebuild'); } catch (_) {}
              }
            } catch (_) {}
          });
        } catch (_) {}
      }
      // Start polling immediately, then every 1 second
      pollApi();
      pollTimer = Timer.periodic(const Duration(seconds: 1), (_) => pollApi());
      return () {
        pollTimer?.cancel();
      };
    }, [orderId]);
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(products.length, (index) {
        ProductDatumProduct item = products[index];
        final productId = item.id ?? '';
        MeasuremenAltreationtDatumProduct? mItem = measurements.firstWhereOrNull((e) => e.productId == productId);
        SpecialInstructionDatumProduct? sItem = specialInstructions.firstWhereOrNull((e) => e.productId == productId);
        final steps = getStepsForProduct(productId);
        
        // Compute blinkIndex inline (like working code) - EXACT SAME LOGIC AS WORKING CODE
        // Always use liveQos.value directly to get latest data (not qosValue which might be stale)
        final computedBlinkIndex = (() {
          final qos = liveQos.value ?? statusToQos(); // Always use latest liveQos.value
          if (qos.isEmpty) return null;
          
          final aligned = (qos['aligned'] as List?)?.cast<dynamic>().firstWhere(
                (e) => (e is Map) && ((e['productId'] ?? e['productID']) == productId),
                orElse: () => null,
              ) as Map?;
          
          if (aligned == null) return null;
          
          final alignedTo = aligned['alignedTo']?.toString().toLowerCase();
          final alignedStatusTrue = aligned['alignedStatus'] == true;
          final alignedStatusFalseOrNull = aligned['alignedStatus'] == false || aligned['alignedStatus'] == null;
          
          // If alignedStatus == true, step is COMPLETED → no blink (will show pink mark)
          if (alignedStatusTrue) return null;
          
          // Check if step is completed (only "Completed" status, not "Accepted" or "InProgress")
          bool isCompletedIn(List<dynamic>? list) => (list ?? []).any(
                (e) => e is Map && ((e['productId'] ?? e['productID']) == productId) && 
                (e['status']?.toString().toLowerCase() == 'completed' || 
                 e['status']?.toString().toLowerCase().contains('complete') == true),
              );
          
          // Check if step is accepted/in-progress (for blink logic - should blink when accepted but not completed)
          bool isAcceptedOrInProgress(List<dynamic>? list) => (list ?? []).any(
                (e) => e is Map && ((e['productId'] ?? e['productID']) == productId) && 
                (e['status']?.toString().toLowerCase().contains('accept') == true ||
                 e['status']?.toString().toLowerCase().contains('inprogress') == true ||
                 e['status']?.toString().toLowerCase().contains('in-progress') == true ||
                 e['status']?.toString().toLowerCase().contains('started') == true),
              );
          
          int? stepForRole(String? role) {
            if (role == null) return null;
            final labels = stepLabelsFor(productId);
            final roleLower = role.toLowerCase();
            
            // Handle mastertailor -> Master (not Dyeing)
            if (roleLower == 'mastertailor' || roleLower == 'master') {
              // Check if Master step is completed
              if (isCompletedIn(qos['mastertailorStatus'])) return null;
              // For mastertailor, always use Master step (not Dyeing)
              return resolveIndexForLabel(labels, 'Master');
            }
            
            // Handle helper -> Dyeing
            if (roleLower == 'helper' || roleLower == 'help') {
              if (isCompletedIn(qos['mastertailorStatus'])) return null;
              return resolveIndexForLabel(labels, 'Dyeing');
            }
            
            // Handle embroidery
            if (roleLower.contains('embro')) {
              if (isCompletedIn(qos['stitchingStatus'])) return null;
              return resolveIndexForLabel(labels, 'Embroidery');
            }
            
            // Handle other roles
            switch (roleLower) {
              case 'cutter':
              case 'cutt':
                return !isCompletedIn(qos['cutterStatus']) ? resolveIndexForLabel(labels, 'Cutter') : null;
              case 'stitching':
              case 'stitch':
                return !isCompletedIn(qos['stitchingStatus']) ? resolveIndexForLabel(labels, 'Stitching') : null;
              case 'qc':
                return !isCompletedIn(qos['QCStatus']) ? resolveIndexForLabel(labels, 'QC') : null;
              case 'trims':
              case 'trim':
                // Check if Trims is completed - if yes, don't blink
                final trimsStatus = qos['trimsStatus'] as List?;
                final isTrimsCompleted = trimsStatus != null ? isCompletedIn(trimsStatus) : false;
                // If completed, don't blink (will show pink)
                if (isTrimsCompleted) return null;
                // If accepted (alignedStatus == true), should blink orange
                return resolveIndexForLabel(labels, 'Trims');
              case 'delivery':
              case 'deliv':
                return !isCompletedIn(qos['deliveryStatus']) ? resolveIndexForLabel(labels, labels.contains('Delievery') ? 'Delievery' : 'Delivery') : null;
            }
            return null;
          }
          
          // Blink logic based on alignedStatus:
          // - alignedStatus == false → ACCEPTED/In-Progress → should blink orange
          // - alignedStatus == true → COMPLETED → should not blink (will show pink)
          // - alignedStatus == null → Not assigned yet → should blink
          final int? stepIdx = stepForRole(alignedTo);
          // Blink when: alignedStatus is false (accepted) or null (not assigned), AND step index exists
          final bool shouldBlinkForRole = (alignedStatusFalseOrNull && stepIdx != null);
          final idx = shouldBlinkForRole ? stepIdx : null;
          return idx;
        })();
        
        return Container(
          width: double.maxFinite,
          margin: EdgeInsets.only(bottom: 15.h),
          decoration: BoxDecoration(
            color: AppColor.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 8.r,
                offset: Offset(0, 2),
                color: AppColor.black.withAlpha(12),
              ),
            ],
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16.r),
            child: Column(
              children: [
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Color(0xff4e4e4e),
                  ),
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  child: ReusableText(
                    text: "P ID: ${orderNumber}/${index + 1}",
                    color: AppColor.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            flex: 9 ,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ReusableText(
                                  text: item.name ?? 'NA',
                                  fontWeight: FontWeight.w600,
                                ),
                                ReusableText(
                                  text: "${item.fabricQuantity ?? 0}/${item.quantityType ?? 'Mtr'}",
                                  fontWeight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                          Flexible(
                            flex: 6,
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xffe3e3e3),
                                ),
                              ),
                              child: ReusableImage(
                                imageUrl: item.fabricImage ?? item.customerOwnFabricImage ?? '',
                                borderRadius: BorderRadius.circular(4.r),
                                fullScreen: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Dash(
                        dashColor: Color(0xffCBCBCB),
                        dashLength: 4.w,
                        dashThickness: 1.h,
                        dashGap: 2.w,
                        length: double.infinity,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      _ProductStatus(
                        onEditTap: () {
                          final List<String> _steps = steps.map((e) => e.label).toList();
                          final List<String> _currentSelected = steps.where((e) => e.done).map((e) => e.label).toList();
                          debugPrint("Steps --> ${_steps} ${_currentSelected}");
                          onEditState(item.id ?? '', _steps, _currentSelected);
                        },
                        steps: steps,
                        perRow: steps.length >= 10 ? 4 : null,
                        blinkIndex: computedBlinkIndex,
                        onQrTap: () {
                          final orderIdStr = orderId;
                          FixedQRCodeGenerator.showFixedOrderQRDialog(
                            context: context,
                            orderNumber: orderNumber,
                            productId: item.id ?? '',
                            customerName: customer,
                            orderId: orderIdStr,
                            productName: item.name ?? '',
                            createdTime: DateTime.tryParse(orderDate) ?? DateTime.now(),
                            deliveryDate: DateTime.tryParse(deliveryDate) ?? DateTime.now(),
                            qrflag: 'admin',
                            pId: item.id ?? '',
                          );
                        },
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Dash(
                        dashColor: Color(0xffCBCBCB),
                        dashLength: 4.w,
                        dashThickness: 1.h,
                        dashGap: 2.w,
                        length: double.infinity,
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      _FabricDetails(
                        fabric: item.fabricName ?? '',
                        material: item.fabricMaterial ?? '',
                        orderDate: orderDate,
                        deliveryDate: deliveryDate,
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      _ProductActions(
                        onActionTap: (type) {
                          switch (type) {
                            case 'fabric':
                              showFabricPopup(
                                context,
                                fabricImage: item.fabricImage ?? item.customerOwnFabricImage ?? '',
                                fabricMaterial: item.fabricMaterial ?? 'NA',
                                fabricName: item.fabricName ?? 'NA',
                              );
                              break;
                            case 'style':
                              showStyleBottomSheet(context,
                                  styles: (item.categories ?? []).map((c) => Category.fromJson(c.toJson())).toList());
                              break;
                            case 'measurement':
                              if (mItem != null) {
                                showMeasurementBottomSheet(
                                  context,
                                  measurements:
                                      (mItem.mesurments ?? []).map((m) => Mesurment.fromJson(m.toJson())).toList(),
                                  readymadePref: mItem.measurmentSizePreference ?? '',
                                  voiceNote: mItem.measurmentVoiceRecording ?? [],
                                );
                              } else {
                                ReusableSnackbar(message: "No Measurements for this product available")
                                    .showSnackMessage();
                              }

                              break;
                            case 'special instructions':
                              if (sItem != null) {
                                showSpecialInstructionsBottomSheet(
                                  context,
                                  specialInstructions: (sItem.specialInstructions ?? [])
                                      .map((s) => SpecialInstruction.fromJson(s.toJson()))
                                      .toList(),
                                );
                              } else {
                                ReusableSnackbar(message: "No Measurements for this product available")
                                    .showSnackMessage();
                              }

                              break;
                            default:
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _BillingDetails extends HookWidget {
  final String total;
  final String advance;
  final String pending;
  final VoidCallback? onButtonTap;
  final VoidCallback? onMoreTap;
  _BillingDetails({
    required this.total,
    required this.advance,
    required this.pending,
    this.onButtonTap,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xffe8e6ea),
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(8.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.r,
            offset: Offset(0, 2),
            color: AppColor.black.withAlpha(12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6.h,
        children: [
          ReusableText(
            text: "Billing Summary",
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.black,
          ),
          _BillInfoTab(
            title: 'Total Amount',
            value: total,
            titleColor: AppColor.black,
            valueColor: AppColor.black,
          ),
          _BillInfoTab(
            title: 'Advance Paid',
            value: advance,
            titleColor: AppColor.black,
            valueColor: AppColor.black,
          ),
          _BillInfoTab(
            title: 'Pending',
            value: pending,
            titleColor: AppColor.black,
            valueColor: Color(0xffC90508),
          ),
          SizedBox(
            height: 16.h,
          ),
          Row(
            children: [
              Flexible(
                flex: 8,
                child: ReusableButton(
                  width: double.maxFinite,
                  onPressed: onButtonTap,
                  text: 'Collect Amount & Deliver',
                  borderRadius: 8.r,
                  isBoxDecoration: true,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.3),
                  blurRadius: 30.r,
                ),
              ),
              SizedBox(
                width: 6.w,
              ),
              Flexible(
                flex: 1,
                child: IconButton(
                  onPressed: onMoreTap,
                  icon: Icon(
                    Feather.more_vertical,
                    size: 24.sp,
                    color: AppColor.black,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _BillInfoTab extends HookWidget {
  final String title;
  final String value;
  final Color? titleColor;
  final Color? valueColor;
  _BillInfoTab({
    required this.title,
    required this.value,
    this.titleColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 8,
          child: ReusableText(
            text: title,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: titleColor ?? AppColor.black,
          ),
        ),
        Expanded(
          flex: 1,
          child: ReusableText(
            text: ":",
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        Expanded(
          flex: 4,
          child: ReusableText(
            text: "₹${value}",
            fontSize: 14.sp,
            textAlign: TextAlign.right,
            fontWeight: FontWeight.w400,
            color: valueColor ?? AppColor.black,
          ),
        ),
      ],
    );
  }
}

class _ShippingAddress extends HookWidget {
  final String address;
  _ShippingAddress({required this.address});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xffe8e6ea),
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(8.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.r,
            offset: Offset(0, 2),
            color: AppColor.black.withAlpha(12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6.h,
        children: [
          ReusableText(
            text: "Shipping Address",
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.black,
          ),
          ReusableText(
            text: address,
            fontSize: 14.sp,
            maxLines: 10,
            fontWeight: FontWeight.w400,
            color: AppColor.black,
          ),
        ],
      ),
    );
  }
}

class _ProductActions extends HookWidget {
  final bool hideFabric;
  final Function(String type) onActionTap;
  _ProductActions({required this.onActionTap, this.hideFabric = false});

  @override
  Widget build(BuildContext context) {
    var _actions = useMemoized(() => hideFabric
        ? ['Measurement', 'Special Instructions']
        : ['Fabric', 'Style', 'Measurement', 'Special Instructions']);

    var handleActiontap = useCallback((String type) {
      onActionTap.call(type.toLowerCase());
    }, []);

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        mainAxisExtent: 41.h,
      ),
      itemCount: _actions.length,
      itemBuilder: (context, index) {
        String item = _actions[index];
        return Material(
          color: Color(0xffFCF1FA),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8.r),
            side: BorderSide(
              color: AppColor.pinkButton,
            ),
          ),
          child: InkWell(
            onTap: () => handleActiontap(item),
            borderRadius: BorderRadius.circular(8.r),
            child: Center(
              child: ReusableText(
                text: item,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColor.pinkButton,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProductStatus extends HookWidget {
  final VoidCallback onEditTap;
  final List<StepData> steps;
  final bool showEdit;
  final int? perRow;
  final int? blinkIndex;
  final VoidCallback? onQrTap;
  _ProductStatus({
    required this.steps,
    required this.onEditTap,
    this.showEdit = true,
    this.perRow,
    this.blinkIndex,
    this.onQrTap,
  });
  @override
  Widget build(BuildContext context) {
    final sync = useSingleTickerProvider();
    final animationController = useAnimationController(vsync: sync, duration: Duration(milliseconds: 2000));
    useEffect(() {
      animationController.repeat();
      return null;
    }, [animationController]);
    final animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(animationController);

    // Track blinkIndex changes to trigger rebuilds
    final currentBlinkIndex = useMemoized(() => blinkIndex, [blinkIndex]);
    final prevBlinkIndex = useRef<int?>(null);
    useEffect(() {
      // Only print when blinkIndex actually changes
      if (prevBlinkIndex.value != blinkIndex) {
        try { debugPrint('[ProductStatus] blinkIndex CHANGED: ${prevBlinkIndex.value} -> $blinkIndex'); } catch (_) {}
        prevBlinkIndex.value = blinkIndex;
      }
      // Force rebuild when blinkIndex changes by marking animation controller as dirty
      animationController.notifyListeners();
      return null;
    }, [blinkIndex, animationController]);

    final _calculateHeight = useMemoized(() {
      return (double width) {
        final int pr = (perRow ?? 3);
        int rows = ((steps.length + pr - 1) / pr).floor();
        if (rows <= 0) rows = 1;
        // Height per row approximated from SnakePainter math (two injRowGap between rows ~ 140)
        const double perRowHeight = 140.0; // in logical pixels
        return rows * perRowHeight;
      };
    }, [steps.length, perRow]);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: "Product Status",
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onQrTap != null)
                  IconButton(
                    onPressed: onQrTap,
                    icon: Icon(Icons.qr_code_2, color: AppColor.pinkButton, size: 18.sp),
                    tooltip: 'Order QR',
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                if (showEdit)
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onEditTap,
                      child: Padding(
                        padding: EdgeInsets.all(8.w),
                        child: ReusableText(
                          text: "EDIT STATUS",
                          fontWeight: FontWeight.w600,
                          color: AppColor.pinkButton,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ),
              ],
            )
          ],
        ),
        AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            // Removed excessive debug print - only print when blinkIndex changes (see useEffect above)
            final double w = (MediaQuery.of(context).size.width - 40.w).clamp(1.0, double.infinity).toDouble();
            final double hLogical = _calculateHeight(w);
            final double h = (hLogical.isFinite && hLogical > 0 ? hLogical : 1.0).toDouble();
            if (steps.isEmpty) {
              return const SizedBox(height: 1, width: 1);
            }
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                width: w,
                height: h.clamp(1.0, double.infinity),
                child: CustomPaint(
                  painter: SnakePainter(
                    maxWidth: w,
                    steps: steps,
                    animationValue: animation.value,
                    perRowOverride: perRow,
                    blinkIndexOverride: currentBlinkIndex,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _FabricDetails extends HookWidget {
  final String fabric;
  final String material;
  final String orderDate;
  final String deliveryDate;
  _FabricDetails({
    required this.fabric,
    required this.material,
    required this.deliveryDate,
    required this.orderDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (fabric.isNotEmpty)
          _FabricRow(
            title: "Fabric",
            value: fabric,
            titleColor: AppColor.black,
            fontWeight: FontWeight.w600,
          ),
        if (material.isNotEmpty)
          _FabricRow(
            title: "Material",
            value: material,
            titleColor: AppColor.black,
            fontWeight: FontWeight.w400,
          ),
        if (orderDate.isNotEmpty)
          _FabricRow(
            title: "Order Date",
            value: DateFormat('dd-MM-yyyy').format(DateTime.tryParse(orderDate) ?? DateTime.now()),
            fontWeight: FontWeight.w400,
            titleColor: AppColor.black,
          ),
        if (deliveryDate.isNotEmpty)
          _FabricRow(
            title: "Delivery Date",
            value: DateFormat('dd-MM-yyyy').format(DateTime.tryParse(deliveryDate) ?? DateTime.now()),
            fontWeight: FontWeight.w400,
            titleColor: AppColor.black,
            valueColor: Color(0xff009F10),
          ),
      ],
    );
  }
}

class _FabricRow extends HookWidget {
  final String title;
  final String value;
  final FontWeight fontWeight;
  final Color? titleColor;
  final Color? valueColor;
  _FabricRow({
    required this.fontWeight,
    required this.title,
    required this.value,
    this.titleColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        Expanded(
          flex: 5,
          child: ReusableText(
            text: title,
            fontWeight: fontWeight,
            color: titleColor,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(
          width: 3.w,
          child: ReusableText(
            text: ":",
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
          ),
        ),
        Flexible(
          flex: 10,
          child: ReusableText(
            text: value,
            fontWeight: fontWeight,
            color: valueColor,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}

class _CustomerDetails extends HookWidget {
  final String orderNumber;
  final String customerName;
  final String customerMobileNumber;
  final String customerEmail;
  _CustomerDetails({
    required this.orderNumber,
    required this.customerEmail,
    required this.customerMobileNumber,
    required this.customerName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 12.h,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColor.white,
        border: Border.all(color: Color(0xffe8e6ea)),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 2),
            color: AppColor.black.withAlpha(12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          ReusableText(
            text: "Order ID : ${orderNumber}",
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
          ReusableText(
            text: "${customerName}",
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
          ReusableText(
            text: "${customerEmail}",
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            color: Color(0xff555555),
          ),
          ReusableText(
            text: "${customerMobileNumber}",
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            color: Color(0xff555555),
          ),
        ],
      ),
    );
  }
}
