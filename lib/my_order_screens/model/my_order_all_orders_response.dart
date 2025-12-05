import 'dart:convert';

class MyOrderAllProductsResponse {
  final bool? success;
  final String? message;
  final int? totalB2BOrder;
  final int? totalB2BOrderPages;
  final List<MyOrderB2B>? b2BOrders;
  final int? totalB2COrderPages;
  final int? totalB2COrder;
  final List<MyOrderB2C>? b2COrders;

  MyOrderAllProductsResponse({
    this.success,
    this.message,
    this.totalB2BOrder,
    this.totalB2BOrderPages,
    this.b2BOrders,
    this.totalB2COrderPages,
    this.totalB2COrder,
    this.b2COrders,
  });

  factory MyOrderAllProductsResponse.fromRawJson(String str) => MyOrderAllProductsResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderAllProductsResponse.fromJson(Map<String, dynamic> json) => MyOrderAllProductsResponse(
        success: json["success"],
        message: json["message"],
        totalB2BOrder: json["total_b2b_order"],
        totalB2BOrderPages: json["total_b2b_order_pages"],
        b2BOrders: json["b2b_orders"] == null
            ? []
            : List<MyOrderB2B>.from(json["b2b_orders"]!.map((x) => MyOrderB2B.fromJson(x))),
        totalB2COrderPages: json["total_b2c_order_pages"],
        totalB2COrder: json["total_b2c_order"],
        b2COrders: json["b2c_orders"] == null
            ? []
            : List<MyOrderB2C>.from(json["b2c_orders"]!.map((x) => MyOrderB2C.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "total_b2b_order": totalB2BOrder,
        "total_b2b_order_pages": totalB2BOrderPages,
        "b2b_orders": b2BOrders == null ? [] : List<dynamic>.from(b2BOrders!.map((x) => x.toJson())),
        "total_b2c_order_pages": totalB2COrderPages,
        "total_b2c_order": totalB2COrder,
        "b2c_orders": b2COrders == null ? [] : List<dynamic>.from(b2COrders!.map((x) => x.toJson())),
      };
}

class MyOrderB2B {
  final String? id;
  final List<dynamic>? disputed;
  final String? createdAt;
  final QuickOrderStatus? quickOrderStatus;
  final List<CustomerDatum>? customerData;
  final int? totalProducts;

  MyOrderB2B({
    this.id,
    this.disputed,
    this.createdAt,
    this.quickOrderStatus,
    this.customerData,
    this.totalProducts,
  });

  factory MyOrderB2B.fromRawJson(String str) => MyOrderB2B.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderB2B.fromJson(Map<String, dynamic> json) => MyOrderB2B(
        id: json["_id"],
        disputed: json["disputed"] == null ? [] : List<dynamic>.from(json["disputed"]!.map((x) => x)),
        createdAt: json["createdAt"],
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
        totalProducts: json["totalProducts"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "disputed": disputed == null ? [] : List<dynamic>.from(disputed!.map((x) => x)),
        "createdAt": createdAt,
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
        "totalProducts": totalProducts,
      };
}

class CustomerDatum {
  final String? email;
  final String? customerName;
  final String? phoneNumber;

  CustomerDatum({
    this.email,
    this.customerName,
    this.phoneNumber,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        email: json["email"],
        customerName: json["customerName"],
        phoneNumber: json["phoneNumber"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "customerName": customerName,
        "phoneNumber": phoneNumber,
      };
}

class QuickOrderStatus {
  final String? storeId;
  final String? productId;
  final String? orderNumber;
  final bool? status;
  final String? markedStatus;
  final bool? activeStatus;
  final List<Aligned>? aligned;
  final List<QcStatus>? qcStatus;
  final List<DeliveryStatus>? deliveryStatus;
  final List<dynamic>? disputed;
  final String? deliveryDate;
  final int? percentage;
  final bool? urgentOrder;
  final String? orderStatus;

  QuickOrderStatus({
    this.storeId,
    this.productId,
    this.orderNumber,
    this.status,
    this.markedStatus,
    this.activeStatus,
    this.aligned,
    this.qcStatus,
    this.deliveryStatus,
    this.disputed,
    this.deliveryDate,
    this.percentage,
    this.orderStatus,
    this.urgentOrder,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) => QuickOrderStatus(
        storeId: json["storeID"],
        productId: json["productID"],
        orderNumber: json["orderNumber"],
        status: json["status"],
        markedStatus: json["markedStatus"],
        activeStatus: json["activeStatus"],
        urgentOrder: json['urgentOrder'],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        qcStatus:
            json["QCStatus"] == null ? [] : List<QcStatus>.from(json["QCStatus"]!.map((x) => QcStatus.fromJson(x))),
        deliveryStatus: json["deliveryStatus"] == null
            ? []
            : List<DeliveryStatus>.from(json["deliveryStatus"]!.map((x) => DeliveryStatus.fromJson(x))),
        disputed: json["disputed"] == null ? [] : List<dynamic>.from(json["disputed"]!.map((x) => x)),
        deliveryDate: json["DeliveryDate"],
        percentage: json["percentage"],
        orderStatus: json["orderStatus"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "productID": productId,
        "orderNumber": orderNumber,
        "status": status,
        "urgentOrder": urgentOrder,
        "markedStatus": markedStatus,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x.toJson())),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x.toJson())),
        "disputed": disputed == null ? [] : List<dynamic>.from(disputed!.map((x) => x)),
        "DeliveryDate": deliveryDate,
        "percentage": percentage,
        "orderStatus": orderStatus,
      };
}

class Aligned {
  final String? productId;
  final String? alignedTo;
  final String? workerName;
  final bool? alignedStatus;
  final bool? isHelper;
  final bool? isEmbroidery;
  final String? id;

  Aligned({
    this.productId,
    this.alignedTo,
    this.workerName,
    this.alignedStatus,
    this.isHelper,
    this.isEmbroidery,
    this.id,
  });

  factory Aligned.fromRawJson(String str) => Aligned.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Aligned.fromJson(Map<String, dynamic> json) => Aligned(
        productId: json["productId"],
        alignedTo: json["alignedTo"],
        workerName: json["workerName"],
        alignedStatus: json["alignedStatus"],
        isHelper: json["isHelper"],
        isEmbroidery: json["isEmbroidery"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "alignedTo": alignedTo,
        "workerName": workerName,
        "alignedStatus": alignedStatus,
        "isHelper": isHelper,
        "isEmbroidery": isEmbroidery,
        "_id": id,
      };
}

class DeliveryStatus {
  final String? status;
  final String? productId;
  final bool? problem;
  final String? id;
  final String? editedRole;
  final String? timmer1;

  DeliveryStatus({
    this.status,
    this.productId,
    this.problem,
    this.id,
    this.editedRole,
    this.timmer1,
  });

  factory DeliveryStatus.fromRawJson(String str) => DeliveryStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DeliveryStatus.fromJson(Map<String, dynamic> json) => DeliveryStatus(
        status: json["status"],
        productId: json["productId"],
        problem: json["problem"],
        id: json["_id"],
        editedRole: json["editedRole"],
        timmer1: json["timmer1"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "productId": productId,
        "problem": problem,
        "_id": id,
        "editedRole": editedRole,
        "timmer1": timmer1,
      };
}

class QcStatus {
  final String? status;
  final String? workerId;
  final String? workerName;
  final String? productId;
  final bool? problem;
  final String? timmer;
  final String? id;
  final String? timmer1;

  QcStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
    this.timmer1,
  });

  factory QcStatus.fromRawJson(String str) => QcStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QcStatus.fromJson(Map<String, dynamic> json) => QcStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"],
        id: json["_id"],
        timmer1: json["timmer1"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer,
        "_id": id,
        "timmer1": timmer1,
      };
}

class MyOrderB2C {
  final bool? activeStatus;
  final String? id;
  final List<Product>? products;
  final String? type;
  final String? orderStatus;
  final String? expectedDelivery;
  final String? orderNumber;
  final int? totalProducts;
  final CustomerData? customerData;

  MyOrderB2C({
    this.activeStatus,
    this.id,
    this.products,
    this.type,
    this.orderStatus,
    this.expectedDelivery,
    this.orderNumber,
    this.totalProducts,
    this.customerData,
  });

  factory MyOrderB2C.fromRawJson(String str) => MyOrderB2C.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderB2C.fromJson(Map<String, dynamic> json) => MyOrderB2C(
        activeStatus: json["activeStatus"],
        id: json["_id"],
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
        type: json["type"],
        orderStatus: json["order_status"],
        expectedDelivery: json["expected_delivery"],
        orderNumber: json["order_number"],
        totalProducts: json["totalProducts"],
        customerData: json["customer_data"] == null ? null : CustomerData.fromJson(json["customer_data"]),
      );

  Map<String, dynamic> toJson() => {
        "activeStatus": activeStatus,
        "_id": id,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "type": type,
        "order_status": orderStatus,
        "expected_delivery": expectedDelivery,
        "order_number": orderNumber,
        "totalProducts": totalProducts,
        "customer_data": customerData?.toJson(),
      };
}

class CustomerData {
  final String? id;
  final String? email;
  final String? mobileNumber;

  CustomerData({
    this.id,
    this.email,
    this.mobileNumber,
  });

  factory CustomerData.fromRawJson(String str) => CustomerData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerData.fromJson(Map<String, dynamic> json) => CustomerData(
        id: json["_id"],
        email: json["email"],
        mobileNumber: json["mobileNumber"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "email": email,
        "mobileNumber": mobileNumber,
      };
}

class Product {
  final String? productId;
  final int? quantity;
  final String? id;

  Product({
    this.productId,
    this.quantity,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["product_id"],
        quantity: json["quantity"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "quantity": quantity,
        "_id": id,
      };
}
