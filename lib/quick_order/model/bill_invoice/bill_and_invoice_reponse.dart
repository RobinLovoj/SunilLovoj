import 'dart:convert';

class BillandInvoiceResponse {
  bool? status;
  String? message;
  OrderStatus? orderStatus;
  SavedInvoice? savedInvoice;

  BillandInvoiceResponse({
    this.status,
    this.message,
    this.orderStatus,
    this.savedInvoice,
  });

  factory BillandInvoiceResponse.fromRawJson(String str) => BillandInvoiceResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillandInvoiceResponse.fromJson(Map<String, dynamic> json) => BillandInvoiceResponse(
        status: json["status"],
        message: json["message"],
        orderStatus: json["orderStatus"] == null ? null : OrderStatus.fromJson(json["orderStatus"]),
        savedInvoice: json["savedInvoice"] == null ? null : SavedInvoice.fromJson(json["savedInvoice"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "orderStatus": orderStatus?.toJson(),
        "savedInvoice": savedInvoice?.toJson(),
      };
}

class OrderStatus {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? specialIntructionId;
  String? constrastId;
  String? markedStatus;
  String? orderNumber;
  String? readyMadeProductId;
  String? billInvoiceId;
  String? readyMadeAccessoriesId;

  OrderStatus({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.measurementId,
    this.specialIntructionId,
    this.constrastId,
    this.markedStatus,
    this.orderNumber,
    this.readyMadeProductId,
    this.billInvoiceId,
    this.readyMadeAccessoriesId,
  });

  factory OrderStatus.fromRawJson(String str) => OrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
        specialIntructionId: json["specialIntructionID"],
        constrastId: json["constrastID"],
        markedStatus: json["markedStatus"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        readyMadeProductId: json["readyMadeProductID"],
        billInvoiceId: json["billInvoiceID"],
        readyMadeAccessoriesId: json["readyMadeAccessoriesID"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "status": status,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "specialIntructionID": specialIntructionId,
        "constrastID": constrastId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
        "readyMadeProductID": readyMadeProductId,
        "billInvoiceID": billInvoiceId,
        "readyMadeAccessoriesID": readyMadeAccessoriesId,
      };
}

class SavedInvoice {
  String? storeId;
  String? customerId;
  List<CoastSection>? coastSection;
  String? id;
  List<dynamic>? customersSection;
  List<dynamic>? orderSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SavedInvoice({
    this.storeId,
    this.customerId,
    this.coastSection,
    this.id,
    this.customersSection,
    this.orderSection,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedInvoice.fromRawJson(String str) => SavedInvoice.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedInvoice.fromJson(Map<String, dynamic> json) => SavedInvoice(
        storeId: json["storeId"],
        customerId: json["customerId"],
        coastSection: json["CoastSection"] == null
            ? []
            : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        id: json["_id"],
        customersSection:
            json["CustomersSection"] == null ? [] : List<dynamic>.from(json["CustomersSection"]!.map((x) => x)),
        orderSection: json["OrderSection"] == null ? [] : List<dynamic>.from(json["OrderSection"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "CoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "_id": id,
        "CustomersSection": customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x)),
        "OrderSection": orderSection == null ? [] : List<dynamic>.from(orderSection!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class CoastSection {
  bool? pickupFromStore;
  bool? deliveryAddress;
  String? deliveryCoast;
  String? coupon;
  String? subTotal;
  String? deliveryCharges;
  String? couponAmount;
  String? cgst;
  String? sgst;
  String? totalAmount;
  String? paymentAdvance;
  String? pendingAmount;
  DateTime? deliveryDate;
  DateTime? alternationDate;
  bool? invoice;
  bool? measurements;
  bool? stylesAndFabrics;
  String? id;

  CoastSection({
    this.pickupFromStore,
    this.deliveryAddress,
    this.deliveryCoast,
    this.coupon,
    this.subTotal,
    this.deliveryCharges,
    this.couponAmount,
    this.cgst,
    this.sgst,
    this.totalAmount,
    this.paymentAdvance,
    this.pendingAmount,
    this.deliveryDate,
    this.alternationDate,
    this.invoice,
    this.measurements,
    this.stylesAndFabrics,
    this.id,
  });

  factory CoastSection.fromRawJson(String str) => CoastSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CoastSection.fromJson(Map<String, dynamic> json) => CoastSection(
        pickupFromStore: json["PickupFromStore"],
        deliveryAddress: json["DeliveryAddress"],
        deliveryCoast: json["DeliveryCoast"] == null ? null : json["DeliveryCoast"].toString(),
        coupon: json["Coupon"],
        subTotal: json["SubTotal"] == null ? null : json["SubTotal"].toString(),
        deliveryCharges: json["DeliveryCharges"] == null ? null : json["DeliveryCharges"].toString(),
        couponAmount: json["CouponAmount"] == null ? null : json['CouponAmount'].toString(),
        cgst: json["Cgst"] == null ? null : json["Cgst"].toString(),
        sgst: json["Sgst"] == null ? null : json['Sgst'].toString(),
        totalAmount: json["TotalAmount"] == null ? null : json['TotalAmount'].toString(),
        paymentAdvance: json["PaymentAdvance"] == null ? null : json["PaymentAdvance"].toString(),
        pendingAmount: json["PendingAmount"] == null ? null : json["PendingAmount"].toString(),
        deliveryDate: json["DeliveryDate"] == null ? null : DateTime.parse(json["DeliveryDate"]),
        alternationDate: json["AlternationDate"] == null ? null : DateTime.parse(json["AlternationDate"]),
        invoice: json["Invoice"],
        measurements: json["Measurements"],
        stylesAndFabrics: json["StylesAndFabrics"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "PickupFromStore": pickupFromStore,
        "DeliveryAddress": deliveryAddress,
        "DeliveryCoast": deliveryCoast,
        "Coupon": coupon,
        "SubTotal": subTotal,
        "DeliveryCharges": deliveryCharges,
        "CouponAmount": couponAmount,
        "Cgst": cgst,
        "Sgst": sgst,
        "TotalAmount": totalAmount,
        "PaymentAdvance": paymentAdvance,
        "PendingAmount": pendingAmount,
        "DeliveryDate": deliveryDate?.toIso8601String(),
        "AlternationDate": alternationDate?.toIso8601String(),
        "Invoice": invoice,
        "Measurements": measurements,
        "StylesAndFabrics": stylesAndFabrics,
        "_id": id,
      };
}
