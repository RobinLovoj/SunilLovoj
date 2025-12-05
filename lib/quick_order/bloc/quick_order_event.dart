// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:lovoj/customer/model/customer_measurement_custom_request.dart';
import 'package:lovoj/quick_order/model/bill_invoice/bill_and_invoice_request.dart';
import 'package:lovoj/quick_order/model/contrast/quick_order_contrast_add.dart';
import 'package:lovoj/quick_order/model/measurment/measurment_add_item.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/quick_product/quick_order_add_product.dart';
import 'package:lovoj/quick_order/model/quick_product/quick_order_product_update.dart';
import 'package:lovoj/quick_order/model/ready_made/ready_made_product_request_model.dart';
import 'package:lovoj/quick_order/model/ready_made_accessories/ready_made_accessories_request_model.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_Instruction.dart';

class QuickOrderEvent extends Equatable {
  const QuickOrderEvent();
  @override
  List<Object?> get props => [];
}

class QuickOrderCustomerEvent extends QuickOrderEvent {
  final String country;
  final String phoneNumber;
  final String email;
  final String alternatePhoneNumber;
  final String customerName;
  final String gender;
  final String dateOfBirth;
  final String address;
  final String customerFront;
  final String customerBack;
  final String customerSide;
  final BuildContext context;
  final bool isUpdate;
  final String id;
  final VoidCallback callback;
  final bool goBack;

  QuickOrderCustomerEvent({
    required this.country,
    required this.phoneNumber,
    required this.email,
    required this.alternatePhoneNumber,
    required this.customerName,
    required this.gender,
    required this.dateOfBirth,
    required this.address,
    required this.customerFront,
    required this.customerBack,
    required this.customerSide,
    required this.context,
    required this.isUpdate,
    required this.id,
    required this.callback,
    this.goBack = true,
  });
  QuickOrderCustomerEvent copyWith({
    String? country,
    String? phoneNumber,
    String? email,
    String? alternatePhoneNumber,
    String? customerName,
    String? gender,
    String? dateOfBirth,
    String? address,
    String? customerFront,
    String? customerBack,
    String? customerSide,
    BuildContext? context,
    bool? isUpdate,
    String? id,
    VoidCallback? callback,
    bool? goBack,
  }) {
    return QuickOrderCustomerEvent(
      country: country ?? this.country,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      alternatePhoneNumber: alternatePhoneNumber ?? this.alternatePhoneNumber,
      customerName: customerName ?? this.customerName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      customerFront: customerFront ?? this.customerFront,
      customerBack: customerBack ?? this.customerBack,
      customerSide: customerSide ?? this.customerSide,
      context: context ?? this.context,
      isUpdate: isUpdate ?? this.isUpdate,
      id: id ?? this.id,
      callback: callback ?? this.callback,
      goBack: goBack ?? this.goBack,
    );
  }
}

class QuickOrderSearchUserEvent extends QuickOrderEvent {
  final String storeId;
  final String query;
  final BuildContext context;

  QuickOrderSearchUserEvent({required this.storeId, required this.context, required this.query});

  QuickOrderSearchUserEvent copyWith({
    String? storeId,
    String? query,
    BuildContext? context,
  }) {
    return QuickOrderSearchUserEvent(
      storeId: storeId ?? this.storeId,
      context: context ?? this.context,
      query: query ?? this.query,
    );
  }
}

class QuickOrderProductFabricSearchEvent extends QuickOrderEvent {
  final String token;
  final String fabDashNumber;
  final String storeNumber;
  final String? category;
  QuickOrderProductFabricSearchEvent({
    required this.token,
    required this.fabDashNumber,
    required this.storeNumber,
    this.category,
  });

  QuickOrderProductFabricSearchEvent copyWith({
    String? token,
    String? fabDashNumber,
    String? storeNumber,
    String? category,
  }) {
    return QuickOrderProductFabricSearchEvent(
      token: token ?? this.token,
      fabDashNumber: fabDashNumber ?? this.fabDashNumber,
      storeNumber: storeNumber ?? this.storeNumber,
      category: category ?? this.category,
    );
  }
}

class QuickOrderGetAllProductEvent extends QuickOrderEvent {
  final String? storeId;

  QuickOrderGetAllProductEvent({
    this.storeId,
  });

  QuickOrderGetAllProductEvent copyWith({
    String? token,
  }) {
    return QuickOrderGetAllProductEvent(
      storeId: token ?? this.storeId,
    );
  }
}

