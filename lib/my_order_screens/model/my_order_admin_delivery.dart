import 'dart:convert';

class MyOrderAdminDeliveryResponse {
  String? message;
  UpdatedQuickOrderStatus? updatedQuickOrderStatus;
  UpdatedInvoice? updatedInvoice;

  MyOrderAdminDeliveryResponse({
    this.message,
    this.updatedQuickOrderStatus,
    this.updatedInvoice,
  });

  factory MyOrderAdminDeliveryResponse.fromRawJson(String str) => MyOrderAdminDeliveryResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderAdminDeliveryResponse.fromJson(Map<String, dynamic> json) => MyOrderAdminDeliveryResponse(
        message: json["message"],
        updatedQuickOrderStatus: json["updatedQuickOrderStatus"] == null ? null : UpdatedQuickOrderStatus.fromJson(json["updatedQuickOrderStatus"]),
        updatedInvoice: json["updatedInvoice"] == null ? null : UpdatedInvoice.fromJson(json["updatedInvoice"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "updatedQuickOrderStatus": updatedQuickOrderStatus?.toJson(),
        "updatedInvoice": updatedInvoice?.toJson(),
      };
}

class UpdatedInvoice {
  String? previousPendingAmount;
  String? newPendingAmount;
  InvoiceData? invoiceData;

  UpdatedInvoice({
    this.previousPendingAmount,
    this.newPendingAmount,
    this.invoiceData,
  });

  factory UpdatedInvoice.fromRawJson(String str) => UpdatedInvoice.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedInvoice.fromJson(Map<String, dynamic> json) => UpdatedInvoice(
        previousPendingAmount: json["previousPendingAmount"] != null ? json["previousPendingAmount"].toString() : null,
        newPendingAmount: json["newPendingAmount"] != null ? json["newPendingAmount"].toString() : null,
        invoiceData: json["invoiceData"] == null ? null : InvoiceData.fromJson(json["invoiceData"]),
      );

  Map<String, dynamic> toJson() => {
        "previousPendingAmount": previousPendingAmount,
        "newPendingAmount": newPendingAmount,
        "invoiceData": invoiceData?.toJson(),
      };
}

class InvoiceData {
  String? id;
  String? storeId;
  String? customerId;
  List<MADCustomersSection>? customersSection;
  List<MADOrderSection>? orderSection;
  List<MADCoastSection>? coastSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  InvoiceData({
    this.id,
    this.storeId,
    this.customerId,
    this.customersSection,
    this.orderSection,
    this.coastSection,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory InvoiceData.fromRawJson(String str) => InvoiceData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory InvoiceData.fromJson(Map<String, dynamic> json) => InvoiceData(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        customersSection: json["MADCustomersSection"] == null ? [] : List<MADCustomersSection>.from(json["MADCustomersSection"]!.map((x) => MADCustomersSection.fromJson(x))),
        orderSection: json["MADOrderSection"] == null ? [] : List<MADOrderSection>.from(json["MADOrderSection"]!.map((x) => MADOrderSection.fromJson(x))),
        coastSection: json["MADCoastSection"] == null ? [] : List<MADCoastSection>.from(json["MADCoastSection"]!.map((x) => MADCoastSection.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "MADCustomersSection": customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x.toJson())),
        "MADOrderSection": orderSection == null ? [] : List<dynamic>.from(orderSection!.map((x) => x.toJson())),
        "MADCoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class MADCoastSection {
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

  MADCoastSection({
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

  factory MADCoastSection.fromRawJson(String str) => MADCoastSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MADCoastSection.fromJson(Map<String, dynamic> json) => MADCoastSection(
        pickupFromStore: json["PickupFromStore"],
        deliveryAddress: json["DeliveryAddress"],
        deliveryCoast: json["DeliveryCoast"] != null ? json["DeliveryCoast"].toString() : null,
        coupon: json["Coupon"] != null ? json['Coupon'].toString() : null,
        subTotal: json["SubTotal"] != null ? json['SubTotal'].toString() : null,
        deliveryCharges: json["DeliveryCharges"] != null ? json['DeliveryCharges'].toString() : null,
        couponAmount: json["CouponAmount"] != null ? json['CouponAmount'].toString() : null,
        cgst: json["Cgst"] != null ? json['Cgst'].toString() : null,
        sgst: json["Sgst"] != null ? json['Sgst'].toString() : null,
        totalAmount: json["TotalAmount"] != null ? json['TotalAmount'].toString() : null,
        paymentAdvance: json["PaymentAdvance"] != null ? json['PaymentAdvance'].toString() : null,
        pendingAmount: json["PendingAmount"] != null ? json['PendingAmount'].toString() : null,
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

class MADCustomersSection {
  String? customerName;
  String? gender;
  String? email;
  String? phoneNumber;
  String? dateOfBirth;
  String? country;
  bool? gstTreatment;
  dynamic business;
  String? gstIn;
  String? invoiceNumber;
  DateTime? invoiceDate;
  String? shippingAddress;
  String? billingAddress;
  String? placeOfSupply;
  bool? urgentOrder;
  String? id;

  MADCustomersSection({
    this.customerName,
    this.gender,
    this.email,
    this.phoneNumber,
    this.dateOfBirth,
    this.country,
    this.gstTreatment,
    this.business,
    this.gstIn,
    this.invoiceNumber,
    this.invoiceDate,
    this.shippingAddress,
    this.billingAddress,
    this.placeOfSupply,
    this.urgentOrder,
    this.id,
  });

  factory MADCustomersSection.fromRawJson(String str) => MADCustomersSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MADCustomersSection.fromJson(Map<String, dynamic> json) => MADCustomersSection(
        customerName: json["customerName"],
        gender: json["gender"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().isEmpty ? null : json["dateOfBirth"],
        country: json["country"],
        gstTreatment: json["GstTreatment"],
        business: json["Business"],
        gstIn: json["GstIn"],
        invoiceNumber: json["InvoiceNumber"],
        invoiceDate: json["InvoiceDate"] == null ? null : DateTime.parse(json["InvoiceDate"]),
        shippingAddress: json["ShippingAddress"],
        billingAddress: json["BillingAddress"],
        placeOfSupply: json["placeOfSupply"],
        urgentOrder: json["UrgentOrder"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "customerName": customerName,
        "gender": gender,
        "email": email,
        "phoneNumber": phoneNumber,
        "dateOfBirth": dateOfBirth,
        "country": country,
        "GstTreatment": gstTreatment,
        "Business": business,
        "GstIn": gstIn,
        "InvoiceNumber": invoiceNumber,
        "InvoiceDate": invoiceDate?.toIso8601String(),
        "ShippingAddress": shippingAddress,
        "BillingAddress": billingAddress,
        "placeOfSupply": placeOfSupply,
        "UrgentOrder": urgentOrder,
        "_id": id,
      };
}

class MADOrderSection {
  CustomizedProduct? customizedProduct;
  String? id;
  List<dynamic>? readymadeAccessories;

  MADOrderSection({
    this.customizedProduct,
    this.id,
    this.readymadeAccessories,
  });

  factory MADOrderSection.fromRawJson(String str) => MADOrderSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MADOrderSection.fromJson(Map<String, dynamic> json) => MADOrderSection(
        customizedProduct: json["CustomizedProduct"] == null ? null : CustomizedProduct.fromJson(json["CustomizedProduct"]),
        id: json["_id"],
        readymadeAccessories: json["ReadymadeAccessories"] == null ? [] : List<dynamic>.from(json["ReadymadeAccessories"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "CustomizedProduct": customizedProduct?.toJson(),
        "_id": id,
        "ReadymadeAccessories": readymadeAccessories == null ? [] : List<dynamic>.from(readymadeAccessories!.map((x) => x)),
      };
}

class CustomizedProduct {
  String? productId;

  CustomizedProduct({
    this.productId,
  });

  factory CustomizedProduct.fromRawJson(String str) => CustomizedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomizedProduct.fromJson(Map<String, dynamic> json) => CustomizedProduct(
        productId: json["productId"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
      };
}

class UpdatedQuickOrderStatus {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  bool? activeStatus;
  List<dynamic>? aligned;
  List<dynamic>? reAligned;
  List<NotAssignedProductId>? notAssignedProductIds;
  List<dynamic>? cutterStatus;
  List<dynamic>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  List<dynamic>? qcStatus;
  List<DeliveryStatus>? deliveryStatus;
  List<dynamic>? stylishStatus;
  List<dynamic>? adminStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? billInvoiceId;
  String? markedStatus;
  String? orderNumber;

  UpdatedQuickOrderStatus({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.status,
    this.activeStatus,
    this.aligned,
    this.reAligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.stitchingStatus,
    this.qcStatus,
    this.deliveryStatus,
    this.stylishStatus,
    this.adminStatus,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.measurementId,
    this.billInvoiceId,
    this.markedStatus,
    this.orderNumber,
  });

  factory UpdatedQuickOrderStatus.fromRawJson(String str) => UpdatedQuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedQuickOrderStatus.fromJson(Map<String, dynamic> json) => UpdatedQuickOrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<dynamic>.from(json["aligned"]!.map((x) => x)),
        reAligned: json["reAligned"] == null ? [] : List<dynamic>.from(json["reAligned"]!.map((x) => x)),
        notAssignedProductIds:
            json["notAssignedProductIds"] == null ? [] : List<NotAssignedProductId>.from(json["notAssignedProductIds"]!.map((x) => NotAssignedProductId.fromJson(x))),
        cutterStatus: json["cutterStatus"] == null ? [] : List<dynamic>.from(json["cutterStatus"]!.map((x) => x)),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        qcStatus: json["QCStatus"] == null ? [] : List<dynamic>.from(json["QCStatus"]!.map((x) => x)),
        deliveryStatus: json["deliveryStatus"] == null ? [] : List<DeliveryStatus>.from(json["deliveryStatus"]!.map((x) => DeliveryStatus.fromJson(x))),
        stylishStatus: json["stylishStatus"] == null ? [] : List<dynamic>.from(json["stylishStatus"]!.map((x) => x)),
        adminStatus: json["adminStatus"] == null ? [] : List<dynamic>.from(json["adminStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
        billInvoiceId: json["billInvoiceID"],
        markedStatus: json["markedStatus"],
        orderNumber: json["orderNumber"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "status": status,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x)),
        "reAligned": reAligned == null ? [] : List<dynamic>.from(reAligned!.map((x) => x)),
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x.toJson())),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x)),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x.toJson())),
        "stylishStatus": stylishStatus == null ? [] : List<dynamic>.from(stylishStatus!.map((x) => x)),
        "adminStatus": adminStatus == null ? [] : List<dynamic>.from(adminStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "billInvoiceID": billInvoiceId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
      };
}

class DeliveryStatus {
  String? status;
  String? productId;
  bool? problem;
  String? id;

  DeliveryStatus({
    this.status,
    this.productId,
    this.problem,
    this.id,
  });

  factory DeliveryStatus.fromRawJson(String str) => DeliveryStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DeliveryStatus.fromJson(Map<String, dynamic> json) => DeliveryStatus(
        status: json["status"],
        productId: json["productId"],
        problem: json["problem"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "productId": productId,
        "problem": problem,
        "_id": id,
      };
}

class NotAssignedProductId {
  String? productId;
  String? id;

  NotAssignedProductId({
    this.productId,
    this.id,
  });

  factory NotAssignedProductId.fromRawJson(String str) => NotAssignedProductId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotAssignedProductId.fromJson(Map<String, dynamic> json) => NotAssignedProductId(
        productId: json["productId"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "_id": id,
      };
}
