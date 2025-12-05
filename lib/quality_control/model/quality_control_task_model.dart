import 'dart:convert';

class QualityControlTaskResponseModel {
  bool? success;
  String? message;
  String? role;
  int? totalOfflineQuickOrders;
  int? totalOnlineQuickOrders;
  int? totalPages;
  int? pageNumber;
  List<List<IneNotAssignedProductDatum>>? offlineNotAssignedProductData;
  List<List<IneNotAssignedProductDatum>>? onineNotAssignedProductData;

  QualityControlTaskResponseModel({
    this.success,
    this.message,
    this.role,
    this.totalOfflineQuickOrders,
    this.totalOnlineQuickOrders,
    this.totalPages,
    this.pageNumber,
    this.offlineNotAssignedProductData,
    this.onineNotAssignedProductData,
  });

  factory QualityControlTaskResponseModel.fromRawJson(String str) =>
      QualityControlTaskResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QualityControlTaskResponseModel.fromJson(Map<String, dynamic> json) {
    List<List<IneNotAssignedProductDatum>> _parseNested(dynamic v) {
      final List<List<IneNotAssignedProductDatum>> result = [];
      if (v == null) return result;
      try {
        if (v is List) {
          for (final outer in v) {
            if (outer is List) {
              final inner = outer
                  .whereType<dynamic>()
                  .map((e) => e is Map<String, dynamic>
                      ? IneNotAssignedProductDatum.fromJson(e)
                      : IneNotAssignedProductDatum.fromJson(Map<String, dynamic>.from(e as Map)))
                  .toList();
              result.add(inner);
            } else if (outer is Map) {
              // Single object instead of list
              result.add([IneNotAssignedProductDatum.fromJson(Map<String, dynamic>.from(outer))]);
            }
          }
        } else if (v is Map) {
          // Some APIs send a map of arrays/objects; flatten values
          final List<IneNotAssignedProductDatum> inner = [];
          v.forEach((_, value) {
            if (value is List) {
              inner.addAll(value.whereType<Map>().map((m) => IneNotAssignedProductDatum.fromJson(Map<String, dynamic>.from(m))));
            } else if (value is Map) {
              inner.add(IneNotAssignedProductDatum.fromJson(Map<String, dynamic>.from(value)));
            }
          });
          if (inner.isNotEmpty) result.add(inner);
        }
      } catch (_) {}
      return result;
    }

    return QualityControlTaskResponseModel(
      success: json["success"],
      message: json["message"],
      role: json["role"],
      totalOfflineQuickOrders: json["totalOfflineQuickOrders"],
      totalOnlineQuickOrders: json["totalOnlineQuickOrders"],
      totalPages: json["totalPages"],
      pageNumber: json["PageNumber"],
      offlineNotAssignedProductData: _parseNested(json["offlineNotAssignedProductData"]),
      onineNotAssignedProductData: _parseNested(json["onineNotAssignedProductData"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "role": role,
        "totalOfflineQuickOrders": totalOfflineQuickOrders,
        "totalOnlineQuickOrders": totalOnlineQuickOrders,
        "totalPages": totalPages,
        "PageNumber": pageNumber,
        "offlineNotAssignedProductData": offlineNotAssignedProductData == null
            ? []
            : List<dynamic>.from(
                offlineNotAssignedProductData!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
        "onineNotAssignedProductData": onineNotAssignedProductData == null
            ? []
            : List<dynamic>.from(onineNotAssignedProductData!.map((x) => List<dynamic>.from(x.map((x) => x.toJson())))),
      };
}

class IneNotAssignedProductDatum {
  ProductData? productData;
  Data? measurementData;
  ContrastsData? contrastsData;
  Data? specialInstructionData;
  List<QBillingData>? billingData;
  QOrderInfo? orderInfo;

  IneNotAssignedProductDatum({
    this.productData,
    this.measurementData,
    this.contrastsData,
    this.specialInstructionData,
    this.billingData,
    this.orderInfo,
  });

  factory IneNotAssignedProductDatum.fromRawJson(String str) => IneNotAssignedProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IneNotAssignedProductDatum.fromJson(Map<String, dynamic> json) => IneNotAssignedProductDatum(
        productData: json["productData"] == null ? null : ProductData.fromJson(json["productData"]),
        measurementData: json["measurementData"] == null ? null : Data.fromJson(json["measurementData"]),
        contrastsData: json["contrastsData"] == null ? null : ContrastsData.fromJson(json["contrastsData"]),
        specialInstructionData:
            json["specialInstructionData"] == null ? null : Data.fromJson(json["specialInstructionData"]),
        billingData: json["billingData"] == null
            ? []
            : List<QBillingData>.from(json["billingData"]!.map((x) => QBillingData.fromJson(x))),
        orderInfo: json["orderInfo"] == null ? null : QOrderInfo.fromJson(json["orderInfo"]),
      );

  Map<String, dynamic> toJson() => {
        "productData": productData?.toJson(),
        "measurementData": measurementData?.toJson(),
        "contrastsData": contrastsData?.toJson(),
        "specialInstructionData": specialInstructionData?.toJson(),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "orderInfo": orderInfo?.toJson(),
      };
}

class QBillingData {
  String? id;
  String? storeId;
  String? customerId;
  List<CustomersSection>? customersSection;
  List<OrderSection>? orderSection;
  List<CoastSection>? coastSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  QBillingData({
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

  factory QBillingData.fromRawJson(String str) => QBillingData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QBillingData.fromJson(Map<String, dynamic> json) => QBillingData(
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
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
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
        deliveryCoast: json["DeliveryCoast"] != null ? json["DeliveryCoast"].toString() : null,
        coupon: json["Coupon"],
        subTotal: json["SubTotal"] != null ? json["SubTotal"].toString() : null,
        deliveryCharges: json["DeliveryCharges"] != null ? json["DeliveryCharges"].toString() : null,
        couponAmount: json["CouponAmount"] != null ? json["CouponAmount"].toString() : null,
        cgst: json["Cgst"] != null ? json["Cgst"].toString() : null,
        sgst: json["Sgst"] != null ? json["Sgst"].toString() : null,
        totalAmount: json["TotalAmount"] != null ? json["TotalAmount"].toString() : null,
        paymentAdvance: json["PaymentAdvance"] != null ? json["PaymentAdvance"].toString() : null,
        pendingAmount: json["PendingAmount"] != null ? json["PendingAmount"].toString() : null,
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
        dateOfBirth: json["dateOfBirth"] == null || json["dateOfBirth"].toString().trim().isEmpty
            ? null
            : json["dateOfBirth"].toString(),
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

class ContrastsData {
  String? productId;
  String? name;
  List<ContrastsDataCategory>? categories;
  String? defaultButton;
  String? customButton;
  bool? defaultButtonContrast;
  bool? allContrast;
  bool? onlyCuffsContrast;
  String? buttonHoles;
  String? buttonThreads;
  String? embroideryText;
  String? embroideryFonts;
  String? embroideryThreadColor;
  String? embroideryThreadPosition;
  String? id;

  ContrastsData({
    this.productId,
    this.name,
    this.categories,
    this.defaultButton,
    this.customButton,
    this.defaultButtonContrast,
    this.allContrast,
    this.onlyCuffsContrast,
    this.buttonHoles,
    this.buttonThreads,
    this.embroideryText,
    this.embroideryFonts,
    this.embroideryThreadColor,
    this.embroideryThreadPosition,
    this.id,
  });

  factory ContrastsData.fromRawJson(String str) => ContrastsData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastsData.fromJson(Map<String, dynamic> json) => ContrastsData(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<ContrastsDataCategory>.from(json["categories"]!.map((x) => ContrastsDataCategory.fromJson(x))),
        defaultButton: json["DefaultButton"] == null ? null : json["DefaultButton"].toString(),
        customButton: json["customButton"],
        defaultButtonContrast: json["DefaultButtonContrast"],
        allContrast: json["AllContrast"],
        onlyCuffsContrast: json["OnlyCuffsContrast"],
        buttonHoles: json["buttonHoles"],
        buttonThreads: json["buttonThreads"],
        embroideryText: json["embroideryText"],
        embroideryFonts: json["embroideryFonts"],
        embroideryThreadColor: json["embroideryThreadColor"],
        embroideryThreadPosition: json["embroideryThreadPosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "DefaultButton": defaultButton,
        "customButton": customButton,
        "DefaultButtonContrast": defaultButtonContrast,
        "AllContrast": allContrast,
        "OnlyCuffsContrast": onlyCuffsContrast,
        "buttonHoles": buttonHoles,
        "buttonThreads": buttonThreads,
        "embroideryText": embroideryText,
        "embroideryFonts": embroideryFonts,
        "embroideryThreadColor": embroideryThreadColor,
        "embroideryThreadPosition": embroideryThreadPosition,
        "_id": id,
      };
}

class ContrastsDataCategory {
  String? name;
  List<PurpleStyle>? styles;
  String? id;

  ContrastsDataCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory ContrastsDataCategory.fromRawJson(String str) => ContrastsDataCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastsDataCategory.fromJson(Map<String, dynamic> json) => ContrastsDataCategory(
        name: json["name"],
        styles:
            json["styles"] == null ? [] : List<PurpleStyle>.from(json["styles"]!.map((x) => PurpleStyle.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class PurpleStyle {
  String? styleName;
  String? styleImage;
  String? styleFabricImage;
  String? stylePosition;
  String? id;

  PurpleStyle({
    this.styleName,
    this.styleImage,
    this.styleFabricImage,
    this.stylePosition,
    this.id,
  });

  factory PurpleStyle.fromRawJson(String str) => PurpleStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurpleStyle.fromJson(Map<String, dynamic> json) => PurpleStyle(
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        styleFabricImage: json["styleFabricImage"],
        stylePosition: json["stylePosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleImage": styleImage,
        "styleFabricImage": styleFabricImage,
        "stylePosition": stylePosition,
        "_id": id,
      };
}

class Data {
  String? productId;
  String? name;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  List<Mesurment>? mesurments;
  String? id;
  List<SpecialInstruction>? specialInstructions;

  Data({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
    this.specialInstructions,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productId: json["productId"],
        name: json["name"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : List<String>.from(json['MeasurmentVoiceRecording']!.map((e) => e)),
        measurmentSizePreference: (() {
          final msp = json['MeasurmentSizePreference'];
          if (msp is String) return msp;
          if (msp is List) {
            try {
              return msp.whereType<String>().join(', ');
            } catch (_) {
              return msp.toString();
            }
          }
          return null;
        })(),
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "MeasurmentVoiceRecording":  measurmentVoiceRecording == null
            ? []
            : List<dynamic>.from(measurmentVoiceRecording!.map((e) => e.toString())),
        "MeasurmentSizePreference": measurmentSizePreference,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
      };
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  String? customerOwnMeasurmentImage;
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

class QOrderInfo {
  String? id;
  String? storeId;
  String? orderNumber;
  bool? status;
  String? markedStatus;
  String? customerId;
  List<Aligned>? aligned;
  List<NotAssignedProductId>? notAssignedProductIds;
  List<Status>? cutterStatus;
  List<Status>? mastertailorStatus;
  List<Status>? stitchingStatus;
  List<Status>? QCStatus;
  List<dynamic>? stylishStatus;

  QOrderInfo({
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
    this.QCStatus,
    this.stylishStatus,
  });

  factory QOrderInfo.fromRawJson(String str) => QOrderInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QOrderInfo.fromJson(Map<String, dynamic> json) {
    return QOrderInfo(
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
      cutterStatus:
          json["cutterStatus"] == null ? [] : List<Status>.from(json["cutterStatus"]!.map((x) => Status.fromJson(x))),
      mastertailorStatus: json["mastertailorStatus"] == null
          ? []
          : List<Status>.from(json["mastertailorStatus"]!.map((x) => Status.fromJson(x))),
      stitchingStatus: json["stitchingStatus"] == null
          ? []
          : List<Status>.from(json["stitchingStatus"]!.map((x) => Status.fromJson(x))),
      QCStatus: json["QCStatus"] == null ? [] : List<Status>.from(json["QCStatus"]!.map((x) => Status.fromJson(x))),
      stylishStatus: json["stylishStatus"] == null ? [] : List<dynamic>.from(json["stylishStatus"]!.map((x) => x)),
    );
  }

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
        "QCStatus": QCStatus == null ? [] : List<dynamic>.from(QCStatus!.map((x) => x)),
        "stylishStatus": stylishStatus == null ? [] : List<dynamic>.from(stylishStatus!.map((x) => x)),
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

class ProductData {
  String? name;
  String? productNumber;
  List<ProductDataCategory>? categories;
  String? fabricImage;
  dynamic customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? id;

  ProductData({
    this.name,
    this.productNumber,
    this.categories,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.id,
  });

  factory ProductData.fromRawJson(String str) => ProductData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
        name: json["name"],
        productNumber: json["productNumber"],
        categories: json["categories"] == null
            ? []
            : List<ProductDataCategory>.from(json["categories"]!.map((x) => ProductDataCategory.fromJson(x))),
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"]?.toDouble(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "productNumber": productNumber,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "_id": id,
      };
}

class ProductDataCategory {
  String? name;
  List<FluffyStyle>? styles;
  String? id;

  ProductDataCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory ProductDataCategory.fromRawJson(String str) => ProductDataCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDataCategory.fromJson(Map<String, dynamic> json) => ProductDataCategory(
        name: json["name"],
        styles:
            json["styles"] == null ? [] : List<FluffyStyle>.from(json["styles"]!.map((x) => FluffyStyle.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class FluffyStyle {
  String? styleName;
  String? styleType;
  String? styleImage;
  String? id;

  FluffyStyle({
    this.styleName,
    this.styleType,
    this.styleImage,
    this.id,
  });

  factory FluffyStyle.fromRawJson(String str) => FluffyStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FluffyStyle.fromJson(Map<String, dynamic> json) => FluffyStyle(
        styleName: json["styleName"],
        styleType: json["styleType"],
        styleImage: json["styleImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleType": styleType,
        "styleImage": styleImage,
        "_id": id,
      };
}

class Status {
  String? status;
  String? workerId;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;
  DateTime? timmer1;

  Status({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
    this.timmer1,
  });

  factory Status.fromRawJson(String str) => Status.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Status.fromJson(Map<String, dynamic> json) => Status(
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
