import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_event.dart';
import 'package:lovoj/my_order_screens/bloc/my_order_state.dart';
import 'package:lovoj/my_order_screens/repo/my_order_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class MyOrderBloc extends Bloc<MyOrderEvent, MyOrderState> {
  final MyOrderRepo myOrderRepo;
  MyOrderBloc({required this.myOrderRepo}) : super(MyOrderState()) {
    on<MyOrderGetAllOrderEvent>(_getAllOrders);
    on<MyOrderOrderDetailEvent>(_orderDetails);
    on<MyOrderChangeStatusEvent>(_changeStauts);
    on<MyOrderAdminDeliveryEvent>(_changeDelivery);
    on<MyOrderProductStatusChangeEvent>(_changeProductStatus);
    on<MyOrderGetListEvent>(_getOrders);
    on<MyOrderGetOrdersEvent>(_orders);
    on<MyOrderGetDetailsEvent>(_myOrderDetails);
  }

  FutureOr<void> _getAllOrders(MyOrderGetAllOrderEvent event, Emitter<MyOrderState> emit) async {
    if (event.page == 1) {
      emit(MyOrderProductLoadingState());
    } else {
      emit(MyOrderLoadingMoreState());
    }

    final result = await myOrderRepo.allOrders(isActive: event.isActive, page: event.page);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(
          MyOrderAllOrderState(orders: data),
        );
      },
    );
  }

  FutureOr<void> _orderDetails(MyOrderOrderDetailEvent event, Emitter<MyOrderState> emit) async {
    final result = await myOrderRepo.orderDetails(isOffline: event.isOffline, orderNumber: event.orderId);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(MyOrderOrderDetailState(orderDetails: data));
      },
    );
  }

  FutureOr<void> _changeStauts(MyOrderChangeStatusEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderLoadingState());
    final result =
        await myOrderRepo.changeOrderStatus(event.customerId, type: event.orderType, productID: event.productID);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        event.callback();
        ReusableSnackbar(
          message: data,
          isDefault: false,
        ).showSnackMessage();
        emit(MyOrderState());
      },
    );
  }

  FutureOr<void> _changeDelivery(MyOrderAdminDeliveryEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderDeliveryLoading());
    final result = await myOrderRepo.adminDeliveryUpdate(event);
    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        ReusableSnackbar(
          message: data.message ?? 'Delivery Status Marked',
          isDefault: false,
        ).showSnackMessage();
        if (event.callback != null) {
          event.callback!(data);
        }

        emit(MyOrderAdminDeliveryState(data: data));
        emit.isDone;
        emit(MyOrderState());
      },
    );
  }

  FutureOr<void> _changeProductStatus(MyOrderProductStatusChangeEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderPorductStatusChangingState());

    final result = await myOrderRepo.adminProductStatusChange(event);

    result?.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(MyOrderPorductStatusChangedEvent(data: data));
        emit.isDone;
        emit(MyOrderState());
      },
    );
  }

  Future<void> _getOrders(MyOrderGetListEvent event, Emitter<MyOrderState> emit) async {
    emit(MyOrderLoadingState());
    final result = await myOrderRepo.getOrders(
      page: event.page,
      type: event.type,
      limit: event.limit,
      isActive: event.isActive,
    );

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        final offlineOrders = data.offlineCustomers ?? [];
        final onlineOrders = data.onlineCustomers ?? [];
        emit(MyOrderGetListState(
          totalOrders: data.totalOrders ?? 0,
          totalPages: data.totalPages ?? 0,
          pages:  data.pageNumber ?? 0,
          offlineOrders: event.type == 'b2b' ? offlineOrders : [],
          onlineOrders: event.type == 'b2c' ? onlineOrders : [],
        ));
      },
    );
  }

  FutureOr<void> _orders(MyOrderGetOrdersEvent event, Emitter<MyOrderState> emit) async {
    if (event.page == 1) {
      emit(MyOrderLoadingState());
    } else {
      emit(MyOrderLoadingMoreState());
    }
    final result = await myOrderRepo.orders(
      page: event.page,
      limit: event.limit,
      tabType: event.tabType,
    );

    result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(MyOrderGetOrdersState(result: data));
      },
      noInterNet: () {
        emit.isDone;
        ReusableSnackbar(message: "You are Offline").showSnackMessage();
        emit(MyOrderState());
      },
    );
  }

  FutureOr<void> _myOrderDetails(MyOrderGetDetailsEvent event, Emitter<MyOrderState> emit)async {
    emit(MyOrderFetchingDetails());
    final result = await myOrderRepo.getOrderDetails(event.orderId, event.type);

   result.whenOrNull(
      failure: (error) {
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
        emit(MyOrderState());
      },
      success: (data) {
        emit.isDone;
        emit(MyOrderGetDetailsState(details: data));
      },
      noInterNet: () {
        emit.isDone;
        ReusableSnackbar(message: "You are Offline").showSnackMessage();
        emit(MyOrderState());
      },
    );
  }
}
