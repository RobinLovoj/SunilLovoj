import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/dashbord/bloc/dashboard_bloc.dart';
import 'package:lovoj/dashbord/bloc/dashboard_event.dart';
import 'package:lovoj/dashbord/bloc/dashboard_state.dart';
import 'package:lovoj/dashbord/mock_data/dashboard_ui_list_modal.dart';
import 'package:lovoj/dashbord/widgets/recent_order_table.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DashboardPage extends HookWidget {
  DashboardPage({super.key, this.showCalendar = true});
  final bool showCalendar;

  @override
  Widget build(BuildContext context) {
    final offlineOrderList = useState<List<OfflineCustomer>>([]);
    final onlineOrderList = useState<List<B2COrder>>([]);
    final globalDataCubit = context.read<GlobalDataCubit>();
    final dashboardBloc = context.read<DashboardBloc>();
    final tablet = useListenable(isTablet);

    // Memoized status text getter
    final getStatusText = useMemoized(() {
      return (String type, String orderType, QuickOrderStatus? quickOrderStatus, int productLength) {
        if (type.toLowerCase() == 'incomplete') return 'Incomplete';

        final isQCDone = quickOrderStatus != null &&
            quickOrderStatus.qcStatus != null &&
            quickOrderStatus.qcStatus!.where((e) => e.status == 'Completed').length == productLength &&
            quickOrderStatus.deliveryStatus != null &&
            quickOrderStatus.deliveryStatus!.where((e) => e.status == 'Completed').length != productLength;

        final isDelivered = quickOrderStatus != null &&
            quickOrderStatus.deliveryStatus != null &&
            quickOrderStatus.deliveryStatus!.where((e) => e.status == 'Completed').length == productLength;

        if (type.toLowerCase() == 'completed' || type.toLowerCase() == 'null') {
          if (quickOrderStatus?.status == false) return 'Incomplete';
          if (isQCDone) return 'QC Done';
          if (isDelivered) return 'Delivered';
          return 'In-Progress';
        }

        return orderType == "Online"
            ? (isQCDone ? 'QC Done' : (isDelivered ? 'Delivered' : 'In-Progress'))
            : 'In-Progress';
      };
    }, []);

    // Memoized header color getter
    final getHeaderColor = useMemoized(() {
      return (String type, String orderType, QuickOrderStatus? quickOrderStatus, int productLength) {
        if (type.toLowerCase() == 'incomplete') return const Color(0xff74bb44);

        final isQCDone = quickOrderStatus != null &&
            quickOrderStatus.qcStatus != null &&
            quickOrderStatus.qcStatus!.where((e) => e.status == 'Completed').length == productLength &&
            quickOrderStatus.deliveryStatus != null &&
            quickOrderStatus.deliveryStatus!.where((e) => e.status == 'Completed').length != productLength;

        final isDelivered = quickOrderStatus != null &&
            quickOrderStatus.deliveryStatus != null &&
            quickOrderStatus.deliveryStatus!.where((e) => e.status == 'Completed').length == productLength;

        if (type.toLowerCase() == 'completed' || type.toLowerCase() == 'null') {
          if (quickOrderStatus?.status == false) return AppColor.pinkButton;
          if (isQCDone) return AppColor.pinkButton;
          if (isDelivered) return const Color(0xff009F10);
          return const Color(0xffF6F6F9);
        }

        return orderType == "Online"
            ? (isQCDone ? AppColor.pinkButton : (isDelivered ? const Color(0xff009F10) : const Color(0xffF6F6F9)))
            : AppColor.pinkButton;
      };
    }, []);

    // Memoized key value getter
    final getKeyValue = useMemoized(() {
      return (String key, DashBoardGetDataState state) {
        switch (key) {
          case 'customers':
            return (state.totalCusotmers ?? 'NA').toString();
          case 'orders':
            return (state.totalOrders ?? 'NA').toString();
          case 'sales':
          case 'expenses':
          default:
            return '0';
        }
      };
    }, []);

    // Filter functions memoized
    final shouldShowOfflineOrder = useCallback((OfflineCustomer item) {
      return item.quickOrderStatus != null;
    }, []);

    final shouldShowOnlineOrder = useCallback((B2COrder item) {
      return item.products?.isNotEmpty == true && item.customerData != null;
    }, []);

    // Memoized online order converter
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
            customerName: item.addressData?.fullName?.isNotEmpty == true
                ? item.addressData?.fullName
                : item.customerData?.name ?? 'NA',
            email: item.addressData?.email?.isNotEmpty == true
                ? item.addressData?.email
                : item.customerData?.email ?? 'NA',
            phoneNumber: item.addressData?.mobileNumber?.isNotEmpty == true
                ? item.addressData?.mobileNumber
                : item.customerData?.mobileNumber ?? 'NA',
          )
        ],
        productData: [
          ProductDatum(
            product: item.products!
                .map((p) => Product(
                      categories: p.styles
                          ?.map((c) => Category(
                              id: c.id,
                              name: c.name,
                              styles: [Style(id: c.id, styleImage: c.image, styleName: c.type, styleType: c.type)]))
                          .toList(),
                      fabDashNumber: p.productData?.fabricData?.fabDashNumber ?? '',
                      fabricImage: p.productData?.fabricData?.fabImage ?? '',
                      fabricMaterial: p.productData?.fabricData?.fabricMaterial?.firstOrNull ?? '',
                      fabricQuantity: p.productData?.fabricQuantity ?? 0,
                      fabricName: p.productData?.fabricData?.fabName ?? '',
                      id: p.productData?.id,
                      name: p.productData?.category ?? '',
                      quantityType: p.productData?.unit,
                    ))
                .toList(),
          ),
        ],
        specialInstructionData: [
          Datum(
            products: item.products!
                .map((p) => MeasurementDatumProduct(
                      productId: p.productData?.id,
                      name: p.productData?.category,
                      specialInstructions: p.specialInstructions
                          ?.map((sp) => SpecialInstruction(
                                id: sp.id,
                                instructionHandNotes: sp.handNotes,
                                instructionNotes: sp.notes,
                                instructionPhoto: sp.photo,
                                instructionVoice: sp.voice,
                              ))
                          .toList(),
                    ))
                .toList(),
          ),
        ],
        contrastData: item.products!
            .map((p) => ContrastDatum(
                  productId: p.productData?.id,
                  onlineContrasts: p.contrasts?.toList() ?? [],
                ))
            .toList(),
        measurementData: [
          Datum(
            products: item.products!
                .map((p) => MeasurementDatumProduct(
                      productId: p.productData?.id,
                      name: p.productData?.category,
                      mesurments: p.measurements
                          ?.map((m) => Mesurment(
                                alt1: m.alt1,
                                alt2: m.alt2,
                                mesurmentImage: m.imageUrl,
                                mesurmentName: m.type,
                                size: m.value,
                                id: m.id,
                              ))
                          .toList(),
                    ))
                .toList(),
          ),
        ],
      );
    }, []);

    // Initial data fetch
    useEffect(() {
      final storeId = globalDataCubit.loginModel?.user?.storeId;
      if (storeId != null) {
        dashboardBloc.add(GetDashboardDataEvent(storeId: storeId));
      }
      return null;
    }, [globalDataCubit, dashboardBloc]);

    return Scaffold(
      body: BlocConsumer<DashboardBloc, DashboardState>(listener: (context, state) {
        if (state is DashBoardGetDataState) {
          offlineOrderList.value = state.myOrders?.offlineCustomers ?? [];
          onlineOrderList.value = state.myOrders?.onlineCustomers ?? [];
        }
      }, builder: (context, state) {
        if (state is DashboardLoadingState) {
          return Center(child: ReusableCircularProgress.dotProgressIndicator());
        }

        if (state is DashBoardGetDataState) {
          final validOfflineOrders = offlineOrderList.value.where(shouldShowOfflineOrder).toList();
          final validOnlineOrders = onlineOrderList.value.where(shouldShowOnlineOrder).toList();

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
              child: Column(
                children: [
                  _buildDashboardCards(state, getKeyValue, tablet.value),
                  SizedBox(height: 40.h),
                  if (validOnlineOrders.isEmpty && validOfflineOrders.isEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 10.h,
                      children: [
                        ReusableText(text: 'No Orders Yet'),
                      ],
                    ),
                  if (validOnlineOrders.isNotEmpty || validOfflineOrders.isNotEmpty)
                    _buildRecentOrdersSection(
                      context,
                      offlineOrderList.value,
                      onlineOrderList.value,
                      shouldShowOfflineOrder,
                      shouldShowOnlineOrder,
                      convertOnlineOrder,
                      getStatusText,
                      getHeaderColor,
                      tablet.value,
                    ),
                  SizedBox(
                    height: 40.h,
                  )
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      }),
    );
  }

  Widget _buildDashboardCards(
      DashBoardGetDataState state, String Function(String, DashBoardGetDataState) getKeyValue, bool isTablet) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: 4,
      itemBuilder: (context, index) {
        final item = dashBoardUiList[index];
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withAlpha(51), width: 1),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                spreadRadius: 44,
                blurRadius: 20,
                offset: Offset(0, 1),
                color: Color.fromARGB(10, 225, 98, 98),
              ),
            ],
          ),
          height: isTablet ? 147.h : 143.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.all(16.w),
                child: SizedBox(
                  width: isTablet ? 300.w : 200.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            item.image.toString(),
                            width: isTablet ? 24.w : 20.w,
                            height: isTablet ? 24.w : 20.w,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(width: 5.sp),
                          ReusableText(
                            text: item.title,
                            fontSize: isTablet ? 18.sp : 16.sp,
                            fontFamily: AppFont.manrope,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          if (item.key != 'customers' && item.key != 'orders')
                            Icon(
                              Icons.currency_rupee,
                              size: isTablet ? 28.sp : 24.sp,
                              color: const Color(0xffF603CF),
                            ),
                          SizedBox(width: 5.w),
                          ReusableText(
                            text: getKeyValue(item.key, state),
                            fontSize: isTablet ? 28.sp : 24.sp,
                            fontFamily: AppFont.manrope,
                            fontWeight: FontWeight.w700,
                          ),
                        ],
                      ),
                      SizedBox(height: 17.h),
                      if (double.parse(item.price ?? '0') > 0) ...[
                        Row(
                          children: [
                            ReusableText(
                              text: item.persantage,
                              fontSize: 12.sp,
                              fontFamily: AppFont.manrope,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff009F10),
                            ),
                            SizedBox(width: 5.w),
                            ReusableText(
                              text: AppConstData.formatIndianCurrency(double.parse(item.price ?? '0')),
                              fontSize: 12.sp,
                              fontFamily: AppFont.manrope,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.20,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: ReusableSvg(
                    imageName: SvgImages.dashboardDesignIcon,
                    onTap: () {},
                  ),
                ),
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
    );
  }

  Widget _buildRecentOrdersSection(
    BuildContext context,
    List<OfflineCustomer> offlineOrders,
    List<B2COrder> onlineOrders,
    bool Function(OfflineCustomer) shouldShowOfflineOrder,
    bool Function(B2COrder) shouldShowOnlineOrder,
    OfflineCustomer Function(B2COrder) convertOnlineOrder,
    String Function(String, String, QuickOrderStatus?, int) getStatusText,
    Color Function(String, String, QuickOrderStatus?, int) getHeaderColor,
    bool isTablet,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: "Recent Orders",
              fontSize: isTablet ? 18.sp : 14.sp,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
            ),
            GestureDetector(
              onTap: () => context.read<DrawerCubit>().changepageCubit(6),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                child: ReusableText(
                  text: "View All",
                  fontSize: isTablet ? 18.sp : 14.sp,
                  color: AppColor.pinkButton,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Container(
          decoration: BoxDecoration(
            color: AppColor.white,
            border: Border.all(color: Colors.grey.withAlpha(51), width: 1),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                spreadRadius: 40,
                blurRadius: 15,
                offset: Offset(0, 1),
                color: Color.fromARGB(10, 225, 98, 98),
              ),
            ],
          ),
          child: _buildRecentOrderTable(
            offlineOrders,
            onlineOrders,
            shouldShowOfflineOrder,
            shouldShowOnlineOrder,
            convertOnlineOrder,
            getStatusText,
            getHeaderColor,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentOrderTable(
    List<OfflineCustomer> offlineOrders,
    List<B2COrder> onlineOrders,
    bool Function(OfflineCustomer) shouldShowOfflineOrder,
    bool Function(B2COrder) shouldShowOnlineOrder,
    OfflineCustomer Function(B2COrder) convertOnlineOrder,
    String Function(String, String, QuickOrderStatus?, int) getStatusText,
    Color Function(String, String, QuickOrderStatus?, int) getHeaderColor,
  ) {
    final validOfflineOrders = offlineOrders.where(shouldShowOfflineOrder).toList();
    final validOnlineOrders = onlineOrders.where(shouldShowOnlineOrder).toList();

    final recentOrders = [
      ...validOfflineOrders.map((e) => _createRecentOrderDetails(e, getStatusText, getHeaderColor)),
      ...validOnlineOrders.map((e) => _createRecentOrderDetails(convertOnlineOrder(e), getStatusText, getHeaderColor)),
    ];

    return RecentOrderTable(recentOrderDetails: recentOrders);
  }

  RecentOrderDetails _createRecentOrderDetails(
    OfflineCustomer e,
    String Function(String, String, QuickOrderStatus?, int) getStatusText,
    Color Function(String, String, QuickOrderStatus?, int) getHeaderColor,
  ) {
    final productCount = (e.productData?.isNotEmpty == true && e.productData![0].product?.isNotEmpty == true
            ? e.productData![0].product!.length
            : 0) +
        (e.producAltreationtData?.isNotEmpty == true && e.producAltreationtData![0].alteration?.isNotEmpty == true
            ? e.producAltreationtData![0].alteration!.length.toInt()
            : 0);

    final billingData = e.billingData?.isNotEmpty == true ? e.billingData![0] : null;
    final customerData = e.customerData?.isNotEmpty == true ? e.customerData![0] : null;
    final billingCustomer =
        billingData?.customersSection?.isNotEmpty == true ? billingData!.customersSection![0] : null;

    return RecentOrderDetails(
      orderId: e.quickOrderStatus?.orderNumber ?? 'NA',
      customerName: billingCustomer?.customerName ?? customerData?.customerName ?? 'NA',
      totalAmount: billingData != null && billingData.coastSection?.isNotEmpty == true
          ? (billingData.coastSection![0].totalAmount ?? "0")
          : "0",
      emailId: billingCustomer?.email ?? customerData?.email ?? 'NA',
      status: getStatusText(
        e.quickOrderStatus?.markedStatus ?? 'Completed',
        'Online',
        e.quickOrderStatus,
        productCount,
      ),
      color: getHeaderColor(
        e.quickOrderStatus?.markedStatus ?? 'Completed',
        'Online',
        e.quickOrderStatus,
        productCount,
      ),
      date: DateFormat('dd-MM-yyyy').format(billingData?.createdAt ?? DateTime.now()),
    );
  }
}
