import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_delivery.dart';

class MyOrderEvent extends Equatable {
  const MyOrderEvent();
  @override
  List<Object?> get props => [];
}

class MyOrderGetAllOrderEvent extends MyOrderEvent {
  final int page;
  final bool isActive;

  MyOrderGetAllOrderEvent({required this.page, required this.isActive});

  MyOrderGetAllOrderEvent copyWith({
    int? page,
    bool? isActive,
  }) {
    return MyOrderGetAllOrderEvent(
      page: page ?? this.page,
      isActive: isActive ?? this.isActive,
    );
  }
}

class MyOrderOrderDetailEvent extends MyOrderEvent {
  final String orderId;
  final bool isOffline;

  MyOrderOrderDetailEvent({required this.orderId, required this.isOffline});

  MyOrderOrderDetailEvent copyWith({
    String? orderId,
    bool? isOffline,
  }) {
    return MyOrderOrderDetailEvent(
      orderId: orderId ?? this.orderId,
      isOffline: isOffline ?? this.isOffline,
    );
  }
}

class MyOrderChangeStatusEvent extends MyOrderEvent {
  final String customerId;
  final String orderType;
  final String? productID;
  final VoidCallback callback;

  MyOrderChangeStatusEvent({
    required this.customerId,
    required this.orderType,
    required this.callback,
    this.productID,
  });

  MyOrderChangeStatusEvent copyWith({
    String? customerId,
    String? orderType,
    VoidCallback? callback,
    String? productID,
  }) {
    return MyOrderChangeStatusEvent(
      customerId: customerId ?? this.customerId,
      orderType: orderType ?? this.orderType,
      callback: callback ?? this.callback,
      productID: productID ?? this.productID,
    );
  }
}

class MyOrderAdminDeliveryEvent extends MyOrderEvent {
  final String storeId;
  final String customerId;
  final String productId;
  final List<String> productIds;
  final String? deliveryStatus;
  final String invoiceId;
  final String pendingAmount;
  final Function(MyOrderAdminDeliveryResponse data)? callback;

  MyOrderAdminDeliveryEvent(
      {required this.storeId,
      required this.customerId,
      required this.productId,
      required this.productIds,
      this.deliveryStatus,
      required this.invoiceId,
      this.pendingAmount = "0",
      this.callback});

  MyOrderAdminDeliveryEvent copyWith({
    String? storeId,
    String? customerId,
    String? productId,
    List<String>? productIds,
    String? deliveryStatus,
    String? invoiceId,
    String? pendingAmount,
    Function(MyOrderAdminDeliveryResponse data)? callback,
  }) {
    return MyOrderAdminDeliveryEvent(
      storeId: storeId ?? this.storeId,
      customerId: customerId ?? this.customerId,
      productId: productId ?? this.productId,
      productIds: productIds ?? this.productIds,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      invoiceId: invoiceId ?? this.invoiceId,
      pendingAmount: pendingAmount ?? this.pendingAmount,
      callback: callback ?? this.callback,
    );
  }
}

class MyOrderProductStatusChangeEvent extends MyOrderEvent {
  final String? fabricDashNumber;
  final double? fabricQuantity;
  final String? productId;
  final bool isCuttingDone;
  final String? id;
  final String role;

  MyOrderProductStatusChangeEvent({
    this.fabricDashNumber,
    this.fabricQuantity,
    this.isCuttingDone = false,
    required this.productId,
    required this.id,
    required this.role,
  });

  MyOrderProductStatusChangeEvent copyWith({
    String? fabricDashNumber,
    double? fabricQuantity,
    String? productId,
    bool? isCuttingDone,
    String? id,
    String? role,
  }) {
    return MyOrderProductStatusChangeEvent(
      fabricDashNumber: fabricDashNumber ?? this.fabricDashNumber,
      fabricQuantity: fabricQuantity ?? this.fabricQuantity,
      productId: productId ?? this.productId,
      id: id ?? this.id,
      isCuttingDone: isCuttingDone ?? this.isCuttingDone,
      role: role ?? this.role,
    );
  }
}

class MyOrderGetListEvent extends MyOrderEvent {
  final String type;
  final int page;
  final int limit;
  final bool isActive;
  MyOrderGetListEvent({
    required this.type,
    required this.page,
    required this.limit,
    this.isActive = true,
  });
}

class MyOrderGetOrdersEvent extends MyOrderEvent{
  final int page;
  final int limit;
  final String? tabType;

  MyOrderGetOrdersEvent({required this.page, required this.limit, this.tabType});
}

class MyOrderGetDetailsEvent extends MyOrderEvent{
  final String orderId;
  final String type;
  MyOrderGetDetailsEvent({required this.orderId, required this.type});
}