class QuickOrderAllProductEvent extends QuickOrderEvent {
  final String? storeid;

  QuickOrderAllProductEvent({
    required this.storeid,
  });

  QuickOrderAllProductEvent copyWith({
    String? storeid,
  }) {
    return QuickOrderAllProductEvent(
      storeid: storeid ?? this.storeid,
    );
  }
}

class QuickOrderProductSearchEvent extends QuickOrderEvent {
  final String? storeid;
  final String? query;

  QuickOrderProductSearchEvent({
    required this.storeid,
    required this.query,
  });

  QuickOrderProductSearchEvent copyWith({
    String? storeid,
    String? query,
  }) {
    return QuickOrderProductSearchEvent(
      storeid: storeid ?? this.storeid,
      query: query ?? this.query,
    );
  }
}

class QuickOrderDefaultStyleEvent extends QuickOrderEvent {
  final String id;
  QuickOrderDefaultStyleEvent({
    required this.id,
  });

  QuickOrderDefaultStyleEvent copyWith({
    String? id,
  }) {
    return QuickOrderDefaultStyleEvent(
      id: id ?? this.id,
    );
  }
}

class QuickOrderSubProductSearchEvent extends QuickOrderEvent {
  final String? query;
  final String? storeId;
  final String? category;
  final String? gender;

  QuickOrderSubProductSearchEvent({
    this.query,
    this.storeId,
    this.category,
    this.gender,
  });

  QuickOrderSubProductSearchEvent copyWith({
    String? query,
    String? storeId,
    String? category,
    String? gender,
  }) {
    return QuickOrderSubProductSearchEvent(
      query: query ?? this.query,
      storeId: storeId ?? this.storeId,
      category: category ?? this.category,
      gender: gender ?? this.gender,
    );
  }
}

class QuickOrderCheckOrderNumberEvent extends QuickOrderEvent {
  final String orderId;

  QuickOrderCheckOrderNumberEvent({required this.orderId});

  QuickOrderCheckOrderNumberEvent copyWith({
    String? orderId,
  }) {
    return QuickOrderCheckOrderNumberEvent(
      orderId: orderId ?? this.orderId,
    );
  }
}

class QuickOrderGetMeasurmentEvent extends QuickOrderEvent {
  final String category;
  final String gender;
  final String storeId;
  final bool own;
  QuickOrderGetMeasurmentEvent({
    required this.category,
    required this.gender,
    required this.storeId,
    required this.own,
  });

  QuickOrderGetMeasurmentEvent copyWith({
    String? category,
    String? gender,
    String? storeId,
    bool? own,
  }) {
    return QuickOrderGetMeasurmentEvent(
      category: category ?? this.category,
      gender: gender ?? this.gender,
      storeId: storeId ?? this.storeId,
      own: own ?? this.own,
    );
  }
}

class QuickOrderCustomerAddProductEvent extends QuickOrderEvent {
  final QuickOrderProductAddModel product;
  final QuickOrderProductUpdate? updateProduct;
  final String? orderId;
  final bool haveNew;
  final bool haveUpdate;

  final BuildContext context;

  QuickOrderCustomerAddProductEvent({
    required this.product,
    required this.context,
    this.updateProduct,
    this.orderId,
    this.haveNew = true,
    this.haveUpdate = false,
  });

  QuickOrderCustomerAddProductEvent copyWith({
    QuickOrderProductAddModel? product,
    QuickOrderProductUpdate? updateProduct,
    String? orderId,
    BuildContext? context,
    bool? haveNew,
    bool? haveUpdate,
  }) {
    return QuickOrderCustomerAddProductEvent(
      product: product ?? this.product,
      context: context ?? this.context,
      updateProduct: updateProduct ?? this.updateProduct,
      orderId: orderId ?? this.orderId,
      haveNew: haveNew ?? this.haveNew,
      haveUpdate: haveUpdate ?? this.haveUpdate,
    );
  }
}

class CustomMeasurementAdditemEvent extends QuickOrderEvent {
  final BuildContext context;
  final String type;
  final QuickOrderAddMeasurment customMeasurementAdd;

  CustomMeasurementAdditemEvent({
    required this.customMeasurementAdd,
    this.type = 'product',
    required this.context,
  });
  CustomMeasurementAdditemEvent copyWith({
    QuickOrderAddMeasurment? customMeasurementAdd,
    String? type,
    BuildContext? context,
  }) {
    return CustomMeasurementAdditemEvent(
      customMeasurementAdd: customMeasurementAdd ?? this.customMeasurementAdd,
      context: context ?? this.context,
      type: type ?? this.type,
    );
  }
}

