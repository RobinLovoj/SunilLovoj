// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import 'package:lovoj/customer/model/add_user_form_model.dart';

class CustomerEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CustomerAddEvent extends CustomerEvent {
  final AddCustomerForm? form;
  final BuildContext context;
  final String? customerFront;
  final String? customerBack;
  final String? customerSide;
  final bool isUpdate;
  final String? id;
  final VoidCallback callBack;

  CustomerAddEvent({
    required this.form,
    required this.context,
    this.customerFront,
    this.customerBack,
    this.customerSide,
    this.isUpdate = false,
    this.id,
    required this.callBack,
  });

  CustomerAddEvent copyWith({
    String? token,
    AddCustomerForm? form,
    BuildContext? context,
    String? customerFront,
    String? customerBack,
    String? customerSide,
    bool? isUpdate,
    String? id,
    VoidCallback? callBack,
  }) {
    return CustomerAddEvent(
      form: form ?? this.form,
      context: context ?? this.context,
      customerFront: customerFront ?? this.customerFront,
      customerBack: customerBack ?? this.customerBack,
      customerSide: customerSide ?? this.customerSide,
      isUpdate: isUpdate ?? this.isUpdate,
      id: id ?? this.id,
      callBack: callBack ?? this.callBack,
    );
  }
}

class CustomerListEvent extends CustomerEvent {
  final String storeId;
  CustomerListEvent({
    required this.page,
    required this.storeId,
  });
  final int page;

  CustomerListEvent copyWith({
    int? page,
    String? storeId,
  }) {
    return CustomerListEvent(
      page: page ?? this.page,
      storeId: storeId ?? this.storeId,
    );
  }
}

class CustomerSearchEvent extends CustomerEvent {
  final String storeId;
  final String query;
  final BuildContext context;
  CustomerSearchEvent({
    required this.storeId,
    required this.query,
    required this.context,
  });

  CustomerSearchEvent copyWith({
    String? token,
    String? query,
    BuildContext? context,
  }) {
    return CustomerSearchEvent(
      storeId: token ?? this.storeId,
      query: query ?? this.query,
      context: context ?? this.context,
    );
  }
}

class CustomerOrderDetailsEvent extends CustomerEvent {
  final String type;
  final String customerId;
  CustomerOrderDetailsEvent({
    required this.type,
    required this.customerId,
  });
}
