import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_bloc.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/model/my_order_all_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/my_order_card_widget.dart';
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/my_order_filter_sheet.dart';
import 'package:lovoj/my_order_screens/widget/my_order_list_widget/my_order_list_tab.dart';
// Removed new UI navigation

class MyOrderListPage extends HookWidget {
  final bool isDelete;
  const MyOrderListPage({super.key, this.isDelete = false});

  @override
  Widget build(BuildContext context) {
    var selectedTab = useState<String>("Store");
    var filterString = useState<Map<String, dynamic>?>(null);
    final searchController = useTextEditingController();
    var searchQuery = useState<String>('');
    var b2bOrders = useState<List<MyOrderB2B>>([]);
    var b2cOrders = useState<List<MyOrderB2C>>([]);
    var totalb2bOrderLength = useState<int>(0);
    var page = useState<int>(1);
    var totalPage = useState<int>(0);
    var limit = useState<int>(10);
    var isFetching = useState<bool>(false);
    final scrollController = useScrollController();

    void loadData({bool isReferesh = false}) {
      if (isReferesh) {
        page.value = 1;
        isFetching.value = true;
        BlocProvider.of<MyOrderBloc>(context).add(MyOrderGetOrdersEvent(
          page: page.value, 
          limit: limit.value,
          tabType: selectedTab.value,
        ));
      } else {
        page.value++;
        isFetching.value = true;
        BlocProvider.of<MyOrderBloc>(context).add(MyOrderGetOrdersEvent(
          page: page.value, 
          limit: limit.value,
          tabType: selectedTab.value,
        ));
      }
    }

    useEffect(() {
      Future.microtask(() {
        loadData(isReferesh: true);

        scrollController.addListener(() {
          if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200 &&
              !isFetching.value) {
            if (totalPage.value > page.value) {
              loadData();
            }
          }
        });
      });
      return null;
    }, const []);