class QuickOrderCustomerAllMeasurementEvent extends QuickOrderEvent {
  final String customerId;
  final String category;

  QuickOrderCustomerAllMeasurementEvent({
    required this.customerId,
    required this.category,
  });

  QuickOrderCustomerAllMeasurementEvent copyWith({
    String? customerId,
    String? category,
  }) {
    return QuickOrderCustomerAllMeasurementEvent(
      customerId: customerId ?? this.customerId,
      category: category ?? this.category,
    );
  }
}

class QuickOrderUploadImageEvent extends QuickOrderEvent {
  final bool isProduct;
  final String file;

  QuickOrderUploadImageEvent({required this.isProduct, required this.file});

  QuickOrderUploadImageEvent copyWith({
    bool? isProduct,
    String? file,
  }) {
    return QuickOrderUploadImageEvent(
      isProduct: isProduct ?? this.isProduct,
      file: file ?? this.file,
    );
  }
}

class QuickOrderUploadNotesEvent extends QuickOrderEvent {
  final bool isNotes;
  final bool isVoice;
  final String file;

  QuickOrderUploadNotesEvent({
    required this.isNotes,
    required this.isVoice,
    required this.file,
  });

  QuickOrderUploadNotesEvent copyWith({
    bool? isNotes,
    bool? isVoice,
    String? file,
  }) {
    return QuickOrderUploadNotesEvent(
      isNotes: isNotes ?? this.isNotes,
      isVoice: isVoice ?? this.isVoice,
      file: file ?? this.file,
    );
  }
}

class QuickOrderGetCustomerProductEvent extends QuickOrderEvent {
  final String customerId;
  final String orderId;

  QuickOrderGetCustomerProductEvent({required this.customerId, required this.orderId});

  QuickOrderGetCustomerProductEvent copyWith({
    String? customerId,
    String? orderId,
  }) {
    return QuickOrderGetCustomerProductEvent(
      customerId: customerId ?? this.customerId,
      orderId: orderId ?? this.orderId,
    );
  }
}

class QuickOrderAddSpecialNotesEvent extends QuickOrderEvent {
  final BuildContext context;
  final AddSpecialInstruction instructions;
  final String type;

  QuickOrderAddSpecialNotesEvent({required this.instructions, required this.context, this.type = 'product'});

  QuickOrderAddSpecialNotesEvent copyWith({
    AddSpecialInstruction? instructions,
    BuildContext? context,
    String? type,
  }) {
    return QuickOrderAddSpecialNotesEvent(
      instructions: instructions ?? this.instructions,
      context: context ?? this.context,
      type: type ?? this.type,
    );
  }
}

class QuickOrderContrastGetEvent extends QuickOrderEvent {
  final String storeId;
  QuickOrderContrastGetEvent(
    this.storeId,
  );
  QuickOrderContrastGetEvent copyWith({
    String? storeId,
  }) {
    return QuickOrderContrastGetEvent(
      storeId ?? this.storeId,
    );
  }
}

class QuickOrderUploadContrastImageEvent extends QuickOrderEvent {
  final String file;

  QuickOrderUploadContrastImageEvent({required this.file});

  QuickOrderUploadContrastImageEvent copyWith({
    String? file,
  }) {
    return QuickOrderUploadContrastImageEvent(
      file: file ?? this.file,
    );
  }
}

class QuickOrderContrastSaveEvent extends QuickOrderEvent {
  final QuickOrderContrastAdd contrast;

  QuickOrderContrastSaveEvent({required this.contrast});

  QuickOrderContrastSaveEvent copyWith({
    QuickOrderContrastAdd? contrast,
  }) {
    return QuickOrderContrastSaveEvent(
      contrast: contrast ?? this.contrast,
    );
  }
}

class QuickOrderReadymadeSearchEvent extends QuickOrderEvent {
  final String query;
  final String storeId;

  QuickOrderReadymadeSearchEvent({
    required this.query,
    required this.storeId,
  });

  QuickOrderReadymadeSearchEvent copyWith({
    String? query,
    String? storeId,
  }) {
    return QuickOrderReadymadeSearchEvent(
      query: query ?? this.query,
      storeId: storeId ?? this.storeId,
    );
  }
}

class QuickOrderAccessoriesSearchEvent extends QuickOrderEvent {
  final String query;
  final String storeId;

