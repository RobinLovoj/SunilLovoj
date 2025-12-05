// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/model/stylist_fabric_combo.dart';
import 'package:lovoj/stylist/model/stylist_product_add_model.dart';
import 'package:lovoj/stylist/model/stylist_product_add_reponse.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_contrast_model.dart';
import 'package:lovoj/stylist/model/stylist_product_update_model.dart';
import 'package:lovoj/quick_order/presentation/quick_order_bill_and_invoice/bill_invoice_globle.dart' show BillAlterationProduct;

class StylistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StylistAppointmentListEvent extends StylistEvent {}


class StylistAppointmentStartJourneyEvent extends StylistEvent {
  final String appointmentId;
  StylistAppointmentStartJourneyEvent({required this.appointmentId});
}

class StylistAppointmentEndJourneyEvent extends StylistEvent {
  final String appointmentId;
  final String otp;
  StylistAppointmentEndJourneyEvent({required this.appointmentId, required this.otp});
}

class StylistMeasurementOrderDetailsEvent extends StylistEvent {
  final String customerId;
  final String appointmentId;
  StylistMeasurementOrderDetailsEvent({required this.customerId, required this.appointmentId});
}

class StylistProductSearchEvent extends StylistEvent {
  final String query;
  final String? gender;
  StylistProductSearchEvent({required this.query, this.gender});
}

class StylistProductDeleteEvent extends StylistEvent {
  final String productId;
  final VoidCallback callback;
  StylistProductDeleteEvent({required this.productId, required this.callback});
}

class StylistProductFabricSearchEvent extends StylistEvent {
  final String dashNumber;
  StylistProductFabricSearchEvent({required this.dashNumber});
}

class StylistProductAddorUpdateEvent extends StylistEvent {
  final StylistProductAddModel newProduct;
  final StylistProductUpdateModel updateProduct;
  final Function(StylistProductAddedResponseModel response) onSucess;
  StylistProductAddorUpdateEvent({required this.newProduct, required this.updateProduct, required this.onSucess});
}

class StylistProductMeasurementGetEvent extends StylistEvent {
  final String category;
  final String gender;
  StylistProductMeasurementGetEvent({required this.category, required this.gender});
}

class StylistProductAddMeasurementEvent extends StylistEvent {
  final String productId;
  final List<StylistProductMeasurement> measurements;
  final List<String> voiceNotes;
  final String readyMadeMeasurement;
  final VoidCallback onMeasurementAdded;
  StylistProductAddMeasurementEvent({
    required this.productId,
    required this.measurements,
    required this.readyMadeMeasurement,
    required this.voiceNotes,
    required this.onMeasurementAdded,
  });
}

class StylistProductAddInstructionEvent extends StylistEvent {
  final String productId;
  final List<StylistProductSpecialInstruction> intruction;
  final VoidCallback onInstructionAdded;
  StylistProductAddInstructionEvent({
    required this.productId,
    required this.intruction,
    required this.onInstructionAdded,
  });
}

class StylistOrderUploadNotesEvent extends StylistEvent {
  final bool isNotes;
  final bool isVoice;
  final String file;

  StylistOrderUploadNotesEvent({
    required this.isNotes,
    required this.isVoice,
    required this.file,
  });
}

class StylistGetProductStoresEvent extends StylistEvent {
  final String? category;
  final bool isSearching;
  final String? name;
  final String? storeNumber;
  final int page;
  StylistGetProductStoresEvent({
    this.category,
    this.isSearching = false,
    this.name,
    this.storeNumber,
    this.page = 1,
  });
}

class StylistAlterationAddEvent extends StylistEvent {
  final String customerId;
  final String orderId;
  final List<Map<String, dynamic>> products;
  final VoidCallback onSuccess;

  StylistAlterationAddEvent({
    required this.customerId,
    required this.orderId,
    required this.products,
    required this.onSuccess,
  });
}

class StylistAlterationDeleteEvent extends StylistEvent {
  final String alterationId;
  final String orderId;
  final VoidCallback callback;
  
  StylistAlterationDeleteEvent({
    required this.alterationId,
    required this.orderId,
    required this.callback,
  });
}

class StylistSaveBillandInvoiceEvent extends StylistEvent {
  final String expected_delivery;
  final String order_id;
  final List<ProductBill> productBill;
  final List<BillAlterationProduct>? alterationProducts;

  final VoidCallback onBillSaved;
  StylistSaveBillandInvoiceEvent({
    required this.productBill,
    this.alterationProducts,
    required this.order_id,
    required this.expected_delivery,
    required this.onBillSaved,
  });
}

class StylistCompleteOrderEvent extends StylistEvent {
  final BuildContext context;
  final Appointment appointment;
  final String expectedDate;
  final int tax;
  final String advance_payment;
  final String? txnId;

  StylistCompleteOrderEvent({
    required this.context,
    required this.appointment,
    required this.expectedDate,
    this.tax = 0,
    required this.advance_payment,
    required this.txnId,
  });
}

class StylistAlterationMeasurementAddEvent extends StylistEvent {
  final String customerId;
  final String orderId;
  final List<Map<String, dynamic>> products;
  final VoidCallback onSuccess;
  StylistAlterationMeasurementAddEvent({
    required this.customerId,
    required this.orderId,
    required this.products,
    required this.onSuccess,
  });
}

class StylistAddSuperAdminProductEvent extends StylistEvent {
  final String name;
  final void Function(Map<String, dynamic> data) onSuccess;
  final void Function(String message)? onFailure;
  StylistAddSuperAdminProductEvent({
    required this.name,
    required this.onSuccess,
    this.onFailure,
  });
}

class StylistAlterationSpecialInstructionAddEvent extends StylistEvent {
  final String customerId;
  final String orderId;
  final List<Map<String, dynamic>> products;
  final VoidCallback onSuccess;
  StylistAlterationSpecialInstructionAddEvent({
    required this.customerId,
    required this.orderId,
    required this.products,
    required this.onSuccess,
  });
}

class ProductBill {
  final String productId;
  final String productPrice;
  final String storeId;
  final String fabricStoreId;
  final List<StylistFabricRoll> roll;
  ProductBill(
      {required this.productId,
      required this.productPrice,
      required this.storeId,
      required this.roll,
      required this.fabricStoreId});
}

class StylistGetFabricRollComboEvent extends StylistEvent {
  final String requiredFabric;
  final String fabricId;
  final String stockLocation;

  StylistGetFabricRollComboEvent({
    required this.requiredFabric,
    required this.fabricId,
    required this.stockLocation,
  });

  StylistGetFabricRollComboEvent copyWith({
    String? requiredFabric,
    String? fabricId,
    String? stockLocation,
  }) {
    return StylistGetFabricRollComboEvent(
      requiredFabric: requiredFabric ?? this.requiredFabric,
      fabricId: fabricId ?? this.fabricId,
      stockLocation: stockLocation ?? this.stockLocation,
    );
  }
}
