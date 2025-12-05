import 'package:equatable/equatable.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_delivery.dart';
import 'package:lovoj/my_order_screens/model/my_order_admin_product_status_response.dart';
import 'package:lovoj/my_order_screens/model/my_order_all_orders_response.dart';
import 'package:lovoj/my_order_screens/model/my_order_details_res.dart';
import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';

import 'package:lovoj/my_order_screens/model/my_order_order_details.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

class MyOrderState extends Equatable {
  @override
  List<Object?> get props => [];

  MyOrderState copyWith() {
    return MyOrderState();
  }
}

class MyOrderLoadingState extends MyOrderState {}

class MyOrderLoadingMoreState extends MyOrderState {}

class MyOrderProductLoadingState extends MyOrderState {}

class MyOrderAllOrderState extends MyOrderState {
  final MyOrdersResponseModel orders;

  MyOrderAllOrderState({required this.orders});
  MyOrderAllOrderState copyWith({
    MyOrdersResponseModel? orders,
  }) {
    return MyOrderAllOrderState(
      orders: orders ?? this.orders,
    );
  }
}

class MyOrderOrderDetailState extends MyOrderState {
  final MyOrderOrderDetails orderDetails;

  MyOrderOrderDetailState({required this.orderDetails});

  MyOrderOrderDetailState copyWith({
    MyOrderOrderDetails? orderDetails,
  }) {
    return MyOrderOrderDetailState(
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }
}

class MyOrderDeliveryLoading extends MyOrderState {}

class MyOrderAdminDeliveryState extends MyOrderState {
  final MyOrderAdminDeliveryResponse data;

  MyOrderAdminDeliveryState({required this.data});
}

class MyOrderPorductStatusChangingState extends MyOrderState {}

class MyOrderPorductStatusChangedEvent extends MyOrderState {
  final MyOrderAdminProductStatusResponse data;

  MyOrderPorductStatusChangedEvent({required this.data});
}

class MyOrderGetListState extends MyOrderState {
  final int totalPages;
  final int pages;
  final int totalOrders;
  final List<B2COrder> onlineOrders;
  final List<OfflineCustomer> offlineOrders;

  MyOrderGetListState({
    required this.onlineOrders,
    required this.offlineOrders,
    required this.pages,
    required this.totalOrders,
    required this.totalPages,
  });
}

class MyOrderGetOrdersState extends MyOrderState {
  final MyOrderAllProductsResponse result;

  MyOrderGetOrdersState({required this.result});
}

class MyOrderFetchingDetails extends MyOrderState{}

class MyOrderGetDetailsState extends MyOrderState{
  final MyOrderDetailsModel details;
  MyOrderGetDetailsState({required this.details});
}


