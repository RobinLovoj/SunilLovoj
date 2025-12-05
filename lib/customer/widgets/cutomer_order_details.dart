import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/url_launcher/app_urls_sender.dart';
import 'package:lovoj/my_order_screens/mock_data/order_methods.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_product_card_details.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerOrderDetails extends HookWidget {
  const CustomerOrderDetails({
    super.key,
    required this.item,
    required this.index,
    this.orderType = "Offline",
    this.subheaderTextColor,
    this.onDelete,
    required this.isDelete,
  });

  final OfflineCustomer item;
  final int index;
  final Color? subheaderTextColor;
  final VoidCallback? onDelete;
  final String orderType;
  final bool isDelete;

  @override
  Widget build(BuildContext context) {
    var _isExpanded = useState<bool>(false);
    var _orderStatus = useState<List<int>>([]);
    final orderMethods = useMemoized<OrderMethods>(() => OrderMethods(
          context,
          item: item,
          isDelete: isDelete,
          orderType: orderType,
          orderStatus: _orderStatus,
          onDeliveryChange: () {},
        ));

    useEffect(() {
      if (item.productData != null &&
          item.productData!.isNotEmpty &&
          item.productData![0].product != null &&
          item.productData![0].product!.isNotEmpty) {
        _orderStatus.value = List.generate((item.productData![0].product!.length), (index) {
          return (item.quickOrderStatus!.markedStatus.toString().toLowerCase() == "incomplete" ||
                  (item.quickOrderStatus?.status ?? false) == false)
              ? -1
              : 0;
        });
      }

      return () {};
    }, []);

    return Container(
      width: double.maxFinite,
      child: Stack(
        children: [
          Container(
            width: double.maxFinite,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    _isExpanded.value = !_isExpanded.value;
                    _isExpanded.notifyListeners();
                  },
                  child: Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(
                      left: 10.w,
                      right: 10.w,
                      top: 10.h,
                    ),
                    padding: EdgeInsets.only(
                      left: 18.w,
                      right: 18.w,
                      top: 22.h,
                      bottom: 10.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15.r),
                        topRight: Radius.circular(15.r),
                        bottomLeft: Radius.zero,
                        bottomRight: Radius.zero,
                      ),
                      color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "Order Id: ${item.quickOrderStatus!.orderNumber ?? "??"}",
                              fontFamily: AppFont.poppins,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                            ),
                            ReusableText(
                              text: item.customerData != null && item.customerData!.isNotEmpty
                                  ? item.customerData![0].customerName
                                  : item.billingData != null &&
                                          item.billingData!.isNotEmpty &&
                                          item.billingData![0].customersSection != null &&
                                          item.billingData![0].customersSection!.isNotEmpty
                                      ? item.billingData![0].customersSection![0].customerName
                                      : 'NA',
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            ReusableText(
                              text:
                                  '${item.billingData != null && item.billingData!.isNotEmpty ? DateFormat('dd-MM-yyyy').format(item.billingData![0].createdAt!) : DateFormat('dd-MM-yyyy').format(DateTime.now())}',
                              color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                            ),
                            Row(
                              children: [
                                (item.billingData != null &&
                                        item.billingData!.isNotEmpty &&
                                        item.billingData![0].customersSection![0].urgentOrder == true)
                                    ? Container(
                                        width: 15.w,
                                        child: Icon(
                                          MaterialCommunityIcons.truck,
                                          color: Colors.red,
                                          size: 16.sp,
                                        ),
                                      )
                                    : SizedBox.shrink(),
                                SizedBox(
                                  width: (item.billingData != null &&
                                          item.billingData!.isNotEmpty &&
                                          item.billingData![0].customersSection![0].urgentOrder == true)
                                      ? 10.w
                                      : 0,
                                ),
                                ReusableText(
                                  text: orderMethods.getStausText(item.quickOrderStatus!.markedStatus),
                                  color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Dash(
                    dashColor: Color(0xffCBCBCB),
                    dashLength: 4.w,
                    dashThickness: 1.h,
                    dashGap: 2.w,
                    length: 340.w,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15.r),
                    bottomRight: Radius.circular(15.r),
                    topLeft: Radius.zero,
                    topRight: Radius.zero,
                  ),
                  child: Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(
                      left: 10.w,
                      right: 10.w,
                      bottom: 10.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.zero,
                        topRight: Radius.zero,
                        bottomLeft: Radius.circular(15.r),
                        bottomRight: Radius.circular(15.r),
                      ),
                      color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.only(
                            left: 18.w,
                            right: 18.w,
                            top: 10.h,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  AppUrlsSender().sendMail(mailTO: item.customerData![0].email!);
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.email,
                                      color: orderMethods.getIndicatorColor(item.quickOrderStatus!.markedStatus),
                                      size: 20,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Container(
                                      width: 150.w,
                                      child: ReusableText(
                                        text: item.customerData != null && item.customerData!.isNotEmpty
                                            ? item.customerData![0].email
                                            : item.billingData != null &&
                                                    item.billingData!.isNotEmpty &&
                                                    item.billingData![0].customersSection != null &&
                                                    item.billingData![0].customersSection!.isNotEmpty
                                                ? item.billingData![0].customersSection![0].email
                                                : 'NA',
                                        color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final Uri smsLaunchUri = Uri(
                                    scheme: 'tel',
                                    path: item.customerData != null && item.customerData!.isNotEmpty
                                        ? item.customerData![0].phoneNumber
                                        : item.billingData != null &&
                                                item.billingData!.isNotEmpty &&
                                                item.billingData![0].customersSection != null &&
                                                item.billingData![0].customersSection!.isNotEmpty
                                            ? item.billingData![0].customersSection![0].phoneNumber
                                            : 'NA',
                                    queryParameters: <String, String>{
                                      'body': Uri.encodeComponent('Hi There I have Query For You'),
                                    },
                                  );
                                  if (await canLaunchUrl(smsLaunchUri)) {
                                    launchUrl(smsLaunchUri);
                                  }
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.call,
                                      color: orderMethods.getIndicatorColor(item.quickOrderStatus!.markedStatus),
                                      size: 20,
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    ReusableText(
                                      text: item.customerData != null && item.customerData!.isNotEmpty
                                          ? item.customerData![0].phoneNumber
                                          : item.billingData != null &&
                                                  item.billingData!.isNotEmpty &&
                                                  item.billingData![0].customersSection != null &&
                                                  item.billingData![0].customersSection!.isNotEmpty
                                              ? item.billingData![0].customersSection![0].phoneNumber
                                              : 'NA',
                                      color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(18.r),
                            bottomRight: Radius.circular(18.r),
                            topLeft: Radius.zero,
                            topRight: Radius.zero,
                          ),
                          child: Container(
                            width: double.maxFinite,
                            padding: EdgeInsets.only(
                              left: 18.w,
                              right: 18.w,
                              top: 10.h,
                              bottom: _isExpanded.value ? 55.h : 25.h,
                            ),
                            decoration: BoxDecoration(
                              color: _isExpanded.value ? Color(0xffF6F6F9) : Colors.transparent,
                              borderRadius: BorderRadius.zero,
                              border: _isExpanded.value
                                  ? Border(
                                      top: BorderSide(
                                        width: 0.w,
                                        color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                                        style: BorderStyle.solid,
                                      ),
                                      left: BorderSide(
                                        width: 1.w,
                                        color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                                        style: BorderStyle.solid,
                                      ),
                                      right: BorderSide(
                                        width: 1.w,
                                        color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                                        style: BorderStyle.solid,
                                      ),
                                      bottom: BorderSide(
                                        width: 1.w,
                                        color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                                        style: BorderStyle.solid,
                                      ),
                                    )
                                  : null,
                            ),
                            child: AnimatedBuilder(
                              animation: _isExpanded,
                              child: _isExpanded.value
                                  ? Column(
                                      children: [
                                        ((item.productData != null &&
                                                    item.productData!.isNotEmpty &&
                                                    item.productData![0].product != null &&
                                                    item.productData![0].product!.isNotEmpty) ||
                                                (item.readymadeProductData != null &&
                                                    item.readymadeProductData!.isNotEmpty &&
                                                    item.readymadeProductData![0].products != null &&
                                                    item.readymadeProductData![0].products!.isNotEmpty) ||
                                                (item.readymadeAccessoriesData != null &&
                                                    item.readymadeAccessoriesData!.isNotEmpty &&
                                                    item.readymadeAccessoriesData![0].accessories != null &&
                                                    item.readymadeAccessoriesData![0].accessories!.isNotEmpty))
                                            ? MyOrderProductCard(
                                                orderType: orderType,
                                                index: index,
                                                status: item.quickOrderStatus,
                                                orderId: item.quickOrderStatus!.orderNumber.toString(),
                                                orderDate: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? DateFormat('dd-MM-yyyy').format(item.billingData![0].createdAt!)
                                                    : DateFormat('dd-MM-yyyy').format(DateTime.now()),
                                                deliveryDate: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? DateFormat('dd-MM-yyyy')
                                                        .format(item.billingData![0].coastSection![0].deliveryDate!)
                                                    : DateFormat('dd-MM-yyyy')
                                                        .format(DateTime.now().add(Duration(days: 10))),
                                                products: item.productData != null &&
                                                        item.productData!.isNotEmpty &&
                                                        item.productData![0].product!.isNotEmpty &&
                                                        item.productData![0].product!.isNotEmpty
                                                    ? item.productData![0].product!
                                                    : [],
                                                readyMade: item.readymadeProductData != null &&
                                                        item.readymadeProductData!.isNotEmpty &&
                                                        item.readymadeProductData![0].products != null &&
                                                        item.readymadeProductData![0].products!.isNotEmpty
                                                    ? item.readymadeProductData![0].products!
                                                        .map((e) => ReadyMadetProducts.fromJson(e.toJson()))
                                                        .toList()
                                                    : [],
                                                accesories: item.readymadeAccessoriesData != null &&
                                                        item.readymadeAccessoriesData!.isNotEmpty &&
                                                        item.readymadeAccessoriesData![0].accessories != null &&
                                                        item.readymadeAccessoriesData![0].accessories!.isNotEmpty
                                                    ? item.readymadeAccessoriesData![0].accessories!
                                                        .map((e) => Accessory.fromJson(e.toJson()))
                                                        .toList()
                                                    : [],
                                                customerName: item.customerData != null && item.customerData!.isNotEmpty
                                                    ? item.customerData![0].customerName
                                                    : item.billingData != null &&
                                                            item.billingData!.isNotEmpty &&
                                                            item.billingData![0].customersSection != null &&
                                                            item.billingData![0].customersSection!.isNotEmpty
                                                        ? item.billingData![0].customersSection![0].customerName
                                                        : 'NA',
                                                orderStatus: _orderStatus.value,
                                                billData: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? item.billingData![0]
                                                    : BillingDatum(),
                                                hideEdit: true,
                                                measurments:
                                                    item.measurementData != null && item.measurementData!.isNotEmpty
                                                        ? (item.measurementData ?? [])
                                                        : [],
                                                specialInstruction: item.specialInstructionData != null &&
                                                        item.specialInstructionData!.isNotEmpty
                                                    ? (item.specialInstructionData ?? [])
                                                    : [],
                                                contrast: [],
                                              )
                                            : SizedBox.shrink(),
                                      ],
                                    )
                                  : null,
                              builder: (context, child) {
                                return child ?? SizedBox.shrink();
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 2,
            child: Container(
              width: 30.w,
              height: 30.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
              ),
              child: orderType == "Offline"
                  ? Icon(
                      Foundation.home,
                      color: orderMethods.getIndicatorColor(item.quickOrderStatus!.markedStatus),
                      size: 18.sp,
                    )
                  : Icon(
                      MaterialIcons.language,
                      color: orderMethods.getIndicatorColor(item.quickOrderStatus!.markedStatus),
                      size: 18.sp,
                    ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: (MediaQuery.sizeOf(context).width - 20.w) / 2,
            child: AnimatedBuilder(
              animation: _isExpanded,
              builder: (context, child) => GestureDetector(
                onTap: () {
                  _isExpanded.value = !_isExpanded.value;
                  _isExpanded.notifyListeners();
                },
                child: Column(
                  children: [
                    _isExpanded.value
                        ? ReusableText(
                            text: "View less",
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          )
                        : SizedBox.shrink(),
                    SizedBox(
                      height: _isExpanded.value ? 10.h : 0,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            width: 1.w, color: orderMethods.getArrowColor(item.quickOrderStatus!.markedStatus)),
                        color: Color(0xffF6F6F9),
                      ),
                      child: Center(
                        child: Transform.rotate(
                          angle: !_isExpanded.value ? 0 : math.pi,
                          child: Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: orderMethods.getArrowColor(item.quickOrderStatus!.markedStatus),
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
