
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_page_header_options.dart';
import 'package:lovoj/my_order_screens/widget/my_order_tab_bar.dart';
import 'package:lovoj/my_order_screens/widget/order_list_item.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class MyOrderScreenNew extends HookWidget {
  final bool isDelete;

  const MyOrderScreenNew({
    Key? key,
    required this.isDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    const int limit = 10;
    final offlineBloc = useMemoized(() => sl<MyOrderBloc>(), const []);
    final onlineBloc = useMemoized(() => sl<MyOrderBloc>(), const []);
    final offlineController = useScrollController();
    final onlineController = useScrollController();
    final orderType = useState<String>('b2b');
    final isOfflineLoading = useState<bool>(true);
    final isOnlineLoading = useState<bool>(true);
    final totalOnlineOrderPages = useState<int>(0);
    final totalOfflineOrderPages = useState<int>(0);
    final offlineOrders = useState<List<OfflineCustomer>>([]);
    final onlineOrders = useState<List<B2COrder>>([]);
    final offlinePage = useState<int>(1);
    final onlinePage = useState<int>(1);
    final isOfflineLoadMore = useState<bool>(false);
    final isOnlineLoadMore = useState<bool>(false);
    final isOfflineFetching = useState<bool>(false);
    final isOnlineFetching = useState<bool>(false);

    final loadOfflineOrders = useCallback(({bool isRefresh = true}) {
      if (isOfflineFetching.value) return;

      if (isRefresh) {
        offlinePage.value = 1;
        isOfflineFetching.value = true;
        isOfflineLoadMore.value = false;
        offlineBloc.add(MyOrderGetListEvent(type: 'b2b', page: 1, limit: limit, isActive: !isDelete));
        return;
      }

      final nextPage = offlinePage.value + 1;
      offlinePage.value = nextPage;
      isOfflineLoadMore.value = true;
      isOfflineFetching.value = true;
      offlineBloc.add(MyOrderGetListEvent(type: 'b2b', page: nextPage, limit: limit, isActive: !isDelete));
    }, [offlineBloc, isOfflineFetching.value, offlinePage.value]);

    final loadOnlineOrders = useCallback(({bool isRefresh = true}) {
      if (isOnlineFetching.value) return;

      if (isRefresh) {
        onlinePage.value = 1;
        isOnlineFetching.value = true;
        isOnlineLoadMore.value = false;
        onlineBloc.add(MyOrderGetListEvent(type: 'b2c', page: 1, limit: limit, isActive: !isDelete));
        return;
      }

      final nextPage = onlinePage.value + 1;
      onlinePage.value = nextPage;
      isOnlineLoadMore.value = true;
      isOnlineFetching.value = true;
      onlineBloc.add(MyOrderGetListEvent(type: 'b2c', page: nextPage, limit: limit, isActive: !isDelete));
    }, [onlineBloc, isOnlineFetching.value, onlinePage.value]);

    final refreshCurrentTab = useCallback(() {
      if (orderType.value == 'b2b') {
        loadOfflineOrders(isRefresh: true);
      } else {
        loadOnlineOrders(isRefresh: true);
      }
    }, [orderType.value, loadOfflineOrders, loadOnlineOrders]);

    // final initialLoad = useCallback(() {
    //   // Socket-driven, comment out API loads for now
    //   // loadOfflineOrders(isRefresh: true);
    //   // loadOnlineOrders(isRefresh: true);
    // }, [loadOfflineOrders, loadOnlineOrders]);

    useEffect(() {
      Future.microtask(() {
        offlineController.addListener(() {
          if (offlineController.position.pixels >= offlineController.position.maxScrollExtent - 200 &&
              !isOfflineFetching.value &&
              totalOfflineOrderPages.value > offlinePage.value) {
            loadOfflineOrders(isRefresh: false);
          }
        });

        onlineController.addListener(() {
          if (onlineController.position.pixels >= onlineController.position.maxScrollExtent - 200 &&
              !isOnlineFetching.value &&
              totalOnlineOrderPages.value > onlinePage.value) {
            loadOnlineOrders(isRefresh: false);
          }
        });

        // initial load
        loadOfflineOrders(isRefresh: true);
        loadOnlineOrders(isRefresh: true);
      });

      return () {};
    }, []);

    final shouldShowOfflineOrder = useCallback((OfflineCustomer item) {
      return true;
    }, []);

    final shouldShowOnlineOrder = useCallback((B2COrder item) {
      return item.products != null && item.products!.isNotEmpty && item.customerData != null;
    }, []);

    final convertOnlineOrder = useCallback((B2COrder item) {
      return OfflineCustomer(
        billingData: [],
        isOnline: true,
        id: item.id,
        stylistData: item.stylistData,
        quickOrderStatus: QuickOrderStatus(
          activeStatus: true,
          aligned: [],
          cutterStatus: [],
          deliveryStatus: [],
          markedStatus: 'completed',
          masterStatus: [],
          orderNumber: item.order_number,
          productID: item.id,
          qcStatus: [],
          status: true,
          stichingStatus: [],
        ),
        customerData: [
          CustomerDatum(
            customerName: (item.addressData?.fullName ?? '').isNotEmpty
                ? item.addressData?.fullName
                : item.customerData?.name ?? 'NA',
            email:
                (item.addressData?.email ?? '').isNotEmpty ? item.addressData?.email : item.customerData?.email ?? 'NA',
            phoneNumber: (item.addressData?.mobileNumber ?? '').isNotEmpty
                ? item.addressData?.mobileNumber
                : item.customerData?.mobileNumber ?? 'NA',
          )
        ],
        productData: [
          ProductDatum(
            product: item.products!.map((p) {
              return Product(
                categories: p.styles?.map((c) {
                      return Category(id: c.id, name: c.name, styles: [
                        Style(
                          id: c.id,
                          styleImage: c.image,
                          styleName: c.type,
                          styleType: c.type,
                        )
                      ]);
                    }).toList() ??
                    [],
                fabDashNumber: p.productData?.fabricData?.fabDashNumber ?? '',
                fabricImage: p.productData?.fabricData?.fabImage ?? '',
                fabricMaterial: p.productData?.fabricData?.fabricMaterial?.firstOrNull ?? '',
                fabricQuantity: p.productData?.fabricQuantity ?? 0,
                fabricName: p.productData?.fabricData?.fabName ?? '',
                id: p.productData?.id,
                name: p.productData?.category ?? '',
                quantityType: p.productData?.unit,
              );
            }).toList(),
          ),
        ],
        specialInstructionData: [
          Datum(
            products: item.products!.map((p) {
              return MeasurementDatumProduct(
                productId: p.productData?.id,
                name: p.productData?.category,
                specialInstructions: p.specialInstructions?.map((sp) {
                      return SpecialInstruction(
                        id: sp.id,
                        instructionHandNotes: sp.handNotes,
                        instructionNotes: sp.notes,
                        instructionPhoto: sp.photo,
                        instructionVoice: sp.voice,
                      );
                    }).toList() ??
                    [],
              );
            }).toList(),
          ),
        ],
        contrastData: item.products!.map((p) {
          return ContrastDatum(
            productId: p.productData?.id,
            onlineContrasts: p.contrasts?.map((c) => c).toList() ?? [],
          );
        }).toList(),
        measurementData: [
          Datum(
            products: item.products!.map((p) {
              return MeasurementDatumProduct(
                productId: p.productData?.id,
                name: p.productData?.category,
                mesurments: p.measurements?.map((m) {
                      return Mesurment(
                        alt1: m.alt1,
                        alt2: m.alt2,
                        mesurmentImage: m.imageUrl,
                        mesurmentName: m.type,
                        size: m.value,
                        id: m.id,
                      );
                    }).toList() ??
                    [],
              );
            }).toList(),
          ),
        ],
      );
    }, []);

    final renderOfflineOrdersList = useMemoized(() {
      if (isOfflineLoading.value) {
        return Center(child: MyOrderLoadinSkeleton());
      }

      final validOrders = offlineOrders.value.where(shouldShowOfflineOrder).toList();

      return Column(
        children: [
          Expanded(
            child: validOrders.isEmpty
                ? const Center(child: Text("No offline orders found"))
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: validOrders.length,
                    shrinkWrap: true,
                    controller: offlineController,
                    physics: const RangeMaintainingScrollPhysics(),
                    addAutomaticKeepAlives: false,
                    addRepaintBoundaries: true,
                    cacheExtent: limit.toDouble(),
                    itemBuilder: (context, index) {
                      final item = validOrders[index];

                      return Container(
                        margin: EdgeInsets.only(bottom: 10.h),
                        child: MyOrderListItemWidget(
                          key: ValueKey('offline_${item.id}_$index'),
                          item: item,
                          index: index,
                          orderType: "Offline",
                          onDelete: () {
                            loadOfflineOrders(isRefresh: true);
                          },
                          isDelete: isDelete,
                          onDeliveryChange: () {
                            offlineOrders.notifyListeners();
                          },
                        ),
                      );
                    },
                  ),
          ),
          if (isOfflineLoadMore.value)
            Center(
              child: ReusableCircularProgress.loadMoreIndicator(),
            ),
        ],
      );
    }, [
      isOfflineLoading.value,
      offlineOrders.value,
      isOfflineLoadMore.value,
      shouldShowOfflineOrder,
      isDelete,
    ]);

    final renderOnlineOrdersList = useMemoized(() {
      if (isOnlineLoading.value) {
        return Center(child: MyOrderLoadinSkeleton());
      }

      final validOrders = onlineOrders.value.where(shouldShowOnlineOrder).toList();

      return Column(
        children: [
          Expanded(
            child: validOrders.isEmpty
                ? const Center(child: Text("No online orders found"))
                : ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 10.h),
                    itemCount: validOrders.length,
                    controller: onlineController,
                    physics: const RangeMaintainingScrollPhysics(),
                    shrinkWrap: true,
                    addAutomaticKeepAlives: false,
                    padding: EdgeInsets.zero,
                    addRepaintBoundaries: true,
                    cacheExtent: limit.toDouble(),
                    itemBuilder: (context, index) {
                      final item = validOrders[index];
                      final convertedItem = convertOnlineOrder(item);

                      return Container(
                        margin: EdgeInsets.only(bottom: 10.h),
                        child: MyOrderListItemWidget(
                          key: ValueKey('online_${item.id}_$index'),
                          item: convertedItem,
                          index: index,
                          orderType: "Online",
                          onDelete: () {
                            loadOnlineOrders(isRefresh: true);
                          },
                          isDelete: isDelete,
                          onDeliveryChange: () {
                            onlineOrders.notifyListeners();
                          },
                        ),
                      );
                    },
                  ),
          ),
          if (isOnlineLoadMore.value)
            Center(
              child: ReusableCircularProgress.loadMoreIndicator(),
            ),
        ],
      );
    }, [
      isOnlineLoading.value,
      onlineOrders.value,
      isOnlineLoadMore.value,
      shouldShowOnlineOrder,
      convertOnlineOrder,
      isDelete,
    ]);

    return Material(
      child: RefreshIndicator.adaptive(
        color: AppColor.pinkButton,
        onRefresh: () async {
          refreshCurrentTab();
          return;
        },
        child: Column(
          children: [
            if (isDelete)
              ReusableAppBar(
                leading: ReusablebackButton(),
                centerTitle: true,
                title: ReusableText(
                  text: 'Delete Order',
                  fontSize: tablet.value ? 24.sp : 18.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
            MyOrderTabBar(
              onTabChange: (type) {
                orderType.value = type;
              },
            ),
            Expanded(
              child: IndexedStack(
                index: orderType.value == 'b2b' ? 0 : 1,
                children: [
                  // Offline orders
                  BlocConsumer<MyOrderBloc, MyOrderState>(
                    bloc: offlineBloc,
                    listener: (context, state) {
                      if (state is MyOrderGetListState) {
                        if (isOfflineLoadMore.value) {
                          totalOfflineOrderPages.value = state.totalPages;
                          offlinePage.value = state.pages;
                          offlineOrders.value = [...offlineOrders.value, ...state.offlineOrders];
                        } else {
                          totalOfflineOrderPages.value = state.totalPages;
                          offlinePage.value = state.pages;
                          offlineOrders.value = List.from(state.offlineOrders);
                        }
                        isOfflineFetching.value = false;
                        isOfflineLoading.value = false;
                        isOfflineLoadMore.value = false;
                      }
                    },
                    builder: (context, state) {
                      if (state is MyOrderLoadingState && offlineOrders.value.isEmpty) {
                        return Center(child: MyOrderLoadinSkeleton());
                      }
                      return Container(
                        width: double.maxFinite,
                        height: double.maxFinite,
                        color: AppColor.white,
                        child: Column(
                          children: [
                            SizedBox(height: 10.h),
                            MyOrderPageHeaderOptions(),
                            SizedBox(height: 10.h),
                            Expanded(child: renderOfflineOrdersList),
                          ],
                        ),
                      );
                    },
                  ),
                  BlocConsumer<MyOrderBloc, MyOrderState>(
                    bloc: onlineBloc,
                    listener: (context, state) {
                      if (state is MyOrderGetListState) {
                        if (isOnlineLoadMore.value) {
                          totalOnlineOrderPages.value = state.totalPages;
                          onlinePage.value = state.pages;
                          onlineOrders.value = [...onlineOrders.value, ...state.onlineOrders];
                        } else {
                          totalOnlineOrderPages.value = state.totalPages;
                          onlinePage.value = state.pages;
                          onlineOrders.value = List.from(state.onlineOrders);
                        }
                        isOnlineFetching.value = false;
                        isOnlineLoading.value = false;
                        isOnlineLoadMore.value = false;
                      }
                    },
                    builder: (context, state) {
                      if (state is MyOrderLoadingState && onlineOrders.value.isEmpty) {
                        return Center(child: MyOrderLoadinSkeleton());
                      }
                      return Container(
                        width: double.maxFinite,
                        height: double.maxFinite,
                        color: AppColor.white,
                        child: Column(
                          children: [
                            SizedBox(height: 10.h),
                            const MyOrderPageHeaderOptions(),
                            SizedBox(height: 10.h),
                            Expanded(child: renderOnlineOrdersList),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
