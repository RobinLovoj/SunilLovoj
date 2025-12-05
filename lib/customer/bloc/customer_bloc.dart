import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/customer/bloc/customer_event.dart';
import 'package:lovoj/customer/bloc/customer_state.dart';
import 'package:lovoj/customer/repo/customer_repo.dart';
import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final CustomerRepo? customerRepo;
  CustomerBloc({
    this.customerRepo,
  }) : super(CustomerState()) {
    on<CustomerAddEvent>(_customerAdd);
    on<CustomerListEvent>(_list);
    on<CustomerSearchEvent>(_search);
    on<CustomerOrderDetailsEvent>(_orderDetails);
  }

  FutureOr<void> _customerAdd(CustomerAddEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerSavingState());
    emit.isDone;
    final result = await customerRepo?.addCustomer(event);

    result?.whenOrNull(
      failure: (error) {
        emit(CustomerState());
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        emit(CustomerState());
        emit.isDone;
        ReusableSnackbar(message: "${data?.message}", isDefault: false, isError: false).showSnackMessage();

        event.callBack();
      },
    );
  }

  FutureOr<void> _list(CustomerListEvent event, Emitter<CustomerState> emit) async {
    if (event.page == 1) {
      emit(CustomerLoadingState());
    } else if (event.page > 1) {
      emit(CustomerLoadingMoreState());
    }

    final result = await customerRepo?.list(event.page, event.storeId);
    result?.whenOrNull(
      failure: (error) {
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        emit.isDone;
        emit(CustomerGetState(list: data!));
      },
    );
  }

  FutureOr<void> _search(CustomerSearchEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoadingState());
    final result = await customerRepo?.search(event.query);
    result?.whenOrNull(
      failure: (error) {
        emit(CustomerEditState());
        emit.isDone;
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        emit.isDone;
        emit(CustomerEditState(customer: data));
      },
    );
  }

  FutureOr<void> _orderDetails(CustomerOrderDetailsEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoadingState());
    final result = await customerRepo?.orderDetails(event.type, event.customerId);
    result?.whenOrNull(
      failure: (error) {
        ReusableSnackbar(message: NetworkExceptions.getErrorMessage(error), isDefault: false, isError: true)
            .showSnackMessage();
      },
      success: (data) {
        emit.isDone;
        if (event.type == 'Offline') {
          emit(CustomerOrderDetailsOfflineState(
            orderDetails: data,
          ));
        } else {
          emit(CustomerOrderDetailsOnlineState(
            orderDetails: data,
          ));
        }
      },
    );
  }
}