  QuickOrderAccessoriesSearchEvent({
    required this.query,
    required this.storeId,
  });

  QuickOrderAccessoriesSearchEvent copyWith({
    String? query,
    String? storeId,
  }) {
    return QuickOrderAccessoriesSearchEvent(
      query: query ?? this.query,
      storeId: storeId ?? this.storeId,
    );
  }
}

class CustomerMeasurementCustomEvent extends QuickOrderEvent {
  final BuildContext context;
  final VoidCallback callback;
  final CustomerMeasurementCustomRequest customerMeasurementCustom;

  CustomerMeasurementCustomEvent({
    required this.customerMeasurementCustom,
    required this.context,
    required this.callback,
  });

  CustomerMeasurementCustomEvent copyWith({
    BuildContext? context,
    VoidCallback? callback,
    CustomerMeasurementCustomRequest? customerMeasurementCustom,
  }) {
    return CustomerMeasurementCustomEvent(
      context: context ?? this.context,
      callback: callback ?? this.callback,
      customerMeasurementCustom: customerMeasurementCustom ?? this.customerMeasurementCustom,
    );
  }
}

class GetAllMeasurementsEvent extends QuickOrderEvent {
  final String customerId;
  final String? name;
  final String? productId;

  GetAllMeasurementsEvent({required this.customerId, this.name, this.productId});

  GetAllMeasurementsEvent copyWith({
    String? customerId,
    String? name,
    String? productId,
  }) {
    return GetAllMeasurementsEvent(
      customerId: customerId ?? this.customerId,
      name: name ?? this.name,
      productId: productId ?? this.productId,
    );
  }
}

class QuickOrderStatusMarkEvent extends QuickOrderEvent {
  final String customerId;
  final bool status;
  final BuildContext context;
  final bool is3d;
  final VoidCallback? onSuccess;

  QuickOrderStatusMarkEvent({
    required this.customerId,
    required this.status,
    required this.context,
    this.is3d = false,
    this.onSuccess,
  });

  QuickOrderStatusMarkEvent copyWith({
    String? customerId,
    bool? status,
    BuildContext? context,
    Completer<bool>? completer,
    bool? is3d,
    VoidCallback? onSuccess,
  }) {
    return QuickOrderStatusMarkEvent(
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
      context: context ?? this.context,
      is3d: is3d ?? this.is3d,
      onSuccess: onSuccess ?? this.onSuccess,
    );
  }
}

class QuickOrderSearchOrderEvent extends QuickOrderEvent {
  final String orderNumber;
  final bool isOrder;

  QuickOrderSearchOrderEvent({
    required this.orderNumber,
    required this.isOrder,
  });

  QuickOrderSearchOrderEvent copyWith({
    String? orderNumber,
    bool? isOrder,
  }) {
    return QuickOrderSearchOrderEvent(
      orderNumber: orderNumber ?? this.orderNumber,
      isOrder: isOrder ?? this.isOrder,
    );
  }
}

class QuickOrderDiscardEvent extends QuickOrderEvent {
  final bool showMessage;
  final String customerId;

  QuickOrderDiscardEvent({required this.customerId, this.showMessage = true});

  QuickOrderDiscardEvent copyWith({
    String? customerId,
    bool? showMessage,
  }) {
    return QuickOrderDiscardEvent(
      customerId: customerId ?? this.customerId,
      showMessage: showMessage ?? this.showMessage,
    );
  }
}

class QuickOrderSaveReadyMadeProductEvent extends QuickOrderEvent {
  final BuildContext context;
  final ReadyMadeProductRequestModel readyMadeproductSave;
  QuickOrderSaveReadyMadeProductEvent({required this.readyMadeproductSave, required this.context});

  QuickOrderSaveReadyMadeProductEvent copyWith({
    ReadyMadeProductRequestModel? readyMadeproductSave,
    BuildContext? context,
  }) {
    return QuickOrderSaveReadyMadeProductEvent(
      readyMadeproductSave: readyMadeproductSave ?? this.readyMadeproductSave,
      context: context ?? this.context,
    );
  }
}

class QuickOrdersaveReadyMadeAccessoriesEvent extends QuickOrderEvent {
  final BuildContext context;
  final ReadyMadeAccessoriesRequestModel readyMadeAccessoriesSave;
  QuickOrdersaveReadyMadeAccessoriesEvent({required this.readyMadeAccessoriesSave, required this.context});
  QuickOrdersaveReadyMadeAccessoriesEvent copyWith({
    ReadyMadeAccessoriesRequestModel? readyMadeAccessoriesSave,
    BuildContext? context,
  }) {
    return QuickOrdersaveReadyMadeAccessoriesEvent(
      readyMadeAccessoriesSave: readyMadeAccessoriesSave ?? this.readyMadeAccessoriesSave,
      context: context ?? this.context,
    );
  }
}

