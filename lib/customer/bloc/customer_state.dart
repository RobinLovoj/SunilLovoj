// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:lovoj/customer/model/customer_list_model.dart';
import 'package:lovoj/customer/model/customer_search_model.dart';
import 'package:lovoj/customer/model/order_history_model.dart';

class CustomerState extends Equatable {
  CustomerState();
  @override
  List<Object?> get props => [];

  CustomerState copyWith({
    CustomerListModel? list,
  }) {
    return CustomerState();
  }
}

class CustomerLoadingState extends CustomerState {}

class CustomerLoadingMoreState extends CustomerState {}

class CustomerSavingState extends CustomerState {}

class CustomerGetState extends CustomerState {
  final CustomerListModel list;

  CustomerGetState({required this.list});

  CustomerGetState copyWith({
    CustomerListModel? list,
  }) {
    return CustomerGetState(
      list: list ?? this.list,
    );
  }
}

class CustomerEditState extends CustomerState {
  final CustomerSearchModel? customer;
  final CustomerListModel? list;
  CustomerEditState({
    this.customer,
    this.list,
  });

  CustomerEditState copyWith({
    CustomerSearchModel? customer,
    CustomerListModel? list,
  }) {
    return CustomerEditState(
      customer: customer ?? this.customer,
      list: list ?? this.list,
    );
  }
}

class CustomerOrderDetailsOfflineState extends CustomerState {
  final OrderDetailsModel? orderDetails;

  CustomerOrderDetailsOfflineState({
    this.orderDetails,
  });
}

class CustomerOrderDetailsOnlineState extends CustomerState {
  final OrderDetailsModel? orderDetails;

  CustomerOrderDetailsOnlineState({
    this.orderDetails,
  });
}
