import 'dart:convert';

class QCAlterationResponseModel {
  bool? success;
  String? message;
  String? role;
  int? totalPages;
  int? totalOfflineQuickOrders;
  int? pageNumber;
  List<List<OfflineNotAssignedProductDatum>>? offlineNotAssignedProductData;

  QCAlterationResponseModel({
    this.success,
    this.message,
    this.role,
    this.totalPages,
    this.totalOfflineQuickOrders,
    this.pageNumber,
    this.offlineNotAssignedProductData,
  });

  factory QCAlterationResponseModel.fromRawJson(String str) => QCAlterationResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QCAlterationResponseModel.fromJson(Map<String, dynamic> json) => QCAlterationResponseModel(
        success: json["success"],
        message: json["message"],
        role: json["role"],
        totalPages: json["totalPages"],
        totalOfflineQuickOrders: json["totalOfflineQuickOrders"],
        pageNumber: json["PageNumber"],
        offlineNotAssignedProductData: json["offlineNotAssignedProductData"] == null
            ? []
            : List<List<OfflineNotAssignedProductDatum>>.from(json["offlineNotAssignedProductData"]!.map((x) =>
                List<OfflineNotAssignedProductDatum>.from(x.map((x) => OfflineNotAssignedProductDatum.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "role": role,
        "totalPages": totalPages,
        "totalOfflineQuickOrders": totalOfflineQuickOrders,
        "PageNumber": pageNumber,
        "offlineNotAssignedProductData": offlineNotAssignedProductData == null
            ? []
            : List<dynamic>.from(
                offlineNotAssignedProductData!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class OfflineNotAssignedProductDatum {
  AltreationProductData? altreationProductData;
  AltreationMeasurementData? altreationMeasurementData;
  AltreationSpecialInstructionData? altreationSpecialInstructionData;
  List<BillingData>? billingData;
  List<CustomerDatum>? customerData;
  OrderInfo? orderInfo;

  OfflineNotAssignedProductDatum({
    this.altreationProductData,
    this.altreationMeasurementData,
    this.altreationSpecialInstructionData,
    this.billingData,
    this.customerData,
    this.orderInfo,
  });

  factory OfflineNotAssignedProductDatum.fromRawJson(String str) =>
      OfflineNotAssignedProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OfflineNotAssignedProductDatum.fromJson(Map<String, dynamic> json) => OfflineNotAssignedProductDatum(
        altreationProductData: json["altreationProductData"] == null
            ? null
            : AltreationProductData.fromJson(json["altreationProductData"]),
        altreationMeasurementData: json["altreationMeasurementData"] == null
            ? null
            : AltreationMeasurementData.fromJson(json["altreationMeasurementData"]),
        altreationSpecialInstructionData: json["altreationSpecialInstructionData"] == null
            ? null
            : AltreationSpecialInstructionData.fromJson(json["altreationSpecialInstructionData"]),
        billingData: _parseBillingData(json["billingData"]),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
        orderInfo: json["orderInfo"] == null ? null : OrderInfo.fromJson(json["orderInfo"]),
      );

  Map<String, dynamic> toJson() => {
        "altreationProductData": altreationProductData?.toJson(),
        "altreationMeasurementData": altreationMeasurementData?.toJson(),
        "altreationSpecialInstructionData": altreationSpecialInstructionData?.toJson(),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
        "orderInfo": orderInfo?.toJson(),
      };

  // Helper method to parse billingData which can be a List or a single Map
  static List<BillingData> _parseBillingData(dynamic billingData) {
    if (billingData == null) {
      return [];
    } else if (billingData is List) {
      return List<BillingData>.from(billingData.map((x) => BillingData.fromJson(x)));
    } else if (billingData is Map<String, dynamic>) {
      return [BillingData.fromJson(billingData)];
    } else {
      return [];
    }
  }
}

// class QCAlterationResponseModel {
//   bool? success;
//   String? message;
//   String? role;
//   int? totalPages;
//   int? totalOfflineQuickOrders;
//   int? pageNumber;
//   List<List<OfflineNotAssignedProductDatum>>? offlineNotAssignedProductData;

//   QCAlterationResponseModel({
//     this.success,
//     this.message,
//     this.role,
//     this.totalPages,
//     this.totalOfflineQuickOrders,
//     this.pageNumber,
//     this.offlineNotAssignedProductData,
//   });

//   factory QCAlterationResponseModel.fromRawJson(String str) => QCAlterationResponseModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory QCAlterationResponseModel.fromJson(Map<String, dynamic> json) => QCAlterationResponseModel(
//         success: json["success"],
//         message: json["message"],
//         role: json["role"],
//         totalPages: json["totalPages"],
//         totalOfflineQuickOrders: json["totalOfflineQuickOrders"],
//         pageNumber: json["PageNumber"],
//         offlineNotAssignedProductData: json["offlineNotAssignedProductData"] == null
//             ? []
//             : List<List<OfflineNotAssignedProductDatum>>.from(json["offlineNotAssignedProductData"]!.map((x) =>
//                 List<OfflineNotAssignedProductDatum>.from(x.map((x) => OfflineNotAssignedProductDatum.fromJson(x))))),
//       );

//   Map<String, dynamic> toJson() => {
//         "success": success,
//         "message": message,
//         "role": role,
//         "totalPages": totalPages,
//         "totalOfflineQuickOrders": totalOfflineQuickOrders,
//         "PageNumber": pageNumber,
//         "offlineNotAssignedProductData": offlineNotAssignedProductData == null
//             ? []
//             : List<dynamic>.from(
//                 offlineNotAssignedProductData!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
//       };
// }

// class OfflineNotAssignedProductDatum {
//   AltreationProductData? altreationProductData;
//   AltreationMeasurementData? altreationMeasurementData;
//   AltreationSpecialInstructionData? altreationSpecialInstructionData;
//   List<BillingData>? billingData;
//   List<CustomerDatum>? customerData;
//   OrderInfo? orderInfo;

//   OfflineNotAssignedProductDatum({
//     this.altreationProductData,
//     this.altreationMeasurementData,
//     this.altreationSpecialInstructionData,
//     this.billingData,
//     this.customerData,
//     this.orderInfo,
//   });

//   factory OfflineNotAssignedProductDatum.fromRawJson(String str) =>
//       OfflineNotAssignedProductDatum.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory OfflineNotAssignedProductDatum.fromJson(Map<String, dynamic> json) => OfflineNotAssignedProductDatum(
//         altreationProductData: json["altreationProductData"] == null
//             ? null
//             : AltreationProductData.fromJson(json["altreationProductData"]),
//         altreationMeasurementData: json["altreationMeasurementData"] == null
//             ? null
//             : AltreationMeasurementData.fromJson(json["altreationMeasurementData"]),
//         altreationSpecialInstructionData: json["altreationSpecialInstructionData"] == null
//             ? null
//             : AltreationSpecialInstructionData.fromJson(json["altreationSpecialInstructionData"]),
//         billingData: json["billingData"] == null
//             ? []
//             : json["billingData"] is List
//                 ? List<BillingData>.from(json["billingData"]!.map((x) => BillingData.fromJson(x)))
//                 : [BillingData.fromJson(json["billingData"])],
//         customerData: json["customerData"] == null
//             ? []
//             : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
//         orderInfo: json["orderInfo"] == null ? null : OrderInfo.fromJson(json["orderInfo"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "altreationProductData": altreationProductData?.toJson(),
//         "altreationMeasurementData": altreationMeasurementData?.toJson(),
//         "altreationSpecialInstructionData": altreationSpecialInstructionData?.toJson(),
//         "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
//         "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
//         "orderInfo": orderInfo?.toJson(),
//       };
// }

class AltreationMeasurementData {
  String? productId;
  List<String>? measurmentVoiceRecording;
  List<String>? measurmentSizePreference;
  String? name;
  List<Mesurment>? mesurments;
  String? id;

  AltreationMeasurementData({
    this.productId,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
    this.name,
    this.mesurments,
    this.id,
  });

  factory AltreationMeasurementData.fromRawJson(String str) => AltreationMeasurementData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AltreationMeasurementData.fromJson(Map<String, dynamic> json) => AltreationMeasurementData(
        productId: json["productId"],
        measurmentVoiceRecording: _toStringList(json["MeasurmentVoiceRecording"]),
        measurmentSizePreference: _toStringList(json["MeasurmentSizePreference"]),
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "MeasurmentVoiceRecording": measurmentVoiceRecording == null ? [] : measurmentVoiceRecording,
        "MeasurmentSizePreference": measurmentSizePreference == null ? [] : measurmentSizePreference,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

// Coerce dynamic to List<String>, handling single String or List inputs.
List<String> _toStringList(dynamic value) {
  if (value == null) return <String>[];
  if (value is List) {
    return value
        .where((e) => e != null)
        .map((e) => e.toString())
        .where((s) => s.trim().isNotEmpty)
        .toList();
  }
  final s = value.toString().trim();
  if (s.isEmpty || s.toLowerCase() == 'null' || s == '-' || s.toUpperCase() == 'NA' || s.toUpperCase() == 'N/A') {
    return <String>[];
  }
  if (s.contains(',')) {
    return s.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  }
  return <String>[s];
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  dynamic customerOwnMeasurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? id;

  Mesurment({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.customerOwnMeasurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.id,
  });

  factory Mesurment.fromRawJson(String str) => Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "_id": id,
      };
}

class AltreationProductData {
  String? name;
  List<Category>? categories;
  String? id;

  AltreationProductData({
    this.name,
    this.categories,
    this.id,
  });

  factory AltreationProductData.fromRawJson(String str) => AltreationProductData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AltreationProductData.fromJson(Map<String, dynamic> json) => AltreationProductData(
        name: json["name"],
        categories:
            json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Category {
  String? name;
  List<Alteration>? alteration;
  String? id;

  Category({
    this.name,
    this.alteration,
    this.id,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        alteration: json["alteration"] == null
            ? []
            : List<Alteration>.from(json["alteration"]!.map((x) => Alteration.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "alteration": alteration == null ? [] : List<dynamic>.from(alteration!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Alteration {
  List<String>? alterationFrontImage;
  List<String>? alterationBackImage;
  String? id;

  Alteration({
    this.alterationFrontImage,
    this.alterationBackImage,
    this.id,
  });

  factory Alteration.fromRawJson(String str) => Alteration.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Alteration.fromJson(Map<String, dynamic> json) => Alteration(
        alterationFrontImage:
            json["alterationFrontImage"] == null ? [] : List<String>.from(json["alterationFrontImage"]!.map((x) => x)),
        alterationBackImage:
            json["alterationBackImage"] == null ? [] : List<String>.from(json["alterationBackImage"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "alterationFrontImage":
            alterationFrontImage == null ? [] : List<dynamic>.from(alterationFrontImage!.map((x) => x)),
        "alterationBackImage":
            alterationBackImage == null ? [] : List<dynamic>.from(alterationBackImage!.map((x) => x)),
        "_id": id,
      };
}

class AltreationSpecialInstructionData {
  String? productId;
  String? name;
  List<SpecialInstruction>? specialInstructions;
  String? id;

  AltreationSpecialInstructionData({
    this.productId,
    this.name,
    this.specialInstructions,
    this.id,
  });

  factory AltreationSpecialInstructionData.fromRawJson(String str) =>
      AltreationSpecialInstructionData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AltreationSpecialInstructionData.fromJson(Map<String, dynamic> json) => AltreationSpecialInstructionData(
        productId: json["productId"],
        name: json["name"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
        "_id": id,
      };
}

class SpecialInstruction {
  List<String>? instructionPhoto;
  List<String>? instructionNotes;
  List<String>? instructionVoice;
  List<String>? instructionHandNotes;
  String? id;

  SpecialInstruction({
    this.instructionPhoto,
    this.instructionNotes,
    this.instructionVoice,
    this.instructionHandNotes,
    this.id,
  });

  factory SpecialInstruction.fromRawJson(String str) => SpecialInstruction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecialInstruction.fromJson(Map<String, dynamic> json) => SpecialInstruction(
        instructionPhoto:
            json["instructionPhoto"] == null ? [] : List<String>.from(json["instructionPhoto"]!.map((x) => x)),
        instructionNotes:
            json["instructionNotes"] == null ? [] : List<String>.from(json["instructionNotes"]!.map((x) => x)),
        instructionVoice:
            json["instructionVoice"] == null ? [] : List<String>.from(json["instructionVoice"]!.map((x) => x)),
        instructionHandNotes:
            json["instructionHandNotes"] == null ? [] : List<String>.from(json["instructionHandNotes"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "instructionPhoto": instructionPhoto == null ? [] : List<dynamic>.from(instructionPhoto!.map((x) => x)),
        "instructionNotes": instructionNotes == null ? [] : List<dynamic>.from(instructionNotes!.map((x) => x)),
        "instructionVoice": instructionVoice == null ? [] : List<dynamic>.from(instructionVoice!.map((x) => x)),
        "instructionHandNotes":
            instructionHandNotes == null ? [] : List<dynamic>.from(instructionHandNotes!.map((x) => x)),
        "_id": id,
      };
}

class BillingData {
  String? id;
  String? storeId;
  String? customerId;
  List<CustomersSection>? customersSection;
  List<OrderSection>? orderSection;
  List<CoastSection>? coastSection;
  String? createdAt;
  String? updatedAt;
  int? v;

  BillingData({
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

  factory BillingData.fromRawJson(String str) => BillingData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillingData.fromJson(Map<String, dynamic> json) => BillingData(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        customersSection: json["CustomersSection"] == null
            ? []
            : List<CustomersSection>.from(json["CustomersSection"]!.map((x) => CustomersSection.fromJson(x))),
        orderSection: json["OrderSection"] == null
            ? []
            : List<OrderSection>.from(json["OrderSection"]!.map((x) => OrderSection.fromJson(x))),
        coastSection: json["CoastSection"] == null
            ? []
            : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : json["createdAt"],
        updatedAt: json["updatedAt"] == null ? null : json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "CustomersSection":
            customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x.toJson())),
        "OrderSection": orderSection == null ? [] : List<dynamic>.from(orderSection!.map((x) => x.toJson())),
        "CoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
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
  String? deliveryDate;
  String? alternationDate;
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
        couponAmount: json["CouponAmount"] == null ? null : json["CouponAmount"].toString(),
        cgst: json["Cgst"] == null ? null : json["Cgst"].toString(),
        sgst: json["Sgst"] == null ? null : json["Sgst"].toString(),
        totalAmount: json["TotalAmount"] == null ? null : json["TotalAmount"].toString(),
        paymentAdvance: json["PaymentAdvance"] == null ? null : json["PaymentAdvance"].toString(),
        pendingAmount: json["PendingAmount"] == null ? null : json["PendingAmount"].toString(),
        deliveryDate: json["DeliveryDate"] == null ? null : json["DeliveryDate"],
        alternationDate: json["AlternationDate"] == null ? null : json["AlternationDate"],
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
        "DeliveryDate": deliveryDate,
        "AlternationDate": alternationDate,
        "Invoice": invoice,
        "Measurements": measurements,
        "StylesAndFabrics": stylesAndFabrics,
        "_id": id,
      };
}

class CustomersSection {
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
  String? invoiceDate;
  String? shippingAddress;
  String? billingAddress;
  String? placeOfSupply;
  bool? urgentOrder;
  String? id;

  CustomersSection({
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

  factory CustomersSection.fromRawJson(String str) => CustomersSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomersSection.fromJson(Map<String, dynamic> json) => CustomersSection(
        customerName: json["customerName"],
        gender: json["gender"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        dateOfBirth: json["dateOfBirth"] == null ? null : json["dateOfBirth"],
        country: json["country"],
        gstTreatment: json["GstTreatment"],
        business: json["Business"],
        gstIn: json["GstIn"],
        invoiceNumber: json["InvoiceNumber"],
        invoiceDate: json["InvoiceDate"] == null ? null : json["InvoiceDate"],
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
        "InvoiceDate": invoiceDate,
        "ShippingAddress": shippingAddress,
        "BillingAddress": billingAddress,
        "placeOfSupply": placeOfSupply,
        "UrgentOrder": urgentOrder,
        "_id": id,
      };
}

class OrderSection {
  CustomizedProduct? customizedProduct;
  String? id;
  List<ReadymadeAccessory>? readymadeAccessories;
  ReadymadeProduct? readymadeProduct;

  OrderSection({
    this.customizedProduct,
    this.id,
    this.readymadeAccessories,
    this.readymadeProduct,
  });

  factory OrderSection.fromRawJson(String str) => OrderSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderSection.fromJson(Map<String, dynamic> json) => OrderSection(
        customizedProduct:
            json["CustomizedProduct"] == null ? null : CustomizedProduct.fromJson(json["CustomizedProduct"]),
        id: json["_id"],
        readymadeAccessories: json["ReadymadeAccessories"] == null
            ? []
            : List<ReadymadeAccessory>.from(json["ReadymadeAccessories"]!.map((x) => ReadymadeAccessory.fromJson(x))),
        readymadeProduct: json["ReadymadeProduct"] == null ? null : ReadymadeProduct.fromJson(json["ReadymadeProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "CustomizedProduct": customizedProduct?.toJson(),
        "_id": id,
        "ReadymadeAccessories":
            readymadeAccessories == null ? [] : List<dynamic>.from(readymadeAccessories!.map((x) => x.toJson())),
        "ReadymadeProduct": readymadeProduct?.toJson(),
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

class ReadymadeAccessory {
  String? accessorieId;
  String? id;

  ReadymadeAccessory({
    this.accessorieId,
    this.id,
  });

  factory ReadymadeAccessory.fromRawJson(String str) => ReadymadeAccessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeAccessory.fromJson(Map<String, dynamic> json) => ReadymadeAccessory(
        accessorieId: json["accessorieId"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "accessorieId": accessorieId,
        "_id": id,
      };
}

class ReadymadeProduct {
  String? readymadeProductId;

  ReadymadeProduct({
    this.readymadeProductId,
  });

  factory ReadymadeProduct.fromRawJson(String str) => ReadymadeProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProduct.fromJson(Map<String, dynamic> json) => ReadymadeProduct(
        readymadeProductId: json["readymadeProductId"],
      );

  Map<String, dynamic> toJson() => {
        "readymadeProductId": readymadeProductId,
      };
}

class CustomerDatum {
  String? id;
  String? storeId;
  String? customerName;
  String? gender;
  String? dateOfBirth;
  String? country;
  String? phoneNumber;
  String? alternatePhoneNumber;
  String? email;
  String? address;
  String? createdAt;
  String? updatedAt;
  int? v;
  String? customerFront;
  String? customerBack;
  String? customerSide;

  CustomerDatum({
    this.id,
    this.storeId,
    this.customerName,
    this.gender,
    this.dateOfBirth,
    this.country,
    this.phoneNumber,
    this.alternatePhoneNumber,
    this.email,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.customerFront,
    this.customerBack,
    this.customerSide,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth: json["dateOfBirth"] == null ? null : json["dateOfBirth"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        createdAt: json["createdAt"] == null ? null : json["createdAt"],
        updatedAt: json["updatedAt"] == null ? null : json["updatedAt"],
        v: json["__v"],
        customerFront: json["customerFront"],
        customerBack: json["customerBack"],
        customerSide: json["customerSide"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerName": customerName,
        "gender": gender,
        "dateOfBirth": dateOfBirth,
        "country": country,
        "phoneNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "address": address,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "customerFront": customerFront,
        "customerBack": customerBack,
        "customerSide": customerSide,
      };
}

class OrderInfo {
  String? id;
  String? storeId;
  String? orderNumber;
  bool? status;
  String? markedStatus;
  String? customerId;
  List<Aligned>? aligned;
  List<NotAssignedProductId>? notAssignedProductIds;
  List<RStatus>? cutterStatus;
  List<RStatus>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  List<dynamic>? qcStatus;
  List<dynamic>? stylishStatus;
  String? productAlterationId;

  OrderInfo({
    this.id,
    this.storeId,
    this.orderNumber,
    this.status,
    this.markedStatus,
    this.customerId,
    this.aligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.stitchingStatus,
    this.qcStatus,
    this.stylishStatus,
    this.productAlterationId,
  });

  factory OrderInfo.fromRawJson(String str) => OrderInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderInfo.fromJson(Map<String, dynamic> json) => OrderInfo(
        id: json["_id"],
        storeId: json["storeID"],
        orderNumber: json["orderNumber"],
        status: json["status"],
        markedStatus: json["markedStatus"],
        customerId: json["customerID"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<NotAssignedProductId>.from(
                json["notAssignedProductIds"]!.map((x) => NotAssignedProductId.fromJson(x))),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<RStatus>.from(json["cutterStatus"]!.map((x) => RStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null
            ? []
            : List<RStatus>.from(json["mastertailorStatus"]!.map((x) => RStatus.fromJson(x))),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        qcStatus: json["QCStatus"] == null ? [] : List<dynamic>.from(json["QCStatus"]!.map((x) => x)),
        stylishStatus: json["stylishStatus"] == null ? [] : List<dynamic>.from(json["stylishStatus"]!.map((x) => x)),
        productAlterationId: json["ProductAlterationID"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "orderNumber": orderNumber,
        "status": status,
        "markedStatus": markedStatus,
        "customerID": customerId,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x.toJson())),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus":
            mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x.toJson())),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "stylishStatus": stylishStatus == null ? [] : List<dynamic>.from(stylishStatus!.map((x) => x)),
        "ProductAlterationID": productAlterationId,
      };
}

class Aligned {
  String? productId;
  String? alignedTo;
  String? workerName;
  bool? alignedStatus;
  String? id;

  Aligned({
    this.productId,
    this.alignedTo,
    this.workerName,
    this.alignedStatus,
    this.id,
  });

  factory Aligned.fromRawJson(String str) => Aligned.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Aligned.fromJson(Map<String, dynamic> json) => Aligned(
        productId: json["productId"],
        alignedTo: json["alignedTo"],
        workerName: json["workerName"],
        alignedStatus: json["alignedStatus"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "alignedTo": alignedTo,
        "workerName": workerName,
        "alignedStatus": alignedStatus,
        "_id": id,
      };
}

class RStatus {
  String? status;
  String? workerId;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;
  DateTime? timmer1;

  RStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
    this.timmer1,
  });

  factory RStatus.fromRawJson(String str) => RStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RStatus.fromJson(Map<String, dynamic> json) => RStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"] == null ? null : DateTime.parse(json["timmer"]),
        id: json["_id"],
        timmer1: json["timmer1"] == null ? null : DateTime.parse(json["timmer1"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
        "timmer1": timmer1?.toIso8601String(),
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