class QuickOrderLoadReadyMadeEvent extends QuickOrderEvent {}

class QuickOrderLoadAccessoriesEvent extends QuickOrderEvent {}

class QuickOrderSaveBillEvent extends QuickOrderEvent {
  final BuildContext context;
  final BillandInvoiceRequest request;
  final bool is3d;
  final VoidCallback? onSuccess;

  QuickOrderSaveBillEvent({this.onSuccess, this.is3d = false, required this.request, required this.context});

  QuickOrderSaveBillEvent copyWith({
    BillandInvoiceRequest? request,
    BuildContext? context,
    bool? is3d,
    VoidCallback? onSuccess,
  }) {
    return QuickOrderSaveBillEvent(
      request: request ?? this.request,
      context: context ?? this.context,
      is3d: is3d ?? this.is3d,
      onSuccess: onSuccess ?? this.onSuccess,
    );
  }
}

class QuickOrderCusotmerDeleteProductEvent extends QuickOrderEvent {
  final String orderId;
  final String productId;
  final VoidCallback callback;

  QuickOrderCusotmerDeleteProductEvent({
    required this.orderId,
    required this.productId,
    required this.callback,
  });

  QuickOrderCusotmerDeleteProductEvent copyWith({
    String? orderId,
    String? productId,
    VoidCallback? callback,
  }) {
    return QuickOrderCusotmerDeleteProductEvent(
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      callback: callback ?? this.callback,
    );
  }
}

/// Alteration Product Event
class AlterationProductEvent extends QuickOrderEvent {
  final BuildContext context;
  final String customerId;
  final List<OrderAlterationProduct> product;

  AlterationProductEvent({
    required this.context,
    required this.customerId,
    required this.product,
  });

  AlterationProductEvent copyWith({
    BuildContext? context,
    String? customerId,
    List<OrderAlterationProduct>? product,
  }) {
    return AlterationProductEvent(
      context: context ?? this.context,
      customerId: customerId ?? this.customerId,
      product: product ?? this.product,
    );
  }
}

class QuickOrderDeleteReadyMadeProductEvent extends QuickOrderEvent {
  final String documentId;
  final String productId;
  final VoidCallback onSucess;

  QuickOrderDeleteReadyMadeProductEvent({
    required this.documentId,
    required this.productId,
    required this.onSucess,
  });
}

class QuickOrderDeleteReadyMadeAccessoriesEvent extends QuickOrderEvent {
  final String documentId;
  final String accessoryId;
  final VoidCallback callback;

  QuickOrderDeleteReadyMadeAccessoriesEvent({
    required this.documentId,
    required this.accessoryId,
    required this.callback,
  });
}

class QuickOrderDeleteAlteration extends QuickOrderEvent {
  final String documentId;
  final String alterationId;
  final VoidCallback callback;

  QuickOrderDeleteAlteration({
    required this.documentId,
    required this.alterationId,
    required this.callback,
  });
}

class QuickOrderFetchPdfEvent extends QuickOrderEvent {
  final String orderNumber;
  QuickOrderFetchPdfEvent({required this.orderNumber});

  @override
  List<Object?> get props => [orderNumber];
}

class QuickOrderProductQrEvent extends QuickOrderEvent {
  final String orderNumber;
  final String productId;
  final String orderId;
  /// If true, API will CREATE QR (POST /quick/product_qr).
  /// If false (default), bloc will only FETCH existing QR (GET /quick/product_qr/:productId).
  final bool fromCutter;
  final String? fabricImage;
  final String? productName;
  final String? fabricName;
  final String? fabricMaterial;
  final String? unit;
  final String? pId;
  final String? quantity;
  final String? qrflag;
  final DateTime? createdTime;
  final DateTime? deliveryDate;

  QuickOrderProductQrEvent({
    required this.orderNumber,
    required this.productId,
    required this.orderId,
    this.fromCutter = false,
    this.fabricImage,
    this.productName,
    this.fabricName,
    this.fabricMaterial,
    this.unit,
    this.pId,
    this.quantity,
    this.qrflag,
    this.createdTime,
    this.deliveryDate,
  });
}
