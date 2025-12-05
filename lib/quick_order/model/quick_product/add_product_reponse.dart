import 'dart:convert';

class QuickOrderAddProductResponse {
  bool? success;
  String? message;
  OrderStatus? orderStatus;
  UpdatedCustomerProduct? updatedCustomerProduct;

  QuickOrderAddProductResponse({
    this.success,
    this.message,
    this.orderStatus,
    this.updatedCustomerProduct,
  });

  factory QuickOrderAddProductResponse.fromRawJson(String str) => QuickOrderAddProductResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderAddProductResponse.fromJson(Map<String, dynamic> json) => QuickOrderAddProductResponse(
        success: json["success"],
        message: json["message"],
        orderStatus: json['orderStatus'] == null ? null : OrderStatus.fromJson(json['orderStatus']),
        updatedCustomerProduct: json["updatedCustomerProduct"] == null
            ? json["savedCustomerProduct"] == null
                ? null
                : UpdatedCustomerProduct.fromJson(json["savedCustomerProduct"])
            : UpdatedCustomerProduct.fromJson(json["updatedCustomerProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "orderStatus": orderStatus,
        "updatedCustomerProduct": updatedCustomerProduct?.toJson(),
        "savedCustomerProduct": updatedCustomerProduct?.toJson(),
      };
}

class UpdatedCustomerProduct {
  String? id;
  String? storeId;
  String? customerId;
  List<Product>? product;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  UpdatedCustomerProduct({
    this.id,
    this.storeId,
    this.customerId,
    this.product,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory UpdatedCustomerProduct.fromRawJson(String str) => UpdatedCustomerProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedCustomerProduct.fromJson(Map<String, dynamic> json) => UpdatedCustomerProduct(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        product: json["product"] == null ? [] : List<Product>.from(json["product"]!.map((x) => Product.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Product {
  String? name;
  List<Category>? categories;
  String? fabricImage;
  dynamic customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuantity;
  String? fabDashNumber;
  String? quantityType;
  String? productNumber;
  String? gender;
  String? id;

  Product({
    this.name,
    this.categories,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricName,
    this.fabDashNumber,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.productNumber,
    this.gender,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabDashNumber: json["fabDashNumber"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"].toString(),
        quantityType: json["quantityType"],
        productNumber: json["productNumber"],
        gender:json['gender'],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "gender":gender,
        "fabDashNumber": fabDashNumber,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "productNumber": productNumber,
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


class OrderStatus {
  String? storeId;
  String? customerId;
  String? productId;
  String? orderNumber;
  bool? status;
  bool? activeStatus;
  String? id;
  List<dynamic>? aligned;
  List<dynamic>? notAssignedProductIds;
  List<dynamic>? cutterStatus;
  List<dynamic>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  OrderStatus({
    this.storeId,
    this.customerId,
    this.productId,
    this.orderNumber,
    this.status,
    this.activeStatus,
    this.id,
    this.aligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.stitchingStatus,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory OrderStatus.fromRawJson(String str) => OrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        orderNumber: json["orderNumber"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        id: json["_id"],
        aligned: json["aligned"] == null ? [] : List<dynamic>.from(json["aligned"]!.map((x) => x)),
        notAssignedProductIds: json["notAssignedProductIds"] == null ? [] : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<dynamic>.from(json["cutterStatus"]!.map((x) => x)),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "orderNumber": orderNumber,
        "status": status,
        "activeStatus": activeStatus,
        "_id": id,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x)),
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x)),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
