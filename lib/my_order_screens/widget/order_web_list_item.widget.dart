// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'dart:math' as math;
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/my_order_screens/mock_data/order_methods.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/my_order_product_card_details.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/stylist/widget/cancel_edit_popup.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';

class MyWebOrderListItemWidget extends HookWidget {
  const MyWebOrderListItemWidget({
    super.key,
    required this.item,
    required this.index,
    this.orderType = "Offline",
    this.subheaderTextColor,
    this.onDelete,
    required this.isDelete,
  });

  final OnlineCustomer item;
  final int index;
  final Color? subheaderTextColor;
  final VoidCallback? onDelete;
  final String orderType;
  final bool isDelete;

  @override
  Widget build(BuildContext context) {
    var _isExpanded = useState<bool>(false);
    var _dispatched = useState<bool>(false);
    var _orderStatus = useState<List<int>>([]);
    final _animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    var _deliveryDetails = useState<bool>(false);
    final random = useMemoized<Random>(() => Random());
    final orderMethods = useMemoized<OrderMethods>(() => OrderMethods(
          context,
          item: OfflineCustomer.fromJson(item.toJson()),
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

    var smsRetriever = useMemoized(() => SmsRetrieverImpl(SmartAuth.instance));

    final defaultOtpPinTheme = PinTheme(
      width: 50.w,
      height: 50.w,
      textStyle: TextStyle(
        fontSize: 16.sp,
        color: AppColor.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey[500]!,
          width: 1.w,
        ),
        color: AppColor.pinkButton,
        borderRadius: BorderRadius.circular(6.r),
      ),
    );

    final focusedOtpPinTheme = defaultOtpPinTheme.copyWith(
        textStyle: defaultOtpPinTheme.textStyle?.copyWith(
          color: AppColor.pinkButton,
        ),
        decoration: defaultOtpPinTheme.decoration?.copyWith(
          border: Border.all(
            color: AppColor.pinkButton,
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(6.r),
          color: AppColor.white,
        ));

    final submittedOtpPinTheme = defaultOtpPinTheme.copyWith(
      decoration: defaultOtpPinTheme.decoration?.copyWith(
        color: AppColor.pinkButton,
      ),
    );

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
                              text:
                                  "Stylist: ${item.customerData != null && item.customerData!.isNotEmpty ? item.customerData![0].customerName != null ? item.customerData![0].customerName : item.billingData != null && item.billingData!.isNotEmpty ? item.billingData![0].customersSection != null && item.billingData![0].customersSection!.isNotEmpty ? item.billingData![0].customersSection![0].customerName : "??" : "??" : "??"}",
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                            ),
                          ],
                        ),
                        ReusableText(
                          text: orderMethods.getStausText(item.quickOrderStatus!.markedStatus),
                          color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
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
                      color: orderMethods.getHeaderColor(item.quickOrderStatus!.markedStatus),
                    ),
                    child: Column(
                      children: [
                        item.billingData != null && item.billingData!.isNotEmpty
                            ? Container(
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
                                      onTap: () async {
                                        final Uri smsLaunchUri = Uri(
                                          scheme: 'tel',
                                          path: '${item.billingData![0].customersSection![0].phoneNumber ?? 'NA'}',
                                          queryParameters: <String, String>{
                                            'body': Uri.encodeComponent('Example Subject & Symbols are allowed!'),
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
                                            text: item.billingData![0].customersSection![0].phoneNumber ?? 'NA',
                                            color: orderMethods.getHeaderTextColor(item.quickOrderStatus!.markedStatus),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          height: 10.h,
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
                                    : null),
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
                                                index: index,
                                                orderType: orderType,
                                                status: item.quickOrderStatus,
                                                orderId: item.quickOrderStatus!.orderNumber.toString(),
                                                orderDate: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? DateFormat('dd-MM-yyyy')
                                                        .format(item.billingData![0].createdAt ?? DateTime.now())
                                                    : DateFormat('dd-MM-yyyy').format(DateTime.now()),
                                                deliveryDate: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? DateFormat('dd-MM-yyyy').format(
                                                        item.billingData![0].coastSection![0].deliveryDate ??
                                                            DateTime.now())
                                                    : DateFormat('dd-MM-yyyy')
                                                        .format(DateTime.now().add(Duration(days: 10))),
                                                products: item.productData != null &&
                                                        item.productData!.isNotEmpty &&
                                                        item.productData![0].product != null &&
                                                        item.productData![0].product!.isNotEmpty
                                                    ? item.productData![0].product!
                                                    : [],
                                                customerName: item.customerData != null && item.customerData!.isNotEmpty
                                                    ? item.customerData![0].customerName != null
                                                        ? item.customerData![0].customerName
                                                        : item.billingData != null && item.billingData!.isNotEmpty
                                                            ? item.billingData![0].customersSection != null &&
                                                                    item.billingData![0].customersSection!.isNotEmpty
                                                                ? item.billingData![0].customersSection![0].customerName
                                                                : "??"
                                                            : "??"
                                                    : "??",
                                                orderStatus: _orderStatus.value,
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
                                                billData: item.billingData != null && item.billingData!.isNotEmpty
                                                    ? item.billingData![0]
                                                    : BillingDatum(),
                                                hideEdit:
                                                    (item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                                                            "incomplete" ||
                                                        item.quickOrderStatus!.status == false),
                                                onStatusChange: (orderStatus) {
                                                  // _orderStatus.value[stepIndex] = step;
                                                  // _orderStatus.notifyListeners();
                                                },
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
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                flex: 5,
                                                child: ReusableButton(
                                                  suffixIcon: AnimatedBuilder(
                                                      animation: _animationController,
                                                      builder: (context, child) => Transform.rotate(
                                                            angle: _animationController.value * 1.6,
                                                            child: Icon(
                                                              Icons.arrow_forward_ios_outlined,
                                                              color: AppColor.pinkButton,
                                                              size: 18.sp,
                                                            ),
                                                          )),
                                                  onPressed: () {
                                                    if ((item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                                                            "incomplete" ||
                                                        item.quickOrderStatus!.status == false)) {
                                                      if ((item.quickOrderStatus!.markedStatus
                                                                  .toString()
                                                                  .toLowerCase() ==
                                                              "incomplete" ||
                                                          item.quickOrderStatus!.status == false)) {
                                                        if (item.quickOrderStatus != null &&
                                                            item.quickOrderStatus!.orderNumber != null) {
                                                          BlocProvider.of<QuickOrderBloc>(context)
                                                              .add(QuickOrderSearchOrderEvent(
                                                            orderNumber: item.quickOrderStatus!.orderNumber.toString(),
                                                            isOrder: true,
                                                          ));
                                                          BlocProvider.of<DrawerCubit>(context).changepageCubit(5);
                                                        } else {
                                                          ReusableSnackbar(
                                                                  message: "No Order Id Found",
                                                                  isDefault: false,
                                                                  isError: true)
                                                              .showSnackMessage();
                                                        }
                                                      }
                                                    } else {
                                                      _deliveryDetails.value = !_deliveryDetails.value;
                                                      if (_deliveryDetails.value) {
                                                        _animationController.forward();
                                                      } else {
                                                        _animationController.reverse();
                                                      }
                                                    }
                                                  },
                                                  text: (item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                                                              "incomplete" ||
                                                          item.quickOrderStatus!.status == false)
                                                      ? "Complete Order"
                                                      : "Billing Details   ",
                                                  fontSize: 16.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w600,
                                                  textColor: Color(0xffF603D0),
                                                  buttonBackgroundColor: Color(0xffF6F6F9),
                                                  borderSideColor: Color(0xffF603D0),
                                                  hight: 52.h,
                                                  borderRadius: 15,
                                                ),
                                              ),
                                              SizedBox(
                                                width: (item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                                                            "incomplete" ||
                                                        item.quickOrderStatus!.status == false)
                                                    ? 10.w
                                                    : 0,
                                              ),
                                              (item.quickOrderStatus!.markedStatus.toString().toLowerCase() ==
                                                          "incomplete" ||
                                                      item.quickOrderStatus!.status == false)
                                                  ? Expanded(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          orderMethods.showpop(
                                                            productID: item.quickOrderStatus!.productID!,
                                                            customerId: item.customerData![0].id!,
                                                            callback: () {
                                                              if (onDelete != null) {
                                                                onDelete!();
                                                              }
                                                            },
                                                          );
                                                        },
                                                        child: isDelete
                                                            ? Container(
                                                                decoration: BoxDecoration(
                                                                  border:
                                                                      Border.all(width: 1.w, color: Color(0xff01DB17)),
                                                                  borderRadius: BorderRadius.circular(12.r),
                                                                ),
                                                                padding: EdgeInsets.symmetric(vertical: 13.h),
                                                                alignment: Alignment.center,
                                                                child: ReusableText(
                                                                  text: 'Re-Store',
                                                                  fontWeight: FontWeight.w600,
                                                                  color: AppColor.black,
                                                                  fontSize: 14.sp,
                                                                  fontFamily: AppFont.poppins,
                                                                ),
                                                              )
                                                            : Container(
                                                                decoration: BoxDecoration(
                                                                  border:
                                                                      Border.all(width: 1.w, color: Color(0xffCBCBCB)),
                                                                  borderRadius: BorderRadius.circular(12.r),
                                                                ),
                                                                padding: EdgeInsets.symmetric(vertical: 11.h),
                                                                alignment: Alignment.center,
                                                                child: Icon(
                                                                  Feather.trash,
                                                                  size: 24.sp,
                                                                  color: AppColor.pinkButton,
                                                                ),
                                                              ),
                                                      ),
                                                    )
                                                  : SizedBox.shrink(),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 30.h,
                                        ),
                                        _deliveryDetails.value
                                            ?
                                            // Shopping Address
                                            Column(
                                                children: [
                                                  SizedBox(
                                                    height: 15.h,
                                                  ),
                                                  // Billing Details
                                                  Container(
                                                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(16),
                                                      border: Border.all(color: AppColor.pinkButton, width: 0.5.w),
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                ReusableText(
                                                                  text: 'Billing details',
                                                                  fontWeight: FontWeight.w600,
                                                                  color: AppColor.black,
                                                                  fontSize: 16.sp,
                                                                  fontFamily: AppFont.poppins,
                                                                ),
                                                                SizedBox(
                                                                  height: 10.h,
                                                                ),
                                                                Dash(
                                                                  dashColor: Color(0xffCBCBCB),
                                                                  dashLength: 4.w,
                                                                  dashThickness: 1.h,
                                                                  dashGap: 2.w,
                                                                  length: 200.w,
                                                                ),
                                                                SizedBox(
                                                                  height: 18.h,
                                                                ),
                                                                ReusableRichText(
                                                                  richData: [
                                                                    RichTextModel(
                                                                      textColor: Colors.black,
                                                                      text: 'Total Payment : ',
                                                                      fontSize: 14.sp,
                                                                      fontWeight: FontWeight.w600,
                                                                    ),
                                                                    RichTextModel(
                                                                      text:
                                                                          '₹${item.billingData != null && item.billingData!.isNotEmpty ? item.billingData![0].coastSection![0].totalAmount : "??"}',
                                                                      textColor: Colors.black,
                                                                      fontSize: 16.sp,
                                                                      fontWeight: FontWeight.w700,
                                                                    )
                                                                  ],
                                                                ),
                                                                SizedBox(
                                                                  height: 9.h,
                                                                ),
                                                              ],
                                                            ),
                                                            _dispatched.value
                                                                ? Column(
                                                                    children: [
                                                                      Container(
                                                                        height: 46.h,
                                                                        width: 46.w,
                                                                        decoration: BoxDecoration(
                                                                          border: Border.all(
                                                                              width: 1.w, color: Color(0xffE8E6EA)),
                                                                          borderRadius: BorderRadius.circular(15),
                                                                        ),
                                                                        child: Image.asset(
                                                                          height: 33.h,
                                                                          width: 33.w,
                                                                          PngImages.pdfImg,
                                                                          alignment: Alignment.center,
                                                                          fit: BoxFit.fitHeight,
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height: 7.h,
                                                                      ),
                                                                      GestureDetector(
                                                                        onTap: () {
                                                                          final orderNumber = item.quickOrderStatus?.orderNumber?.toString() ?? 'N/A';
                                                                          final productId = item.quickOrderStatus?.productID ?? 'N/A';
                                                                          final customerName = item.customerData?.firstOrNull?.customerName ?? 'N/A';
                                                                          final customerPhone = item.customerData?.firstOrNull?.phoneNumber ?? 'N/A';
                                                                          final customerEmail = item.customerData?.firstOrNull?.email ?? 'N/A';
                                                                          
                                                                          FixedQRCodeGenerator.showFixedOrderQRDialog(
                                                                            context: context,
                                                                            orderNumber: orderNumber,
                                                                            productId: productId,
                                                                            customerName: customerName,
                                                                            orderId: orderNumber, // Use orderNumber as orderId
                                                                            customerPhone: customerPhone,
                                                                            customerEmail: customerEmail,
                                                                          );
                                                                        },
                                                                        child: Container(
                                                                          height: 46.h,
                                                                          width: 46.w,
                                                                          decoration: BoxDecoration(
                                                                            border: Border.all(
                                                                                width: 1.w, color: Color(0xffE8E6EA)),
                                                                            borderRadius: BorderRadius.circular(15),
                                                                          ),
                                                                          child: Icon(
                                                                            Icons.qr_code,
                                                                            color: AppColor.pinkButton,
                                                                            size: 18.sp,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        height: 7.h,
                                                                      ),
                                                                      Container(
                                                                        height: 46.h,
                                                                        width: 46.w,
                                                                        decoration: BoxDecoration(
                                                                          border: Border.all(
                                                                              width: 1.w, color: Color(0xffE8E6EA)),
                                                                          borderRadius: BorderRadius.circular(15),
                                                                        ),
                                                                        child: IconButton(
                                                                            onPressed: () {},
                                                                            icon: Icon(
                                                                              Icons.share_outlined,
                                                                              color: AppColor.pinkButton,
                                                                              size: 18.sp,
                                                                            )),
                                                                      ),
                                                                      SizedBox(
                                                                        height: 7.h,
                                                                      ),
                                                                    ],
                                                                  )
                                                                : SizedBox.shrink(),
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        HookBuilder(builder: (context) {
                                                          var isDispatched = useState<bool>(false);
                                                          return Column(
                                                            children: [
                                                              isDispatched.value
                                                                  ? Pinput(
                                                                      readOnly: true,
                                                                      controller: TextEditingController(
                                                                          text: random.nextIntOfDigits(6).toString()),
                                                                      defaultPinTheme: defaultOtpPinTheme,
                                                                      focusedPinTheme: focusedOtpPinTheme,
                                                                      submittedPinTheme: submittedOtpPinTheme,
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter.allow(
                                                                            RegExp(r"[0-9]")),
                                                                        TextInputFormatter.withFunction(
                                                                            (oldValue, newValue) {
                                                                          final text = newValue.text;
                                                                          return text.isEmpty
                                                                              ? newValue
                                                                              : double.tryParse(text) == null
                                                                                  ? oldValue
                                                                                  : newValue;
                                                                        }),
                                                                      ],
                                                                      length: 6,
                                                                      cursor: Container(
                                                                        width: 1.w,
                                                                        height: 25.h,
                                                                        color: AppColor.pinkButton,
                                                                      ),
                                                                      validator: (s) {
                                                                        return (s?.length ?? 0) < 6
                                                                            ? 'Incorrect Otp'
                                                                            : '';
                                                                      },
                                                                      smsRetriever: smsRetriever,
                                                                      pinputAutovalidateMode:
                                                                          PinputAutovalidateMode.onSubmit,
                                                                      showCursor: true,
                                                                      keyboardType: TextInputType.number,
                                                                      textInputAction: TextInputAction.send,
                                                                    )
                                                                  : SizedBox.shrink(),
                                                              ReusableButton(
                                                                isBoxDecoration: true,
                                                                onPressed: () {
                                                                  isDispatched.value = !isDispatched.value;
                                                                },
                                                                text: isDispatched.value ? 'Cancel' : 'Dispatch Order',
                                                                fontFamily: AppFont.poppins,
                                                                fontSize: 16.sp,
                                                                fontWeight: FontWeight.w600,
                                                              ),
                                                            ],
                                                          );
                                                        }),
                                                        SizedBox(
                                                          height: 5.h,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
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
