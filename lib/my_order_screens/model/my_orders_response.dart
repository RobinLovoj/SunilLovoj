import 'dart:convert';
import 'package:flutter/foundation.dart';

import 'package:lovoj/my_order_screens/model/my_order_list_model.dart';

class MyOrdersResponseModel {
  bool? success;
  String? message;
  int? totalOfflineQuickOrders;
  int? totalOnlineQuickOrders;
  int? totalPages;
  int? pageNumber;
  List<OfflineCustomer>? offlineCustomers;
  List<OnlineCustomer>? onlineCustomers;

  MyOrdersResponseModel({
    this.success,
    this.message,
    this.totalOfflineQuickOrders,
    this.totalOnlineQuickOrders,
    this.totalPages,
    this.pageNumber,
    this.offlineCustomers,
    this.onlineCustomers,
  });

  factory MyOrdersResponseModel.fromRawJson(String str) => MyOrdersResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrdersResponseModel.fromJson(Map<String, dynamic> json) => MyOrdersResponseModel(
        success: json["success"],
        message: json["message"],
        totalOfflineQuickOrders: json["totalOfflineQuickOrders"],
        totalOnlineQuickOrders: json["totalOnlineQuickOrders"],
        totalPages: json["totalPages"],
        pageNumber: json["PageNumber"],
        offlineCustomers: json["b2b_orders"] == null
            ? []
            : List<OfflineCustomer>.from(json["b2b_orders"]!.map((x) => OfflineCustomer.fromJson(x))),
        onlineCustomers: json["onlineCustomers"] == null
            ? []
            : List<OnlineCustomer>.from(json["onlineCustomers"]!.map((x) => OnlineCustomer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalOfflineQuickOrders": totalOfflineQuickOrders,
        "totalOnlineQuickOrders": totalOnlineQuickOrders,
        "totalPages": totalPages,
        "PageNumber": pageNumber,
        "b2b_orders": offlineCustomers == null ? [] : List<dynamic>.from(offlineCustomers!.map((x) => x.toJson())),
        "onlineCustomers": onlineCustomers == null ? [] : List<dynamic>.from(onlineCustomers!.map((x) => x.toJson())),
      };
}

class OfflineCustomer {
  bool isOnline;
  String? id;
  QuickOrderStatus? quickOrderStatus;
  List<ProductDatum>? productData;
  List<ProductAlterationDatum>? producAltreationtData;
  List<ReadymadeProductDatum>? readymadeProductData;
  List<ReadymadeAccessoriesData>? readymadeAccessoriesData;
  List<BillingDatum>? billingData;
  List<CustomerDatum>? customerData;
  List<Datum>? measurementData;
  List<Datum>? specialInstructionData;
  List<Datum>? measurementAlterationData;
  List<Datum>? specialInstructionAlterationData;
  List<ContrastDatum>? contrastData;
  StylistData? stylistData;

  OfflineCustomer({
    this.isOnline = false,
    this.id,
    this.quickOrderStatus,
    this.productData,
    this.producAltreationtData,
    this.readymadeProductData,
    this.readymadeAccessoriesData,
    this.billingData,
    this.customerData,
    this.measurementData,
    this.specialInstructionData,
    this.measurementAlterationData,
    this.specialInstructionAlterationData,
    this.contrastData,
    this.stylistData,
  });

  factory OfflineCustomer.fromRawJson(String str) => OfflineCustomer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OfflineCustomer.fromJson(Map<String, dynamic> json) => OfflineCustomer(
        isOnline: json['isOnline'] == null ? false : json['isOnline'],
        id: json["_id"],
        stylistData: json["stylist_data"] == null ? null : StylistData.fromJson(json["stylist_data"]),
        contrastData: json["contrastData"] == null
            ? []
            : List<ContrastDatum>.from(json["contrastData"]!.map((x) => ContrastDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<Datum>.from(json["measurementData"]!.map((x) => Datum.fromJson(x))),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<Datum>.from(json["specialInstructionData"]!.map((x) => Datum.fromJson(x))),
        measurementAlterationData: json["measuremenAltreationtData"] == null
            ? []
            : List<Datum>.from(json["measuremenAltreationtData"]!.map((x) => Datum.fromJson(x))),
        specialInstructionAlterationData: json["specialInstructionAltreationData"] == null
            ? []
            : List<Datum>.from(json["specialInstructionAltreationData"]!.map((x) => Datum.fromJson(x))),
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
        producAltreationtData: json["producAltreationtData"] == null
            ? []
            : List<ProductAlterationDatum>.from(
                json["producAltreationtData"]!.map((x) => ProductAlterationDatum.fromJson(x))),
        readymadeProductData: json["readymadeProductData"] == null
            ? []
            : List<ReadymadeProductDatum>.from(
                json["readymadeProductData"]!.map((x) => ReadymadeProductDatum.fromJson(x))),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<ReadymadeAccessoriesData>.from(
                json["readymadeAccessoriesData"]!.map((x) => ReadymadeAccessoriesData.fromJson(x))),
        billingData: json["billingData"] == null
            ? []
            : List<BillingDatum>.from(json["billingData"]!.map((x) => BillingDatum.fromJson(x))),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "isOnline": isOnline,
        "_id": id,
        "stylist_data": stylistData?.toJson(),
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x.toJson())),
        "readymadeAccessoriesData": readymadeAccessoriesData == null
            ? []
            : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x.toJson())),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
      };
}

