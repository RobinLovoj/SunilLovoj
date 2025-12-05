import 'dart:convert';

class AlterationProductResponse {
  final bool? success;
  final String? message;
  final OrderStatus? orderStatus;
  final SavedCustomerProduct? savedCustomerProduct;

  AlterationProductResponse({
    this.success,
    this.message,
    this.orderStatus,
    this.savedCustomerProduct,
  });

  factory AlterationProductResponse.fromRawJson(String str) => AlterationProductResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AlterationProductResponse.fromJson(Map<String, dynamic> json) => AlterationProductResponse(
        success: json["success"],
        message: json["message"],
        orderStatus: json["orderStatus"] == null ? null : OrderStatus.fromJson(json["orderStatus"]),
        savedCustomerProduct: json["savedCustomerProduct"] != null
            ? SavedCustomerProduct.fromJson(json["savedCustomerProduct"])
            : json['updatedCustomerProduct'] != null
                ? SavedCustomerProduct.fromJson(json['updatedCustomerProduct'])
                : null,
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "orderStatus": orderStatus?.toJson(),
        "savedCustomerProduct": savedCustomerProduct?.toJson(),
      };
}

class OrderStatus {
  final String? id;
  final String? storeId;
  final String? customerId;
  final String? productId;
  final bool? status;
  final bool? activeStatus;
  final List<dynamic>? aligned;
  final List<dynamic>? reAligned;
  final List<dynamic>? notAssignedProductIds;
  final List<dynamic>? cutterStatus;
  final List<dynamic>? mastertailorStatus;
  final List<dynamic>? stitchingStatus;
  final List<dynamic>? qcStatus;
  final List<dynamic>? deliveryStatus;
  final List<dynamic>? stylishStatus;
  final List<dynamic>? adminStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? measurementId;
  final String? specialIntructionId;
  final String? markedStatus;
  final String? orderNumber;
  final String? productAlterationId;

  OrderStatus({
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
    this.specialIntructionId,
    this.markedStatus,
    this.orderNumber,
    this.productAlterationId,
  });

  factory OrderStatus.fromRawJson(String str) => OrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<dynamic>.from(json["aligned"]!.map((x) => x)),
        reAligned: json["reAligned"] == null ? [] : List<dynamic>.from(json["reAligned"]!.map((x) => x)),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<dynamic>.from(json["cutterStatus"]!.map((x) => x)),
        mastertailorStatus:
            json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        qcStatus: json["QCStatus"] == null ? [] : List<dynamic>.from(json["QCStatus"]!.map((x) => x)),
        deliveryStatus: json["deliveryStatus"] == null ? [] : List<dynamic>.from(json["deliveryStatus"]!.map((x) => x)),
        stylishStatus: json["stylishStatus"] == null ? [] : List<dynamic>.from(json["stylishStatus"]!.map((x) => x)),
        adminStatus: json["adminStatus"] == null ? [] : List<dynamic>.from(json["adminStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
        specialIntructionId: json["specialIntructionID"],
        markedStatus: json["markedStatus"],
        orderNumber: json["orderNumber"],
        productAlterationId: json["ProductAlterationID"],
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
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x)),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x)),
        "stylishStatus": stylishStatus == null ? [] : List<dynamic>.from(stylishStatus!.map((x) => x)),
        "adminStatus": adminStatus == null ? [] : List<dynamic>.from(adminStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "specialIntructionID": specialIntructionId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
        "ProductAlterationID": productAlterationId,
      };
}

class SavedCustomerProduct {
  final String? storeId;
  final String? customerId;
  final List<Product>? product;
  final String? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  SavedCustomerProduct({
    this.storeId,
    this.customerId,
    this.product,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedCustomerProduct.fromRawJson(String str) => SavedCustomerProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCustomerProduct.fromJson(Map<String, dynamic> json) => SavedCustomerProduct(
        storeId: json["storeId"],
        customerId: json["customerId"],
        product: json["product"] == null ? [] : List<Product>.from(json["product"]!.map((x) => Product.fromJson(x))),
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Product {
  final String? name;
  final List<Category>? categories;
  final String? id;

  Product({
    this.name,
    this.categories,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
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
  final String? name;
  final List<Alteration>? alteration;
  final String? id;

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
  final List<String>? alterationFrontImage;
  final List<String>? alterationBackImage;
  final String? id;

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
