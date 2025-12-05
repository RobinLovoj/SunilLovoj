import 'dart:convert';

import 'package:lovoj/master_tailor/model/master_tailor_alteration_response_model.dart';

class StitchingOrdersModel {
  bool? success;
  String? message;
  int? totalCount;
  String? page;
  ShowingResult? showingResult;
  int? count;
  List<StitchingMyOrder>? myOrders;

  StitchingOrdersModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.count,
    this.myOrders,
  });

  factory StitchingOrdersModel.fromRawJson(String str) => StitchingOrdersModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StitchingOrdersModel.fromJson(Map<String, dynamic> json) => StitchingOrdersModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"] == null ? null : json["page"].toString(),
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        myOrders: json["myOrders"] == null
            ? []
            : List<StitchingMyOrder>.from(json["myOrders"]!.map((x) => StitchingMyOrder.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResult": showingResult?.toJson(),
        "count": count,
        "myOrders": myOrders == null ? [] : List<dynamic>.from(myOrders!.map((x) => x.toJson())),
      };
}

class StitchingMyOrder {
  String? id;
  DateTime? createdAt;
  List<QuickOrderStatus>? quickOrderStatus;
  List<QuickOrderStatusonline>? quickOrderStatusonline;
  WorkerInfo? workerInfo;
  List<ProductDatum>? productData;

  StitchingMyOrder({
    this.id,
    this.createdAt,
    this.quickOrderStatus,
    this.quickOrderStatusonline,
    this.workerInfo,
    this.productData,
  });

  factory StitchingMyOrder.fromRawJson(String str) => StitchingMyOrder.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StitchingMyOrder.fromJson(Map<String, dynamic> json) => StitchingMyOrder(
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        quickOrderStatus: json["quickOrderStatus"] == null
            ? []
            : List<QuickOrderStatus>.from(json["quickOrderStatus"]!.map((x) => QuickOrderStatus.fromJson(x))),
        quickOrderStatusonline: json["quickOrderStatusonline"] == null
            ? []
            : List<QuickOrderStatusonline>.from(
                json["quickOrderStatusonline"]!.map((x) => QuickOrderStatusonline.fromJson(x))),
        workerInfo: json["WorkerInfo"] == null ? null : WorkerInfo.fromJson(json["WorkerInfo"]),
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "quickOrderStatus":
            quickOrderStatus == null ? [] : List<dynamic>.from(quickOrderStatus!.map((x) => x.toJson())),
        "quickOrderStatusonline":
            quickOrderStatusonline == null ? [] : List<dynamic>.from(quickOrderStatusonline!.map((x) => x)),
        "WorkerInfo": workerInfo?.toJson(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
      };
}

class ProductDatum {
  ProductDatas? productData;
  AltreationProductData? altreationProductData;
  AltreationMeasurementData? altreationMeasurementData;
  AltreationSpecialInstructionData? altreationSpecialInstructionData;
  Datum? measurementData;
  ContrastsDatas? contrastsData;
  Datum? specialInstructionData;
  List<BillingDatas>? billingData;
  List<CustomerDatumM>? customerData;
  OrderInfoData? orderInfo;

  ProductDatum({
    this.productData,
    this.altreationProductData,
    this.altreationMeasurementData,
    this.altreationSpecialInstructionData,
    this.measurementData,
    this.contrastsData,
    this.specialInstructionData,
    this.billingData,
    this.customerData,
    this.orderInfo,
  });