class BillingDatum {
  String? id;
  String? storeId;
  String? customerId;
  List<CoastSection>? coastSection;
  List<CustomersSection>? customersSection;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? v;

  BillingDatum({
    this.id,
    this.storeId,
    this.customerId,
    this.coastSection,
    this.customersSection,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory BillingDatum.fromRawJson(String str) => BillingDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillingDatum.fromJson(Map<String, dynamic> json) => BillingDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        coastSection: json["CoastSection"] == null
            ? []
            : List<CoastSection>.from(json["CoastSection"]!.map((x) => CoastSection.fromJson(x))),
        customersSection: json["CustomersSection"] == null
            ? []
            : List<CustomersSection>.from(json["CustomersSection"]!.map((x) => CustomersSection.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"].toString().toString(),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "CoastSection": coastSection == null ? [] : List<dynamic>.from(coastSection!.map((x) => x.toJson())),
        "CustomersSection": customersSection == null ? [] : List<dynamic>.from(customersSection!.map((x) => x)),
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
        deliveryCoast: json["DeliveryCoast"] != null ? json["DeliveryCoast"].toString() : null,
        coupon: json["Coupon"] != null ? json["Coupon"].toString() : null,
        subTotal: json["SubTotal"] != null ? json["SubTotal"].toString() : null,
        deliveryCharges: json["DeliveryCharges"] != null ? json["DeliveryCharges"].toString() : null,
        couponAmount: json["CouponAmount"] != null ? json["CouponAmount"].toString() : null,
        cgst: json["Cgst"] != null ? json["Cgst"].toString() : null,
        sgst: json["Sgst"] != null ? json["Sgst"].toString() : null,
        totalAmount: json["TotalAmount"] != null ? json["TotalAmount"].toString() : null,
        paymentAdvance: json["PaymentAdvance"] != null ? json["PaymentAdvance"].toString() : null,
        pendingAmount: json["PendingAmount"] != null ? json["PendingAmount"].toString() : null,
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
  String? customerFront;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? v;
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
    this.customerFront,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.customerSide,
  });

  factory CustomerDatum.fromRawJson(String str) => CustomerDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDatum.fromJson(Map<String, dynamic> json) => CustomerDatum(
        id: json["_id"],
        storeId: json["storeId"],
        customerName: json["customerName"] != null
            ? json["customerName"]
            : json["name"] != null
                ? json["name"]
                : null,
        gender: json["gender"],
        dateOfBirth:
            json["dateOfBirth"] == null || json["dateOfBirth"].toString().trim().isEmpty ? null : json["dateOfBirth"],
        country: json["country"],
        phoneNumber: json["phoneNumber"] != null
            ? json["phoneNumber"]
            : json["mobileNumber"] != null
                ? json["mobileNumber"]
                : null,
        alternatePhoneNumber: json["alternatePhoneNumber"],
        email: json["email"],
        address: json["address"],
        customerFront: json["customerFront"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"].toString(),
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
        "mobileNumber": phoneNumber,
        "alternatePhoneNumber": alternatePhoneNumber,
        "email": email,
        "address": address,
        "customerFront": customerFront,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "customerSide": customerSide,
      };
}

class ProductAlterationDatum {
  List<ProductAlteration>? alteration;
  ProductAlterationDatum({this.alteration});
  factory ProductAlterationDatum.fromRawJson(String str) => ProductAlterationDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductAlterationDatum.fromJson(Map<String, dynamic> json) => ProductAlterationDatum(
        alteration: json["product"] == null
            ? []
            : List<ProductAlteration>.from(json["product"]!.map((x) => ProductAlteration.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product": alteration == null ? [] : List<dynamic>.from(alteration!.map((x) => x.toJson())),
      };
}

class ProductDatum {
  List<Product>? product;

  ProductDatum({
    this.product,
  });

  factory ProductDatum.fromRawJson(String str) => ProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        product: json["product"] == null ? [] : List<Product>.from(json["product"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
      };
}

class ProductAlteration {
  String? name;
  String? id;
  List<AlterationCategories>? categories;
  ProductAlteration({
    this.name,
    this.id,
    this.categories,
  });

  factory ProductAlteration.fromRawJson(String str) => ProductAlteration.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductAlteration.fromJson(Map<String, dynamic> json) => ProductAlteration(
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<AlterationCategories>.from(json["categories"]!.map((x) => AlterationCategories.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "_id": id,
      };
}

class AlterationCategories {
  String? name;
  String? id;
  List<Alteration>? alteration;
  AlterationCategories({
    this.name,
    this.id,
    this.alteration,
  });
  factory AlterationCategories.fromRawJson(String str) => AlterationCategories.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AlterationCategories.fromJson(Map<String, dynamic> json) => AlterationCategories(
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
        alterationFrontImage: json["alterationFrontImage"] == null
            ? []
            : List<String>.from(json["alterationFrontImage"]!.map((x) => x.toString())),
        alterationBackImage: json["alterationBackImage"] == null
            ? []
            : List<String>.from(json["alterationBackImage"]!.map((x) => x.toString())),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "alterationFrontImage":
            alterationFrontImage == null ? [] : List<dynamic>.from(alterationFrontImage!.map((x) => x.toString())),
        "alterationBackImage":
            alterationBackImage == null ? [] : List<dynamic>.from(alterationBackImage!.map((x) => x.toString())),
        "_id": id,
      };
}

class Product {
  String? name;
  String? productNumber;
  List<Category>? categories;
  String? fabricImage;
  String? fabricName;
  String? fabricMaterial;
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? id;
  String? customerOwnFabricImage;

  Product({
    this.name,
    this.productNumber,
    this.categories,
    this.fabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.id,
    this.customerOwnFabricImage,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        productNumber: json["productNumber"],
        categories:
            json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        fabricImage: json["fabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"]?.toDouble(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        id: json["_id"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "productNumber": productNumber,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "_id": id,
        "customerOwnFabricImage": customerOwnFabricImage,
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
  String? storeId;
  String? productID;
  String? productAlterationID;
  String? orderNumber;
  bool? status;
  String? markedStatus;
  bool? activeStatus;
  List<Aligned>? aligned;
  List<CutterStatus>? cutterStatus;
  List<CutterStatus>? masterStatus;
  List<CutterStatus>? stichingStatus;
  List<CutterStatus>? qcStatus;
  List<CutterStatus>? deliveryStatus;

  QuickOrderStatus({
    this.storeId,
    this.productID,
    this.productAlterationID,
    this.orderNumber,
    this.status,
    this.markedStatus,
    this.activeStatus,
    this.aligned,
    this.cutterStatus,
    this.masterStatus,
    this.stichingStatus,
    this.qcStatus,
    this.deliveryStatus,
  });

  factory QuickOrderStatus.fromRawJson(String str) => QuickOrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderStatus.fromJson(Map<String, dynamic> json) => QuickOrderStatus(
        storeId: json["storeID"],
        productID: json["productID"],
        productAlterationID: json["ProductAlterationID"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<CutterStatus>.from(json["cutterStatus"]!.map((x) => CutterStatus.fromJson(x))),
        masterStatus: json["mastertailorStatus"] == null
            ? []
            : List<CutterStatus>.from(json["mastertailorStatus"]!.map((x) => CutterStatus.fromJson(x))),
        stichingStatus: json["stitchingStatus"] == null
            ? []
            : List<CutterStatus>.from(json["stitchingStatus"]!.map((x) => CutterStatus.fromJson(x))),
        qcStatus: json["QCStatus"] == null
            ? []
            : List<CutterStatus>.from(json["QCStatus"]!.map((x) => CutterStatus.fromJson(x))),
        deliveryStatus: json["deliveryStatus"] == null
            ? []
            : List<CutterStatus>.from(json["deliveryStatus"]!.map((x) => CutterStatus.fromJson(x))),
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        status: json["status"],
        markedStatus: json["markedStatus"],
        activeStatus: json["activeStatus"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "productID": productID,
        "ProductAlterationID": productAlterationID,
        "orderNumber": orderNumber,
        "status": status,
        "aligned": aligned,
        "cutterStatus": cutterStatus,
        "mastertailorStatus": masterStatus,
        "stitchingStatus": stichingStatus,
        "QCStatus": qcStatus,
        "deliveryStatus": deliveryStatus,
        "markedStatus": markedStatus,
        "activeStatus": activeStatus,
      };
}

class ReadymadeAccessoriesData {
  List<Accessory>? accessories;

  ReadymadeAccessoriesData({
    this.accessories,
  });

  factory ReadymadeAccessoriesData.fromRawJson(String str) => ReadymadeAccessoriesData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeAccessoriesData.fromJson(Map<String, dynamic> json) => ReadymadeAccessoriesData(
        accessories: json["accessories"] == null
            ? []
            : List<Accessory>.from(json["accessories"]!.map((x) => Accessory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "accessories": accessories == null ? [] : List<dynamic>.from(accessories!.map((x) => x)),
      };
}

class Accessory {
  String? gender;
  String? accessoriesName;
  String? accessoriesNumber;
  String? accessoriesImage;
  String? accessoriesPrice;
  int? quantity;
  String? id;

  Accessory({
    this.gender,
    this.accessoriesName,
    this.accessoriesNumber,
    this.accessoriesImage,
    this.accessoriesPrice,
    this.quantity,
    this.id,
  });

  factory Accessory.fromRawJson(String str) => Accessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Accessory.fromJson(Map<String, dynamic> json) => Accessory(
        gender: json["gender"],
        accessoriesName: json["accessoriesName"],
        accessoriesImage:
            json["ReadymadeAccessoriesImage"] == null || json["ReadymadeAccessoriesImage"] is List<dynamic>
                ? null
                : json["ReadymadeAccessoriesImage"].toString(),
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"]?.toString(),
        quantity: json["Quantity"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "accessoriesName": accessoriesName,
        "ReadymadeAccessoriesImage": accessoriesImage,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "Quantity": quantity,
        "_id": id,
      };
}

class ReadymadeProductDatum {
  List<ReadymadeProductDatumProduct>? products;

  ReadymadeProductDatum({
    this.products,
  });

  factory ReadymadeProductDatum.fromRawJson(String str) => ReadymadeProductDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProductDatum.fromJson(Map<String, dynamic> json) => ReadymadeProductDatum(
        products: json["products"] == null
            ? []
            : List<ReadymadeProductDatumProduct>.from(
                json["products"]!.map((x) => ReadymadeProductDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class ReadymadeProductDatumProduct {
  String? gender;
  String? productName;
  String? productImage;
  String? productNumber;
  String? productPrice;
  ItemSize? size;
  String? id;

  ReadymadeProductDatumProduct({
    this.gender,
    this.productName,
    this.productImage,
    this.productNumber,
    this.productPrice,
    this.size,
    this.id,
  });

  factory ReadymadeProductDatumProduct.fromRawJson(String str) =>
      ReadymadeProductDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProductDatumProduct.fromJson(Map<String, dynamic> json) => ReadymadeProductDatumProduct(
        gender: json["gender"],
        productName: json["productName"],
        productImage: json["ReadymadeProductImage"] == null || json["ReadymadeProductImage"] is List<dynamic>
            ? null
            : json["ReadymadeProductImage"].toString(),
        productNumber: json["productNumber"],
        productPrice: json["productPrice"] == null ? null : json["productPrice"].toString(),
        size: json["ItemSize"] == null ? null : ItemSize.fromJson(json["ItemSize"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "ReadymadeProductImage": productImage,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "ItemSize": size?.toJson(),
        "_id": id,
      };
}

class ItemSize {
  int? xxl;
  int? xxxl;
  int? xl;
  int? l;
  int? m;
  int? xs;
  int? s;
  String? id;

  ItemSize({
    this.xxl,
    this.xxxl,
    this.xl,
    this.l,
    this.m,
    this.s,
    this.xs,
    this.id,
  });

  factory ItemSize.fromRawJson(String str) => ItemSize.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemSize.fromJson(Map<String, dynamic> json) => ItemSize(
        xxl: json["xxl"],
        xxxl: json["xxxl"],
        xl: json["xl"],
        l: json["l"],
        m: json["m"],
        s: json["s"],
        xs: json["xs"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "xxxl": xxxl,
        "xl": xl,
        "l": l,
        "m": m,
        "s": s,
        "xs": xs,
        "_id": id,
      };
}

class ReadyMadetProducts {
  String? gender;
  String? productName;
  String? productNumber;
  String? productImage;
  String? productPrice;
  ItemSize? size;
  String? id;

  ReadyMadetProducts({
    this.gender,
    this.productName,
    this.productNumber,
    this.productImage,
    this.productPrice,
    this.size,
    this.id,
  });

  factory ReadyMadetProducts.fromRawJson(String str) => ReadyMadetProducts.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadetProducts.fromJson(Map<String, dynamic> json) => ReadyMadetProducts(
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        productImage: json["ReadymadeProductImage"],
        productPrice: json["productPrice"].toString(),
        size: json["ItemSize"] == null ? null : ItemSize.fromJson(json["ItemSize"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "ReadymadeProductImage": productImage,
        "productPrice": productPrice,
        "ItemSize": size?.toJson(),
        "_id": id,
      };
}

class OnlineCustomer {
  String? id;
  QuickOrderStatus? quickOrderStatus;
  List<ProductDatum>? productData;
  List<ReadymadeProductDatum>? readymadeProductData;
  List<ReadymadeAccessoriesData>? readymadeAccessoriesData;
  List<BillingDatum>? billingData;
  List<CustomerDatum>? customerData;
  List<Datum>? measurementData;
  List<Datum>? specialInstructionData;
  List<ContrastDatum>? contrastData;

  OnlineCustomer({
    this.id,
    this.quickOrderStatus,
    this.productData,
    this.readymadeProductData,
    this.readymadeAccessoriesData,
    this.billingData,
    this.customerData,
    this.measurementData,
    this.specialInstructionData,
    this.contrastData,
  });

  factory OnlineCustomer.fromRawJson(String str) => OnlineCustomer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OnlineCustomer.fromJson(Map<String, dynamic> json) => OnlineCustomer(
        id: json["_id"],
        contrastData: json["contrastData"] == null
            ? []
            : List<ContrastDatum>.from(json["contrastData"]!.map((x) => ContrastDatum.fromJson(x))),
        measurementData: json["measurementData"] == null
            ? []
            : List<Datum>.from(json["measurementData"]!.map((x) => Datum.fromJson(x))),
        specialInstructionData: json["specialInstructionData"] == null
            ? []
            : List<Datum>.from(json["specialInstructionData"]!.map((x) => Datum.fromJson(x))),
        quickOrderStatus: json["quickOrderStatus"] == null ? null : QuickOrderStatus.fromJson(json["quickOrderStatus"]),
        productData: json["productData"] == null
            ? []
            : List<ProductDatum>.from(json["productData"]!.map((x) => ProductDatum.fromJson(x))),
        readymadeProductData: json["readymadeProductData"] == null
            ? []
            : List<ReadymadeProductDatum>.from(
                json["readymadeProductData"]!.map((x) => ReadymadeProductDatum.fromJson(x))),
        readymadeAccessoriesData: json["readymadeAccessoriesData"] == null
            ? []
            : List<ReadymadeAccessoriesData>.from(
                json["readymadeAccessoriesData"]!.map((x) => ReadymadeAccessoriesData.fromJson(x))),
        billingData: json["billingData"] == null
            ? []
            : List<BillingDatum>.from(json["billingData"]!.map((x) => BillingDatum.fromJson(x))),
        customerData: json["customerData"] == null
            ? []
            : List<CustomerDatum>.from(json["customerData"]!.map((x) => CustomerDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "quickOrderStatus": quickOrderStatus?.toJson(),
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
        "readymadeProductData":
            readymadeProductData == null ? [] : List<dynamic>.from(readymadeProductData!.map((x) => x.toJson())),
        "readymadeAccessoriesData": readymadeAccessoriesData == null
            ? []
            : List<dynamic>.from(readymadeAccessoriesData!.map((x) => x.toJson())),
        "billingData": billingData == null ? [] : List<dynamic>.from(billingData!.map((x) => x.toJson())),
        "customerData": customerData == null ? [] : List<dynamic>.from(customerData!.map((x) => x.toJson())),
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
  String? business;
  String? gstIn;
  String? invoiceNumber;
  String? invoiceDate;
  String? shippingAddress;
  String? billingAddress;
  String? placeOfSupply;
  bool? urgentOrder;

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
        invoiceDate: json["InvoiceDate"],
        shippingAddress: json["ShippingAddress"],
        billingAddress: json["BillingAddress"],
        placeOfSupply: json["placeOfSupply"],
        urgentOrder: json["UrgentOrder"],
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

class CutterStatus {
  String? status;
  String? workerId;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;
  WorkerLog? workerLog;

  CutterStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
    this.workerLog,
  });

  factory CutterStatus.fromRawJson(String str) => CutterStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CutterStatus.fromJson(Map<String, dynamic> json) => CutterStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"] == null ? null : DateTime.parse(json["timmer"]),
        id: json["_id"],
        workerLog: json["workerLog"] == null ? null : WorkerLog.fromJson(json["workerLog"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
        "workerLog": workerLog?.toJson(),
      };
}

class WorkerLog {
  String? id;
  String? storeId;
  String? workerId;
  String? role;
  String? workPhoto;
  String? workVideo;
  
  // Store all URLs for multiple media
  List<String>? allPhotos;
  List<String>? allVideos;

  WorkerLog({this.id, this.storeId, this.workerId, this.role, this.workPhoto, this.workVideo, this.allPhotos, this.allVideos});

  factory WorkerLog.fromJson(Map<String, dynamic> json) {
    String? _toStringOrFirst(dynamic v) {
      if (v == null) return null;
      
      if (v is String) {
        // Handle string format
        debugPrint("WorkerLog: String format: '$v'");
        final cleaned = _cleanUrl(v);
        debugPrint("WorkerLog: String cleaned: '$cleaned'");
        return cleaned;
      } else if (v is List && v.isNotEmpty) {
        // Handle List format: [[url1], [url2]] or [url1, url2]
        debugPrint("WorkerLog: List format with ${v.length} items: $v");
        
        // If it's a list of lists (nested arrays)
        if (v.first is List) {
          debugPrint("WorkerLog: Nested list detected");
          // Extract all URLs from nested lists
          List<String> allUrls = [];
          for (var item in v) {
            if (item is List && item.isNotEmpty) {
              for (var url in item) {
                if (url is String && url.isNotEmpty) {
                  final cleaned = _cleanUrl(url);
                  if (cleaned != null) {
                    allUrls.add(cleaned);
                  }
                }
              }
            }
          }
          debugPrint("WorkerLog: Extracted ${allUrls.length} URLs from nested lists: $allUrls");
          // Return first URL for backward compatibility, but log all
          return allUrls.isNotEmpty ? allUrls.first : null;
        } else {
          // Handle simple list: [url1, url2]
          debugPrint("WorkerLog: Simple list detected");
          if (v.first is String) {
            final cleaned = _cleanUrl(v.first);
            debugPrint("WorkerLog: Simple list cleaned: '$cleaned'");
            return cleaned;
          }
        }
      }
      
      // Fallback
      debugPrint("WorkerLog: Fallback to string conversion: ${v.toString()}");
      return v.toString();
    }

    // Extract all URLs for both single and multiple media
    List<String> allPhotos = _extractAllUrls(json["workPhoto"]);
    List<String> allVideos = _extractAllUrls(json["workVideo"]);
    
    debugPrint("WorkerLog: Extracted ${allPhotos.length} photos: $allPhotos");
    debugPrint("WorkerLog: Extracted ${allVideos.length} videos: $allVideos");
    
    return WorkerLog(
      id: json["_id"],
      storeId: json["storeId"],
      workerId: json["workerId"],
      role: json["role"],
      workPhoto: _toStringOrFirst(json["workPhoto"]),
      workVideo: _toStringOrFirst(json["workVideo"]),
      allPhotos: allPhotos.isNotEmpty ? allPhotos : null,
      allVideos: allVideos.isNotEmpty ? allVideos : null,
    );
  }

  /// Extract all URLs from various formats (single string, list, nested list)
  static List<String> _extractAllUrls(dynamic data) {
    List<String> urls = [];
    
    if (data == null) return urls;
    
    if (data is String) {
      // Single string: "url" or "url1,url2"
      if (data.trim().isNotEmpty && 
          data.trim().toUpperCase() != 'NA' &&
          data.trim().toUpperCase() != 'N/A' &&
          data.trim().toLowerCase() != 'null' &&
          data.trim() != '-') {
        
        if (data.contains(',')) {
          // Comma-separated: "url1,url2"
          final splitUrls = data.split(',').map((url) => url.trim()).where((url) => url.isNotEmpty);
          for (String url in splitUrls) {
            final cleaned = _cleanUrl(url);
            if (cleaned != null) urls.add(cleaned);
          }
        } else {
          // Single URL
          final cleaned = _cleanUrl(data);
          if (cleaned != null) urls.add(cleaned);
        }
      }
    } else if (data is List) {
      // List format: [url1, url2] or [[url1], [url2]]
      for (var item in data) {
        if (item is List && item.isNotEmpty) {
          // Nested list: [url1], [url2]
          for (var url in item) {
            if (url is String && url.isNotEmpty) {
              final cleaned = _cleanUrl(url);
              if (cleaned != null) urls.add(cleaned);
            }
          }
        } else if (item is String && item.isNotEmpty) {
          // Simple list: url1, url2
          final cleaned = _cleanUrl(item);
          if (cleaned != null) urls.add(cleaned);
        }
      }
    }
    
    return urls;
  }

  /// Clean malformed URLs by removing invalid characters
  static String? _cleanUrl(String url) {
    try {
      // Remove any leading/trailing whitespace
      String cleanUrl = url.trim();
      
      // Filter out invalid values
      if (cleanUrl.isEmpty ||
          cleanUrl.toUpperCase() == 'NA' ||
          cleanUrl.toUpperCase() == 'N/A' ||
          cleanUrl.toLowerCase() == 'null' ||
          cleanUrl == '-') {
        return null;
      }
      
      // Remove multiple types of brackets - be more aggressive
      while (cleanUrl.startsWith('[') || cleanUrl.startsWith('[[')) {
        if (cleanUrl.startsWith('[[')) {
          cleanUrl = cleanUrl.substring(2);
        } else if (cleanUrl.startsWith('[')) {
          cleanUrl = cleanUrl.substring(1);
        }
      }
      
      while (cleanUrl.endsWith(']') || cleanUrl.endsWith(']]')) {
        if (cleanUrl.endsWith(']]')) {
          cleanUrl = cleanUrl.substring(0, cleanUrl.length - 2);
        } else if (cleanUrl.endsWith(']')) {
          cleanUrl = cleanUrl.substring(0, cleanUrl.length - 1);
        }
      }
      
      // Remove any trailing/leading quotes or spaces after bracket removal
      cleanUrl = cleanUrl.trim();
      
      // Validate that it's a proper URL
      if (cleanUrl.startsWith('http://') || cleanUrl.startsWith('https://')) {
        return cleanUrl;
      } else {
        debugPrint("Error: URL doesn't start with http:// or https://: $cleanUrl");
        return null;
      }
    } catch (e) {
      debugPrint("Error cleaning URL: $e");
      return null;
    }
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "workerId": workerId,
        "role": role,
        "workPhoto": workPhoto,
        "workVideo": workVideo,
      };
}

class Datum {
  List<MeasurementDatumProduct>? products;

  Datum({
    this.products,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        products: json["products"] == null
            ? []
            : List<MeasurementDatumProduct>.from(json["products"]!.map((x) => MeasurementDatumProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class MeasurementDatumProduct {
  String? productId;
  String? name;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  List<Mesurment>? mesurments;
  String? id;
  List<SpecialInstruction>? specialInstructions;

  MeasurementDatumProduct({
    this.productId,
    this.name,
    this.mesurments,
    this.id,
    this.specialInstructions,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
  });

  factory MeasurementDatumProduct.fromRawJson(String str) => MeasurementDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementDatumProduct.fromJson(Map<String, dynamic> json) => MeasurementDatumProduct(
        productId: json["productId"],
        name: json["name"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : json['MeasurmentVoiceRecording'] is String
                ? [json['MeasurmentVoiceRecording']]
                : List<String>.from(json['MeasurmentVoiceRecording']!.map((x) => x)),
        measurmentSizePreference: json['MeasurmentSizePreference'],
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
        "MeasurmentVoiceRecording":
            measurmentVoiceRecording == null ? [] : List<dynamic>.from(measurmentVoiceRecording!.map((x) => x)),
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

class ContrastDatum {
  String? productId;
  List<ContrastDatumProduct>? products;
  List<B2CContrast>? onlineContrasts;

  ContrastDatum({
    this.products,
    this.onlineContrasts,
    this.productId,
  });

  factory ContrastDatum.fromRawJson(String str) => ContrastDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastDatum.fromJson(Map<String, dynamic> json) => ContrastDatum(
      productId: json['productId'],
      products: json["products"] == null
          ? []
          : List<ContrastDatumProduct>.from(json["products"]!.map((x) => ContrastDatumProduct.fromJson(x))),
      onlineContrasts: json['onlineContrasts'] == null
          ? null
          : List<B2CContrast>.from(json['onlineContrasts']!.map((x) => B2CContrast.fromJson(x))));

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "onlineContrasts": onlineContrasts == null ? [] : List<dynamic>.from(onlineContrasts!.map((x) => x.toJson())),
      };
}

class ContrastDatumProduct {
  String? productId;
  String? name;
  List<PurpleCategory>? categories;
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

  ContrastDatumProduct({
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

  factory ContrastDatumProduct.fromRawJson(String str) => ContrastDatumProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContrastDatumProduct.fromJson(Map<String, dynamic> json) => ContrastDatumProduct(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<PurpleCategory>.from(json["categories"]!.map((x) => PurpleCategory.fromJson(x))),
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

class PurpleCategory {
  String? name;
  List<PurpleStyle>? styles;
  String? id;

  PurpleCategory({
    this.name,
    this.styles,
    this.id,
  });

  factory PurpleCategory.fromRawJson(String str) => PurpleCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurpleCategory.fromJson(Map<String, dynamic> json) => PurpleCategory(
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
