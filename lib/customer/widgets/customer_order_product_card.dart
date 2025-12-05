// ignore_for_file: must_be_immutable, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/customer/mock_data/mock_data.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/my_order_screens/widget/order_Status_stepper.dart';

class CustomerOrderProductCard extends HookWidget {
  CustomerOrderProductCard({
    required this.currentindex,
    this.products = const [],
    this.readyMade = const [],
    this.accesories = const [],
    this.orderDate,
    this.orderId,
    this.orderStatus = const [],
    this.deliveryDate,
    this.customerName,
    this.hideEdit = false,
    this.onStatusChange,
    this.billData,
    this.status,
    this.obj,
  });

  final int currentindex;
  final List<Product> products;
  final List<ReadyMadetProducts> readyMade;
  final List<Accessory> accesories;
  final String? orderDate;
  final String? orderId;
  final List<int>? orderStatus;
  final String? deliveryDate;
  final String? customerName;
  final bool hideEdit;
  final Function(int index, int step)? onStatusChange;
  final BillingDatum? billData;
  final QuickOrderStatus? status;
  final OfflineCustomer? obj;

  @override
  Widget build(BuildContext context) {
    var _orderStatus = useState<List<int>>([]);

    String assignyName(String type, String productID) {
      if (status != null &&
          status!.aligned != null &&
          status!.aligned!.isNotEmpty) {
        switch (type) {
          case 'cutter':
            return status!.cutterStatus != null &&
                    status!.cutterStatus!.isNotEmpty
                ? status!.cutterStatus!
                        .where((e) => e.productId == productID)
                        .firstOrNull
                        ?.workerName ??
                    '...'
                : '...';
          case 'mastertailor':
            return status!.masterStatus != null &&
                    status!.masterStatus!.isNotEmpty
                ? (status!.masterStatus!
                        .where((e) => e.productId == productID)
                        .firstOrNull
                        ?.workerName ??
                    '...')
                : '...';
          case 'stiching':
            return status!.stichingStatus != null &&
                    status!.stichingStatus!.isNotEmpty
                ? status!.stichingStatus!
                        .where((e) => e.productId == productID)
                        .firstOrNull
                        ?.workerName ??
                    '...'
                : '...';
          case 'qc':
            return status!.qcStatus != null && status!.qcStatus!.isNotEmpty
                ? status!.qcStatus!
                        .where((e) => e.productId == productID)
                        .firstOrNull
                        ?.workerName ??
                    '...'
                : '...';
          case 'delivery':
            return status!.deliveryStatus != null &&
                    status!.deliveryStatus!.isNotEmpty
                ? status!.deliveryStatus!
                        .where((e) => e.productId == productID)
                        .firstOrNull
                        ?.workerName ??
                    '...'
                : '...';
          default:
            return '...';
        }
      } else {
        return '...';
      }
    }

    int currentStatus(String productId, int pIndex) {
      int _status =
          _orderStatus.value.isEmpty ? -1 : _orderStatus.value[pIndex];
      if (status != null &&
          status!.cutterStatus != null &&
          status!.cutterStatus!.isNotEmpty &&
          status!.cutterStatus!
                  .where((e) => e.productId == productId)
                  .firstOrNull
                  ?.status ==
              'Completed') {
        _status++;
      }
      if (status != null &&
          status!.masterStatus != null &&
          status!.masterStatus!.isNotEmpty &&
          status!.masterStatus!
                  .where((e) => e.productId == productId)
                  .firstOrNull
                  ?.status ==
              'Completed') {
        _status++;
      }
      if (status != null &&
          status!.stichingStatus != null &&
          status!.stichingStatus!.isNotEmpty &&
          status!.stichingStatus!
                  .where((e) => e.productId == productId)
                  .firstOrNull
                  ?.status ==
              'Completed') {
        _status++;
      }
      if (status != null &&
          status!.qcStatus != null &&
          status!.qcStatus!.isNotEmpty &&
          status!.qcStatus!
                  .where((e) => e.productId == productId)
                  .firstOrNull
                  ?.status ==
              'Completed') {
        _status++;
      }
      if (status != null &&
          status!.deliveryStatus != null &&
          status!.deliveryStatus!.isNotEmpty &&
          status!.deliveryStatus!
                  .where((e) => e.productId == productId)
                  .firstOrNull
                  ?.status ==
              'Completed') {
        _status++;
      }

      return _status;
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _orderStatus.value = orderStatus ?? [];
      });
      return () {};
    }, [orderStatus]);

    return HookBuilder(builder: (context) {
      return Container(
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            products.isNotEmpty
                ? AnimatedList(
                    initialItemCount: products.length,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, i, animation) {
                      return SizeTransition(
                        axis: Axis.vertical,
                        sizeFactor: animation,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 18.h),
                          margin: EdgeInsets.only(bottom: 20.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Color.fromARGB(246, 201, 3, 208),
                                width: 0.5.w),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableImage(
                                    reusableImageType:
                                        ReusableImageType.Network,
                                    imageUrl: (products[i].fabricImage !=
                                                null &&
                                            products[i].fabricImage != 'null')
                                        ? (products[i].fabricImage ??
                                            products[i].customerOwnFabricImage)
                                        : (products[i].customerOwnFabricImage ??
                                            ''),
                                    height: 99.h,
                                    width: 99.w,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Color(0xffffab07),
                                              borderRadius:
                                                  BorderRadius.circular(10.w)),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.w, vertical: 4.h),
                                          child: ReusableText(
                                            textAlign: TextAlign.center,
                                            text: products[i].name,
                                            fontSize:
                                                products[i].name!.length > 8
                                                    ? 12.sp
                                                    : 13.sp,
                                            color: Colors.white,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 9.h,
                                        ),
                                        ReusableText(
                                          textAlign: TextAlign.center,
                                          text: 'P ID: $orderId/${i + 1}',
                                          color: AppColor.black,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          textDecoration:
                                              TextDecoration.underline,
                                          decorationColor: Color(0xff000000),
                                          decorationStyle:
                                              TextDecorationStyle.solid,
                                          decorationThickness: 1.5.w,
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        ReusableText(
                                          text:
                                              'Fabric Name: ${products[i].fabricName}',
                                          fontSize: 12.sp,
                                          maxLines: 2,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        ReusableText(
                                          text:
                                              'Fabric Material: ${products[i].fabricMaterial}',
                                          fontSize: 12.sp,
                                          maxLines: 2,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: "Fabric Quantity:",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              width: 5.w,
                                            ),
                                            ReusableText(
                                              text:
                                                  "${products[i].fabricQuantity}/${products[i].quantityType}",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Order Date- ${orderDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff8C8C8C),
                                      ),
                                      ReusableText(
                                        text: "Delivery Date- ${deliveryDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffC80404),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Dash(
                                dashColor: Color(0xffCBCBCB),
                                dashLength: 4.w,
                                dashThickness: 1.h,
                                dashGap: 2.w,
                                length: 290.w,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              OrderStatusStepper(
                                key: ValueKey('myStepper'),
                                currentStep: currentStatus(products[i].id!, i),
                                stepList: [
                                  OrderStepModel(
                                      stepName: 'Order',
                                      stepAssignedto: '$customerName'),
                                  OrderStepModel(
                                      stepName: 'Cutting',
                                      stepAssignedto: assignyName(
                                          'cutter', products[i].id!)),
                                  OrderStepModel(
                                      stepName: 'Master',
                                      stepAssignedto: assignyName(
                                          'mastertailor', products[i].id!)),
                                  OrderStepModel(
                                      stepName: 'Stitching',
                                      stepAssignedto: assignyName(
                                          'stiching', products[i].id!)),
                                  OrderStepModel(
                                      stepName: 'QC',
                                      stepAssignedto:
                                          assignyName('qc', products[i].id!)),
                                  OrderStepModel(
                                      stepName: 'Delivered',
                                      stepAssignedto: assignyName(
                                          'delivery', products[i].id!)),
                                ],
                              ),
                              ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 0.h,
                                ),
                                itemCount:
                                    orderDetailsOfflineExpandedList.length,
                                itemBuilder: (context, index) {
                                  return HookBuilder(
                                    builder: (context) {
                                      final _animationController =
                                          useAnimationController(
                                              duration:
                                                  Duration(milliseconds: 300),
                                              initialValue: 0);
                                      var _isStyleCustomerDetails =
                                          useState<bool>(false);

                                      return Theme(
                                          data: Theme.of(context).copyWith(
                                              dividerColor: Colors.transparent),
                                          child: ExpansionTile(
                                            childrenPadding: EdgeInsets.zero,
                                            onExpansionChanged: (value) {
                                              _isStyleCustomerDetails.value =
                                                  !_isStyleCustomerDetails
                                                      .value;
                                              if (_isStyleCustomerDetails
                                                  .value) {
                                                _animationController.forward();
                                              } else {
                                                _animationController.reverse();
                                              }
                                            },
                                            title: ReusableText(
                                              text:
                                                  orderDetailsOfflineExpandedList[
                                                          index]
                                                      .title,
                                              fontSize: 20.sp,
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff0E0E0E),
                                              fontFamily: AppFont.poppins,
                                            ),
                                            trailing: AnimatedBuilder(
                                              animation: _animationController,
                                              builder: (context, child) =>
                                                  Transform.rotate(
                                                angle:
                                                    _animationController.value *
                                                        1.6,
                                                child: Icon(
                                                  Icons
                                                      .keyboard_arrow_right_outlined,
                                                  color: AppColor.pinkText,
                                                ),
                                              ),
                                            ),
                                            expandedCrossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              orderDetailsOfflineExpandedList[
                                                      index]
                                                  .child(
                                                      obj ?? OfflineCustomer(),
                                                      i)
                                            ],
                                          ));
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: readyMade.isNotEmpty ? 10.h : 0,
            ),
            readyMade.isNotEmpty
                ? AnimatedList(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    initialItemCount: readyMade.length,
                    itemBuilder: (context, i, animation) {
                      return SizeTransition(
                        axis: Axis.vertical,
                        sizeFactor: animation,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 18.h),
                          margin: EdgeInsets.only(bottom: 20.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Color.fromARGB(246, 201, 3, 208),
                                width: 0.5.w),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableImage(
                                    reusableImageType:
                                        ReusableImageType.Network,
                                    imageUrl: readyMade[i].productImage ??
                                        'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                    height: 99.h,
                                    width: 99.w,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Color(0xffffab07),
                                              borderRadius:
                                                  BorderRadius.circular(10.w)),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.w, vertical: 4.h),
                                          child: ReusableText(
                                            textAlign: TextAlign.center,
                                            text:
                                                "${readyMade[i].productName.toString().toTitleCase()}",
                                            maxLines: 1,
                                            fontSize: readyMade[i]
                                                        .productName!
                                                        .length >
                                                    8
                                                ? 12.sp
                                                : 13.sp,
                                            color: Colors.white,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 9.h,
                                        ),
                                        ReusableText(
                                          textAlign: TextAlign.center,
                                          text: 'P ID: $orderId/R${i + 1}',
                                          color: AppColor.black,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          textDecoration:
                                              TextDecoration.underline,
                                          decorationColor: Color(0xff000000),
                                          decorationStyle:
                                              TextDecorationStyle.solid,
                                          decorationThickness: 1.5.w,
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        ReusableText(
                                          text:
                                              'Price: ₹${readyMade[i].productPrice}',
                                          fontSize: 16.sp,
                                          maxLines: 1,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: "Size:",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              width: 5.w,
                                            ),
                                            ReusableText(
                                              text: readyMade[i].size != null
                                                  ? (readyMade[i].size!.m !=
                                                          null
                                                      ? "M : ${readyMade[i].size!.m}"
                                                      : readyMade[i].size!.l !=
                                                              null
                                                          ? "L : ${readyMade[i].size!.l}"
                                                          : readyMade[i]
                                                                      .size!
                                                                      .s !=
                                                                  null
                                                              ? "S : ${readyMade[i].size!.s}"
                                                              : readyMade[i]
                                                                          .size!
                                                                          .xl !=
                                                                      null
                                                                  ? "XL : ${readyMade[i].size!.xl}"
                                                                  : readyMade[i]
                                                                              .size!
                                                                              .xxl !=
                                                                          null
                                                                      ? "XXL : ${readyMade[i].size!.xxl}"
                                                                      : readyMade[i].size!.xs !=
                                                                              null
                                                                          ? "XS : ${readyMade[i].size!.xs}"
                                                                          : "M : 1")
                                                  : "M : 1",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Order Date- ${orderDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff8C8C8C),
                                      ),
                                      ReusableText(
                                        text: "Delivery Date- ${deliveryDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffC80404),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: readyMade.isNotEmpty ? 10.h : 0,
            ),
            accesories.isNotEmpty
                ? AnimatedList(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    initialItemCount: accesories.length,
                    itemBuilder: (context, i, animation) {
                      return SizeTransition(
                        axis: Axis.vertical,
                        sizeFactor: animation,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 18.h),
                          margin: EdgeInsets.only(bottom: 20.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Color.fromARGB(246, 201, 3, 208),
                                width: 0.5.w),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableImage(
                                    reusableImageType:
                                        ReusableImageType.Network,
                                    imageUrl: accesories[i].accessoriesImage ??
                                        'https://lovoj.s3.amazonaws.com/uploads/profileImage/1698497292870.png',
                                    height: 99.h,
                                    width: 99.w,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              color: Color(0xffffab07),
                                              borderRadius:
                                                  BorderRadius.circular(10.w)),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.w, vertical: 4.h),
                                          child: ReusableText(
                                            textAlign: TextAlign.center,
                                            text:
                                                "${accesories[i].accessoriesName.toString().toTitleCase()}",
                                            fontSize: accesories[i]
                                                        .accessoriesName!
                                                        .length >
                                                    8
                                                ? 12.sp
                                                : 13.sp,
                                            maxLines: 1,
                                            color: Colors.white,
                                            fontFamily: AppFont.poppins,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 9.h,
                                        ),
                                        ReusableText(
                                          textAlign: TextAlign.center,
                                          text: 'P ID: $orderId/A${i + 1}',
                                          color: AppColor.black,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          textDecoration:
                                              TextDecoration.underline,
                                          decorationColor: Color(0xff000000),
                                          decorationStyle:
                                              TextDecorationStyle.solid,
                                          decorationThickness: 1.5.w,
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        ReusableText(
                                          text:
                                              'Price: ₹${accesories[i].accessoriesPrice}',
                                          fontSize: 16.sp,
                                          maxLines: 1,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            ReusableText(
                                              text: "Quantity:",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              width: 5.w,
                                            ),
                                            ReusableText(
                                              text: "${accesories[i].quantity}",
                                              maxLines: 1,
                                              fontSize: 12.sp,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "Order Date- ${orderDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff8C8C8C),
                                      ),
                                      ReusableText(
                                        text: "Delivery Date- ${deliveryDate}",
                                        fontFamily: AppFont.poppins,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xffC80404),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 30.h,
            ),
          ],
        ),
      );
    });
  }
}
