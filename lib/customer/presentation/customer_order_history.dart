import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/customer/bloc/customer_bloc.dart';
import 'package:lovoj/customer/bloc/customer_event.dart';
import 'package:lovoj/customer/bloc/customer_state.dart';
import 'package:lovoj/customer/model/order_history_model.dart';
import 'package:lovoj/customer/widgets/customer_web_order_details.dart';
import 'package:lovoj/customer/widgets/cutomer_order_details.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/date_selector_widget.dart';

class CustomerOrderHistory extends HookWidget {
  final String? customerId;

  const CustomerOrderHistory({this.customerId, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _role = useState<String>('All Order');
    final _searchController = useTextEditingController();
    final _offlineProducts = useState<List<OfflineCustomer>>([]);
    final _onlineProducts = useState<List<OnlineCustomer>>([]);
    final selectedFromDateString = useState<String>("");
    final selectedToDateString = useState<String>("");

    // Initialize data
    useEffect(() {
      BlocProvider.of<CustomerBloc>(context)
        ..add(CustomerOrderDetailsEvent(type: 'Offline', customerId: customerId ?? ''))
        ..add(CustomerOrderDetailsEvent(type: 'Online', customerId: customerId ?? ''));
      return null;
    }, []);

    // Filter conditions
    final hasOfflineOrders =
        useMemoized(() => _hasValidOrdersOffline(_offlineProducts.value), [_offlineProducts.value]);
    final hasOnlineOrders = useMemoized(() => _hasValidOrdersOnline(_onlineProducts.value), [_onlineProducts.value]);
    final totalOrders = hasOfflineOrders.length + hasOnlineOrders.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Order History',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<CustomerBloc, CustomerState>(
          listener: (context, state) {
            if (state is CustomerOrderDetailsOfflineState && state.orderDetails?.customerDetails != null) {
              _offlineProducts.value = state.orderDetails!.customerDetails!
                  .map((e) => _mapOfflineCustomer(e))
                  .where((customer) => _isValidCustomer(customer))
                  .toList();
            }
            if (state is CustomerOrderDetailsOnlineState && state.orderDetails?.customerDetails != null) {
              _onlineProducts.value = state.orderDetails!.customerDetails!
                  .map((e) => _mapOnlineCustomer(e))
                  .where((customer) => _isValidCustomer(customer))
                  .toList();
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                _buildSearchAndFilters(
                  _searchController,
                  selectedFromDateString,
                  selectedToDateString,
                  _role,
                ),
                _buildOrderTypeIndicators(),
                if (totalOrders > 0) _buildTotalResults(totalOrders),
                if (state is CustomerLoadingState) const Center(child: MyOrderLoadinSkeleton()),
                if (hasOfflineOrders.isNotEmpty) _buildOfflineOrdersList(hasOfflineOrders),
                if (hasOnlineOrders.isNotEmpty) _buildOnlineOrdersList(hasOnlineOrders),
                if (hasOfflineOrders.isEmpty && hasOnlineOrders.isEmpty) _buildNoOrdersFound(),
                SizedBox(height: 40.h),
              ],
            );
          },
        ),
      ),
    );
  }

  // Helper methods for building widget sections
  Widget _buildSearchAndFilters(
    TextEditingController searchController,
    ValueNotifier<String> fromDate,
    ValueNotifier<String> toDate,
    ValueNotifier<String> role,
  ) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: ReusableSearchBox(
            searchHint: 'Search Orders',
            textController: searchController,
            onSearchTap: (_) {},
            onSearchQuery: (_) {},
          ),
        ),
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: FittedBox(
            child: ReusableSvg(
              imageName: "assets/new_svg/order_progress_indicator.svg",
            ),
          ),
        ),
        SizedBox(height: 15.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: DateSelectorWidget(
                  from: fromDate.value,
                  to: toDate.value,
                  onFromSelected: (date) => fromDate.value = date,
                  onToSelected: (date) => toDate.value = date,
                  onFromRemove: () => fromDate.value = "",
                  onToRemove: () => toDate.value = "",
                ),
              ),
              SizedBox(width: 15.w),
              Expanded(
                flex: 1,
                child: PopOverDropDown(
                  itemHeight: 55.h,
                  itemMenuWidth: 129.w,
                  items: const [
                    'All Order',
                    'In-Progress',
                    'Incomplete',
                    'Disputed',
                    'Ready to Deliver',
                    'Delivered',
                  ].map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                  selectedColor: AppColor.pinkButton,
                  selectedTextColor: Colors.white,
                  borderRadius: 16.w,
                  value: role.value,
                  onChange: (value) => role.value = value,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderTypeIndicators() {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildIndicator("Urgent", MaterialCommunityIcons.truck, Colors.red),
          _buildIndicator("Store", Foundation.home, AppColor.pinkButton),
          _buildIndicator("Website", MaterialIcons.language, AppColor.pinkButton),
        ],
      ),
    );
  }

  Widget _buildIndicator(String text, IconData icon, Color color) {
    return SizedBox(
      width: 80.w,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16.sp),
          SizedBox(width: 2.w),
          Flexible(
            child: ReusableText(
              text: text,
              fontFamily: AppFont.poppins,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalResults(int count) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ReusableText(
            text: "Total Result Found",
            fontFamily: AppFont.poppins,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          ReusableText(
            text: "$count",
            fontFamily: AppFont.poppins,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineOrdersList(List<OfflineCustomer> orders) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10.h),
      itemCount: orders.length,
      itemBuilder: (context, index) => CustomerOrderDetails(
        item: orders[index],
        index: index,
        orderType: "Offline",
        isDelete: false,
      ),
    );
  }

  Widget _buildOnlineOrdersList(List<OnlineCustomer> orders) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10.h),
      itemCount: orders.length,
      itemBuilder: (context, index) => CustomerWebOrderDetails(
        item: orders[index],
        index: index,
        orderType: "Online",
        isDelete: false,
        onDelete: null,
      ),
    );
  }

  Widget _buildNoOrdersFound() {
    return const Center(
      child: ReusableText(text: "No Order Found"),
    );
  }

  // Helper methods for data processing
  List<OfflineCustomer> _hasValidOrdersOffline(List<OfflineCustomer> orders) {
    return orders.where((item) => _isValidCustomer(item)).toList();
  }

  List<OnlineCustomer> _hasValidOrdersOnline(List<OnlineCustomer> orders) {
    return orders.where((item) => _isValidCustomer(item)).toList();
  }

  bool _isValidCustomer(dynamic customer) {
    final hasValidProductData = customer.productData?.isNotEmpty == true &&
        customer.productData![0].product?.isNotEmpty == true &&
        customer.productData![0].product![0] != null;

    final hasValidReadymadeData = customer.readymadeProductData?.isNotEmpty == true &&
        customer.readymadeProductData![0].products?.isNotEmpty == true;

    final hasValidAccessoriesData = customer.readymadeAccessoriesData?.isNotEmpty == true &&
        customer.readymadeAccessoriesData![0].accessories?.isNotEmpty == true;

    final hasValidOrderStatus =
        customer.quickOrderStatus?.orderNumber != null && customer.quickOrderStatus?.status == true;

    return hasValidOrderStatus && (hasValidProductData || hasValidReadymadeData || hasValidAccessoriesData);
  }

  OfflineCustomer _mapOfflineCustomer(CustomerOrderDetailData e) {
    return OfflineCustomer(
      billingData: e.billingData?.map((_b) => BillingDatum.fromJson(_b.toJson())).toList() ?? [],
      customerData: e.customerData?.map((_c) => CustomerDatum.fromJson(_c.toJson())).toList() ?? [],
      id: e.id,
      productData: e.productData?.map((_p) => ProductDatum.fromJson(_p.toJson())).toList() ?? [],
      readymadeAccessoriesData: null,
      readymadeProductData:
          e.readymadeProductData?.map((_p) => ReadymadeProductDatum.fromJson(_p.toJson())).toList() ?? [],
      measurementData: e.measurementData?.map((_m) => Datum.fromJson(_m.toJson())).toList(),
      specialInstructionData: e.specialInstructionData?.map((_s) => Datum.fromJson(_s.toJson())).toList(),
      contrastData: e.contrastData?.map((_c) => ContrastDatum.fromJson(_c.toJson())).toList(),
      quickOrderStatus:
          e.quickOrderStatus != null ? QuickOrderStatus.fromJson(e.quickOrderStatus!.toJson()) : QuickOrderStatus(),
    );
  }

  OnlineCustomer _mapOnlineCustomer(CustomerOrderDetailData e) {
    return OnlineCustomer(
      billingData: e.billingData?.map((_b) => BillingDatum.fromJson(_b.toJson())).toList() ?? [],
      customerData: e.customerData?.map((_c) => CustomerDatum.fromJson(_c.toJson())).toList() ?? [],
      id: e.id,
      productData: e.productData?.map((_p) => ProductDatum.fromJson(_p.toJson())).toList() ?? [],
      readymadeAccessoriesData: null,
      readymadeProductData: null,
      quickOrderStatus:
          e.quickOrderStatus != null ? QuickOrderStatus.fromJson(e.quickOrderStatus!.toJson()) : QuickOrderStatus(),
    );
  }
}