    void handleFilterTap() {
      showModalBottomSheet(
        context: context,
        showDragHandle: true,
        barrierColor: AppColor.black.withValues(alpha: 0.6),
        backgroundColor: AppColor.white,
        isDismissible: true,
        enableDrag: true,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 520.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
          ),
        ),
        builder: (context) => MyOrderFilterSheet(
          filterValue: filterString.value,
          onApplyFilter: (filterValue) => filterString.value = filterValue,
          onResetFilter: () => filterString.value = null,
        ),
      );
    }

    bool _matchDate(String? createdAt, Map<String, dynamic>? filter) {
      if (filter == null || (filter['from'] == null && filter['to'] == null)) return true;
      if (createdAt == null || createdAt.isEmpty) return false;
      DateTime? parseFlex(String s) {
        try {
          // Try ISO first
          final iso = DateTime.tryParse(s);
          if (iso != null) return DateTime(iso.year, iso.month, iso.day);
          // Try dd-MM-yyyy
          final parts = s.split('-');
          if (parts.length == 3) {
            final d = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
            return DateTime(d.year, d.month, d.day);
          }
        } catch (_) {}
        return null;
      }
      final orderDate = parseFlex(createdAt);
      if (orderDate == null) return false;
      DateTime? parseFilter(String? s) => (s == null || s.isEmpty) ? null : parseFlex(s);
      final from = parseFilter(filter['from']);
      final to = parseFilter(filter['to']);
      if (from != null && orderDate.isBefore(from)) return false;
      if (to != null && orderDate.isAfter(to)) return false;
      return true;
    }

    bool _matchStatus(String? status, Map<String, dynamic>? filter) {
      if (filter == null || filter['status'] == null) return true;
      final fs = filter['status'].toString().toLowerCase();
      final s = (status ?? '').toLowerCase();
      if (fs.isEmpty) return true;
      return s.contains(fs);
    }

    return BlocConsumer<MyOrderBloc, MyOrderState>(
      listener: (context, state) {
        if (state is MyOrderGetOrdersState) {
          isFetching.value = false;
          final isStoreTab = selectedTab.value.toLowerCase() == 'store';
          if (isStoreTab) {
            totalPage.value = state.result.totalB2BOrderPages ?? 0;
            totalb2bOrderLength.value = state.result.totalB2BOrder ?? 0;
            if (page.value == 1) {
              b2bOrders.value = List<MyOrderB2B>.from(state.result.b2BOrders ?? []);
            } else {
              b2bOrders.value = [...b2bOrders.value, ...List<MyOrderB2B>.from(state.result.b2BOrders ?? [])];
            }
            b2bOrders.notifyListeners();
          } else {
            totalPage.value = state.result.totalB2COrderPages ?? 0;
            totalb2bOrderLength.value = state.result.totalB2COrder ?? 0;
            if (page.value == 1) {
              b2cOrders.value = List<MyOrderB2C>.from(state.result.b2COrders ?? []);
            } else {
              b2cOrders.value = [...b2cOrders.value, ...List<MyOrderB2C>.from(state.result.b2COrders ?? [])];
            }
            b2cOrders.notifyListeners();
          }
        }
      },
      builder: (context, state) {
        if (state is MyOrderLoadingState && b2bOrders.value.isEmpty) {
          return Center(child: MyOrderLoadinSkeleton());
        }
        return Material(
          child: Container(
            color: AppColor.white,
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
            child: RefreshIndicator.noSpinner(
              onRefresh: () async => loadData(isReferesh: true),
              child: SingleChildScrollView(
                controller: scrollController,
                physics: RangeMaintainingScrollPhysics(),
                child: Column(
                  children: [
                    MyOrderTabSwitch(
                      value: selectedTab.value,
                      onSelect: (value) {
                        selectedTab.value = value;
                        // Clear existing data and load new data for selected tab
                        b2bOrders.value = [];
                        b2cOrders.value = [];
                        loadData(isReferesh: true);
                      },
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    ReusableSearchBox(
                      textController: searchController,
                      searchHint: "Search by Order ID or Name",
                      isFilter: true,
                      isSearch: true,
                      isFilterApplied: filterString.value != null && filterString.value!.isNotEmpty,
                      borderColor: Color(0xffe8e6ea),
                      borderRadius: 15.r,
                      onFilterTap: handleFilterTap,
                      onSearchTap: (q) => searchQuery.value = q.trim(),
                      onSearchQuery: (q) => searchQuery.value = q.trim(),
                    ),
                    SizedBox(height: 12.h),
                    ReusableSvg(imageName: "assets/new_svg/order_step_guide.svg"),
                    SizedBox(
                      height: 24.h,
                    ),
                    if (selectedTab.value.toLowerCase() == 'store' && b2bOrders.value.isNotEmpty)
                      ListView.builder(
                        padding: EdgeInsets.only(bottom: 20.h),
                        itemCount: b2bOrders.value
                            .where((o) {
                              // text search
                              final q = searchQuery.value.trim().toLowerCase();
                              final orderId = (o.quickOrderStatus?.orderNumber ?? '').toLowerCase();
                              final name = (o.customerData?.firstOrNull?.customerName ?? '').toLowerCase();
                              final searchOk = q.isEmpty ? true : (orderId.contains(q) || name.contains(q));
                              // filter by date + status
                              final dateOk = _matchDate(o.createdAt, filterString.value);
                              final statusOk = _matchStatus(o.quickOrderStatus?.orderStatus, filterString.value);
                              return searchOk && dateOk && statusOk;
                            })
                            .length,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final filtered = b2bOrders.value
                              .where((o) {
                                final q = searchQuery.value.trim().toLowerCase();
                                final orderId = (o.quickOrderStatus?.orderNumber ?? '').toLowerCase();
                                final name = (o.customerData?.firstOrNull?.customerName ?? '').toLowerCase();
                                final searchOk = q.isEmpty ? true : (orderId.contains(q) || name.contains(q));
                                final dateOk = _matchDate(o.createdAt, filterString.value);
                                final statusOk = _matchStatus(o.quickOrderStatus?.orderStatus, filterString.value);
                                return searchOk && dateOk && statusOk;
                              })
                              .toList(growable: false);
                          final item = filtered[index];
                          return MyOrderCardWidget(
                            item: item,
                            detailsType: 'b2b',
                          );
                        },
                      )
                    else if (selectedTab.value.toLowerCase() == 'lovoj' && b2cOrders.value.isNotEmpty)
                      ListView.builder(
                        padding: EdgeInsets.only(bottom: 20.h),
                        itemCount: b2cOrders.value
                            .where((o) {
                              final q = searchQuery.value.trim().toLowerCase();
                              final orderId = (o.orderNumber ?? '').toLowerCase();
                              final email = (o.customerData?.email ?? '').toLowerCase();
                              final searchOk = q.isEmpty ? true : (orderId.contains(q) || email.contains(q));
                              final dateOk = _matchDate(o.expectedDelivery, filterString.value);
                              final statusOk = _matchStatus(o.orderStatus, filterString.value);
                              return searchOk && dateOk && statusOk;
                            })
                            .length,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final filtered = b2cOrders.value
                              .where((o) {
                                final q = searchQuery.value.trim().toLowerCase();
                                final orderId = (o.orderNumber ?? '').toLowerCase();
                                final email = (o.customerData?.email ?? '').toLowerCase();
                                final searchOk = q.isEmpty ? true : (orderId.contains(q) || email.contains(q));
                                final dateOk = _matchDate(o.expectedDelivery, filterString.value);
                                final statusOk = _matchStatus(o.orderStatus, filterString.value);
                                return searchOk && dateOk && statusOk;
                              })
                              .toList(growable: false);
                          final b2c = filtered[index];
                          // Map minimal b2c -> b2b card props for reuse
                          final faux = MyOrderB2B(
                            id: b2c.id,
                            createdAt: b2c.expectedDelivery,
                            totalProducts: b2c.totalProducts,
                            customerData: [
                              CustomerDatum(
                                email: b2c.customerData?.email,
                                customerName: '',
                                phoneNumber: b2c.customerData?.mobileNumber,
                              )
                            ],
                            quickOrderStatus: QuickOrderStatus(
                              orderNumber: b2c.orderNumber,
                              status: true,
                              orderStatus: b2c.orderStatus,
                              percentage: 0,
                            ),
                          );
                          return MyOrderCardWidget(
                            item: faux,
                            detailsType: 'b2c',
                          );
                        },
                      )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
