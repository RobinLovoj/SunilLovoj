import 'dart:convert';

class StylistCompleteOrderResponse {
  bool? success;
  String? message;
  StylistCompleteOrderData? data;

  StylistCompleteOrderResponse({
    this.success,
    this.message,
    this.data,
  });

  factory StylistCompleteOrderResponse.fromRawJson(String str) =>
      StylistCompleteOrderResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistCompleteOrderResponse.fromJson(Map<String, dynamic> json) => StylistCompleteOrderResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : StylistCompleteOrderData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class StylistCompleteOrderData {
  String? customerId;
  List<Product>? products;
  List<dynamic>? appointmentIds;
  String? type;
  String? totalAmount;
  String? tax;
  String? orderNumber;
  String? paymentStatus;
  String? orderStatus;
  dynamic paymentId;
  String? addressId;
  String? amountDue;
  String? amountPaid;
  String? stylistId;
  String? advancePaymentTransactionId;
  String? expectedDelivery;
  String? createdBy;
  String? id;
  String? createdAt;
  String? updatedAt;
  int? v;

  StylistCompleteOrderData({
    this.customerId,
    this.products,
    this.appointmentIds,
    this.type,
    this.totalAmount,
    this.tax,
    this.orderNumber,
    this.paymentStatus,
    this.orderStatus,
    this.paymentId,
    this.addressId,
    this.amountDue,
    this.amountPaid,
    this.stylistId,
    this.advancePaymentTransactionId,
    this.expectedDelivery,
    this.createdBy,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory StylistCompleteOrderData.fromRawJson(String str) => StylistCompleteOrderData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistCompleteOrderData.fromJson(Map<String, dynamic> json) => StylistCompleteOrderData(
        customerId: json["customer_id"],
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
        appointmentIds:
            json["appointment_ids"] == null ? [] : List<dynamic>.from(json["appointment_ids"]!.map((x) => x)),
        type: json["type"],
        orderNumber: json['order_number'],
        totalAmount: json["total_amount"].toString(),
        tax: json["tax"].toString(),
        paymentStatus: json["payment_status"],
        orderStatus: json["order_status"],
        paymentId: json["payment_id"],
        addressId: json["address_id"],
        amountDue: json["amount_due"].toString(),
        amountPaid: json["amount_paid"].toString(),
        stylistId: json["stylist_id"],
        advancePaymentTransactionId: json["advance_payment_transaction_id"],
        expectedDelivery: json["expected_delivery"],
        createdBy: json["created_by"],
        id: json["_id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "customer_id": customerId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "appointment_ids": appointmentIds == null ? [] : List<dynamic>.from(appointmentIds!.map((x) => x)),
        "type": type,
        "total_amount": totalAmount,
        "order_number": orderNumber,
        "tax": tax,
        "payment_status": paymentStatus,
        "order_status": orderStatus,
        "payment_id": paymentId,
        "address_id": addressId,
        "amount_due": amountDue,
        "amount_paid": amountPaid,
        "stylist_id": stylistId,
        "advance_payment_transaction_id": advancePaymentTransactionId,
        "expected_delivery": expectedDelivery,
        "created_by": createdBy,
        "_id": id,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}

class Product {
  String? productId;
  int? quantity;
  String? id;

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