  factory ProductDatum.fromRawJson(String str) => ProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatum.fromJson(Map<String, dynamic> json) {
    return ProductDatum(
      productData: json["productData"] == null ? null : ProductDatas.fromJson(json["productData"]),
      altreationProductData:
          json["altreationProductData"] == null ? null : AltreationProductData.fromJson(json["altreationProductData"]),
      altreationMeasurementData: json["altreationMeasurementData"] == null
          ? null
          : AltreationMeasurementData.fromJson(json["altreationMeasurementData"]),
      altreationSpecialInstructionData: json["altreationSpecialInstructionData"] == null
          ? null
          : AltreationSpecialInstructionData.fromJson(json["altreationSpecialInstructionData"]),
      measurementData: json["measurementData"] == null ? null : Datum.fromJson(json["measurementData"]),
      contrastsData: json["contrastsData"] == null ? null : ContrastsDatas.fromJson(json["contrastsData"]),
      specialInstructionData:
          json["specialInstructionData"] == null ? null : Datum.fromJson(json["specialInstructionData"]),
      billingData: json["billingData"] == null
          ? []
          : (json["billingData"] is List
              ? List<BillingDatas>.from((json["billingData"] as List)
                  .where((x) => x is Map<String, dynamic>)
                  .map((x) => BillingDatas.fromJson(x as Map<String, dynamic>)))
              : (json["billingData"] is Map
                  ? List<BillingDatas>.from((json["billingData"] as Map)
                      .values
                      .where((x) => x is Map<String, dynamic>)
                      .map((x) => BillingDatas.fromJson(x as Map<String, dynamic>)))
                  : [])),
      customerData: json["customerData"] == null
          ? []
          : List<CustomerDatumM>.from(json["customerData"]!.map((x) => CustomerDatumM.fromJson(x))),
      orderInfo: json["orderInfo"] == null ? null : OrderInfoData.fromJson(json["orderInfo"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "productData": productData?.toJson(),
        "alterationProductData": altreationProductData?.toJson(),
        "measurementAlterationData": altreationMeasurementData?.toJson(),
        "specialAlterationInstructionData": altreationSpecialInstructionData?.toJson(),
        "measurementData": measurementData?.toJson(),
        "contrastsData": contrastsData?.toJson(),
        "specialInstructionData": specialInstructionData?.toJson(),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
        "orderInfo": orderInfo?.toJson(),
      };
}

class BillingDatas {
  String? id;
  String? storeId;
  String? customerId;
  List<CustomersSection>? customersSection;
  List<OrderSection>? orderSection;
  List<CoastSection>? coastSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  BillingDatas({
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

  factory BillingDatas.fromRawJson(String str) => BillingDatas.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillingDatas.fromJson(Map<String, dynamic> json) => BillingDatas(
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

class QuickOrderStatusonline {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  String? measurementId;
  dynamic specialIntructionId;
  String? constrastId;
  dynamic readyMadeProductId;
  dynamic readyMadeAccessoriesId;
  bool? status;
  bool? activeStatus;
  List<Aligned>? aligned;
  List<dynamic>? notAssignedProductIds;
  List<RStatus>? cutterStatus;
  List<RStatus>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? orderNumber;
  String? billInvoiceId;

  QuickOrderStatusonline({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.measurementId,
    this.specialIntructionId,
    this.constrastId,
    this.readyMadeProductId,
    this.readyMadeAccessoriesId,
    this.status,
    this.activeStatus,
    this.aligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.stitchingStatus,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.orderNumber,
    this.billInvoiceId,
  });

  factory QuickOrderStatusonline.fromRawJson(String str) => QuickOrderStatusonline.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatusonline.fromJson(Map<String, dynamic> json) => QuickOrderStatusonline(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        measurementId: json["measurementID"],
        specialIntructionId: json["specialIntructionID"],
        constrastId: json["constrastID"],
        readyMadeProductId: json["readyMadeProductID"],
        readyMadeAccessoriesId: json["readyMadeAccessoriesID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<RStatus>.from(json["cutterStatus"]!.map((x) => RStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null
            ? []
            : List<RStatus>.from(json["mastertailorStatus"]!.map((x) => RStatus.fromJson(x))),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        billInvoiceId: json["billInvoiceID"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "measurementID": measurementId,
        "specialIntructionID": specialIntructionId,
        "constrastID": constrastId,
        "readyMadeProductID": readyMadeProductId,
        "readyMadeAccessoriesID": readyMadeAccessoriesId,
        "status": status,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus":
            mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x.toJson())),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "orderNumber": orderNumber,
        "billInvoiceID": billInvoiceId,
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
        deliveryCoast: json["DeliveryCoast"].toString(),
        coupon: json["Coupon"],
        subTotal: json["SubTotal"].toString(),
        deliveryCharges: json["DeliveryCharges"].toString(),
        couponAmount: json["CouponAmount"].toString(),
        cgst: json["Cgst"].toString(),
        sgst: json["Sgst"].toString(),
        totalAmount: json["TotalAmount"].toString(),
        paymentAdvance: json["PaymentAdvance"].toString(),
        pendingAmount: json["PendingAmount"].toString(),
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
  DateTime? invoiceDate;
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

class OrderSection {
  CustomizedProduct? customizedProduct;
  String? id;
  List<dynamic>? readymadeAccessories;

  OrderSection({
    this.customizedProduct,
    this.id,
    this.readymadeAccessories,
  });

  factory OrderSection.fromRawJson(String str) => OrderSection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderSection.fromJson(Map<String, dynamic> json) => OrderSection(
        customizedProduct:
            json["CustomizedProduct"] == null ? null : CustomizedProduct.fromJson(json["CustomizedProduct"]),
        id: json["_id"],
        readymadeAccessories:
            json["ReadymadeAccessories"] == null ? [] : List<dynamic>.from(json["ReadymadeAccessories"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "CustomizedProduct": customizedProduct?.toJson(),
        "_id": id,
        "ReadymadeAccessories":
            readymadeAccessories == null ? [] : List<dynamic>.from(readymadeAccessories!.map((x) => x)),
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

class Datum {
  String? productId;
  String? name;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  String? customerFront;
  String? customerSide;
  String? customerBack;
  List<Mesurment>? mesurments;
  String? id;
  List<SpecialInstruction>? specialInstructions;

  Datum({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
    this.specialInstructions,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
    this.customerFront,
    this.customerSide,
    this.customerBack,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        productId: json["productId"],
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : List<String>.from(json['MeasurmentVoiceRecording']!.map((e) => e)),
        measurmentSizePreference: json['MeasurmentSizePreference'],
        specialInstructions: json["specialInstructions"] == null
            ? []
            : List<SpecialInstruction>.from(json["specialInstructions"]!.map((x) => SpecialInstruction.fromJson(x))),
        customerFront: json['customerFront'],
        customerSide: json['customerSide'],
        customerBack: json['customerBack'],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
        "MeasurmentVoiceRecording": measurmentVoiceRecording == null
            ? []
            : List<dynamic>.from(measurmentVoiceRecording!.map((e) => e.toString())),
        "MeasurmentSizePreference": measurmentSizePreference,
        "specialInstructions":
            specialInstructions == null ? [] : List<dynamic>.from(specialInstructions!.map((x) => x.toJson())),
        "customerFront": customerFront,
        "customerSide": customerSide,
        "customerBack": customerBack,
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

class CustomerDatumM {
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
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? customerFront;
  String? customerSide;
  String? customerBack;

  CustomerDatumM({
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
    this.customerSide,
    this.customerBack,
  });

  factory CustomerDatumM.fromRawJson(String str) => CustomerDatumM.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatumM.fromJson(Map<String, dynamic> json) => CustomerDatumM(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"],
        gender: json["gender"],
        dateOfBirth:
            json["dateOfBirth"] == null || json["dateOfBirth"].toString().trim().isEmpty ? null : json["dateOfBirth"],
        country: json["country"],
        phoneNumber: json["phoneNumber"],
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        customerFront: json["customerFront"],
        customerSide: json["customerSide"],
        customerBack: json['customerBack'],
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
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "customerFront": customerFront,
        "customerSide": customerSide,
        "customerBack": customerBack,
      };
}

class ContrastsDatas {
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

  ContrastsDatas({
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

  factory ContrastsDatas.fromRawJson(String str) => ContrastsDatas.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastsDatas.fromJson(Map<String, dynamic> json) => ContrastsDatas(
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

class OrderInfoData {
  String? id;
  String? storeId;
  String? orderNumber;
  bool? status;
  String? markedStatus;
  String? customerId;
  List<Aligned>? aligned;
  List<dynamic>? notAssignedProductIds;
  List<RStatus>? cutterStatus;
  List<RStatus>? mastertailorStatus;
  List<dynamic>? stitchingStatus;

  OrderInfoData({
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
  });

  factory OrderInfoData.fromRawJson(String str) => OrderInfoData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderInfoData.fromJson(Map<String, dynamic> json) => OrderInfoData(
        id: json["_id"],
        storeId: json["storeID"],
        orderNumber: json["orderNumber"],
        status: json["status"],
        markedStatus: json["markedStatus"],
        customerId: json["customerID"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<RStatus>.from(json["cutterStatus"]!.map((x) => RStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null
            ? []
            : List<RStatus>.from(json["mastertailorStatus"]!.map((x) => RStatus.fromJson(x))),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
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
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus":
            mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x.toJson())),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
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
  DateTime? timmer1;
  String? id;

  RStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.timmer1,
    this.id,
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
        timmer1: json["timmer1"] == null ? null : DateTime.parse(json["timmer1"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "timmer1": timmer1?.toIso8601String(),
        "_id": id,
      };
}

class ProductDatas {
  String? name;
  String? productNumber;
  List<Category>? categories;
  dynamic fabricImage;
  String? customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? id;

  ProductDatas({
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

  factory ProductDatas.fromRawJson(String str) => ProductDatas.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatas.fromJson(Map<String, dynamic> json) => ProductDatas(
        name: json["name"],
        productNumber: json["productNumber"],
        categories:
            json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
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

class Category {
  String? name;
  List<Style>? styles;
  String? id;

  Category({
    this.name,
    this.styles,
    this.id,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Style {
  String? styleName;
  String? styleType;
  String? styleImage;
  String? id;

  Style({
    this.styleName,
    this.styleType,
    this.styleImage,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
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

class QuickOrderStatus {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  bool? activeStatus;
  List<Aligned>? aligned;
  List<dynamic>? reAligned;
  List<dynamic>? notAssignedProductIds;
  List<RStatus>? cutterStatus;
  List<RStatus>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  List<dynamic>? qcStatus;
  List<dynamic>? deliveryStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? billInvoiceId;
  String? markedStatus;
  String? orderNumber;

  QuickOrderStatus({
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
    this.createdAt,
    this.updatedAt,
    this.v,
    this.measurementId,
    this.billInvoiceId,
    this.markedStatus,
    this.orderNumber,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) => QuickOrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        reAligned: json["reAligned"] == null ? [] : List<dynamic>.from(json["reAligned"]!.map((x) => x)),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<RStatus>.from(json["cutterStatus"]!.map((x) => RStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null
            ? []
            : List<RStatus>.from(json["mastertailorStatus"]!.map((x) => RStatus.fromJson(x))),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        qcStatus: json["QCStatus"] == null ? [] : List<dynamic>.from(json["QCStatus"]!.map((x) => x)),
        deliveryStatus: json["deliveryStatus"] == null ? [] : List<dynamic>.from(json["deliveryStatus"]!.map((x) => x)),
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
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "reAligned": reAligned == null ? [] : List<dynamic>.from(reAligned!.map((x) => x)),
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus":
            mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x.toJson())),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "billInvoiceID": billInvoiceId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
      };
}

class WorkerInfo {
  String? storeId;
  bool? orderStatus;
  String? productId;
  bool? problem;
  String? role;
  String? workerId;
  String? type;

  WorkerInfo({
    this.storeId,
    this.orderStatus,
    this.productId,
    this.problem,
    this.role,
    this.workerId,
    this.type,
  });

  factory WorkerInfo.fromRawJson(String str) => WorkerInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WorkerInfo.fromJson(Map<String, dynamic> json) => WorkerInfo(
        storeId: json["storeId"],
        orderStatus: json["orderStatus"],
        productId: json["productId"],
        problem: json["problem"],
        role: json["role"],
        workerId: json["workerId"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "orderStatus": orderStatus,
        "productId": productId,
        "problem": problem,
        "role": role,
        "workerId": workerId,
        "type": type,
      };
}

class ShowingResult {
  int? from;
  int? to;

  ShowingResult({
    this.from,
    this.to,
  });

  factory ShowingResult.fromRawJson(String str) => ShowingResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
