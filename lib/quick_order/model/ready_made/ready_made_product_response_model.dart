import 'dart:convert';

class ReadyMadeProductResponseModel {
  final bool? status;
  final String? message;
  final OrderStatus? orderStatus;
  final SavedCustomerReadymadeProduct? savedCustomerReadymadeProduct;

  ReadyMadeProductResponseModel({
    this.status,
    this.message,
    this.orderStatus,
    this.savedCustomerReadymadeProduct,
  });

  factory ReadyMadeProductResponseModel.fromRawJson(String str) =>
      ReadyMadeProductResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeProductResponseModel.fromJson(Map<String, dynamic> json) => ReadyMadeProductResponseModel(
        status: json["status"],
        message: json["message"],
        orderStatus: json["orderStatus"] == null ? null : OrderStatus.fromJson(json["orderStatus"]),
        savedCustomerReadymadeProduct: json["savedCustomerReadymadeProduct"] == null
            ? null
            : SavedCustomerReadymadeProduct.fromJson(json["savedCustomerReadymadeProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "orderStatus": orderStatus?.toJson(),
        "savedCustomerReadymadeProduct": savedCustomerReadymadeProduct?.toJson(),
      };
}

class OrderStatus {
  final String? id;
  final String? storeId;
  final String? customerId;
  final String? readyMadeProductId;
  final bool? status;
  final bool? activeStatus;
  final bool? embroidery;
  final bool? worker;
  final List<dynamic>? aligned;
  final List<dynamic>? reAligned;
  final List<dynamic>? notAssignedProductIds;
  final List<dynamic>? cutterStatus;
  final List<dynamic>? mastertailorStatus;
  final List<dynamic>? embroideryStatus;
  final List<dynamic>? workerStatus;
  final List<dynamic>? stitchingStatus;
  final List<dynamic>? qcStatus;
  final List<dynamic>? deliveryStatus;
  final List<dynamic>? stylishStatus;
  final List<dynamic>? adminStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  OrderStatus({
    this.id,
    this.storeId,
    this.customerId,
    this.readyMadeProductId,
    this.status,
    this.activeStatus,
    this.embroidery,
    this.worker,
    this.aligned,
    this.reAligned,
    this.notAssignedProductIds,
    this.cutterStatus,
    this.mastertailorStatus,
    this.embroideryStatus,
    this.workerStatus,
    this.stitchingStatus,
    this.qcStatus,
    this.deliveryStatus,
    this.stylishStatus,
    this.adminStatus,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory OrderStatus.fromRawJson(String str) => OrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        readyMadeProductId: json["readyMadeProductID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        embroidery: json["embroidery"],
        worker: json["worker"],
        aligned: json["aligned"] == null ? [] : List<dynamic>.from(json["aligned"]!.map((x) => x)),
        reAligned: json["reAligned"] == null ? [] : List<dynamic>.from(json["reAligned"]!.map((x) => x)),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<dynamic>.from(json["cutterStatus"]!.map((x) => x)),
        mastertailorStatus:
            json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        embroideryStatus:
            json["embroideryStatus"] == null ? [] : List<dynamic>.from(json["embroideryStatus"]!.map((x) => x)),
        workerStatus: json["workerStatus"] == null ? [] : List<dynamic>.from(json["workerStatus"]!.map((x) => x)),
        stitchingStatus:
            json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
        qcStatus: json["QCStatus"] == null ? [] : List<dynamic>.from(json["QCStatus"]!.map((x) => x)),
        deliveryStatus: json["deliveryStatus"] == null ? [] : List<dynamic>.from(json["deliveryStatus"]!.map((x) => x)),
        stylishStatus: json["stylishStatus"] == null ? [] : List<dynamic>.from(json["stylishStatus"]!.map((x) => x)),
        adminStatus: json["adminStatus"] == null ? [] : List<dynamic>.from(json["adminStatus"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "readyMadeProductID": readyMadeProductId,
        "status": status,
        "activeStatus": activeStatus,
        "embroidery": embroidery,
        "worker": worker,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x)),
        "reAligned": reAligned == null ? [] : List<dynamic>.from(reAligned!.map((x) => x)),
        "notAssignedProductIds":
            notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x)),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "embroideryStatus": embroideryStatus == null ? [] : List<dynamic>.from(embroideryStatus!.map((x) => x)),
        "workerStatus": workerStatus == null ? [] : List<dynamic>.from(workerStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x)),
        "deliveryStatus": deliveryStatus == null ? [] : List<dynamic>.from(deliveryStatus!.map((x) => x)),
        "stylishStatus": stylishStatus == null ? [] : List<dynamic>.from(stylishStatus!.map((x) => x)),
        "adminStatus": adminStatus == null ? [] : List<dynamic>.from(adminStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class SavedCustomerReadymadeProduct {
  final String? id;
  final String? storeId;
  final String? customerId;
  final List<Product>? products;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  SavedCustomerReadymadeProduct({
    this.id,
    this.storeId,
    this.customerId,
    this.products,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedCustomerReadymadeProduct.fromRawJson(String str) =>
      SavedCustomerReadymadeProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCustomerReadymadeProduct.fromJson(Map<String, dynamic> json) => SavedCustomerReadymadeProduct(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Product {
  final String? gender;
  final String? productName;
  final String? productNumber;
  final String? productPrice;
  final String? readymadeProductImage;
  final Size? size;
  final String? id;

  Product({
    this.gender,
    this.productName,
    this.productNumber,
    this.productPrice,
    this.readymadeProductImage,
    this.size,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"] == null ? null : json["productPrice"].toString(),
        readymadeProductImage: json["ReadymadeProductImage"],
        size: json["Size"] == null ? null : Size.fromJson(json["Size"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "ReadymadeProductImage": readymadeProductImage,
        "Size": size?.toJson(),
        "_id": id,
      };
}

class Size {
  final int? xxl;
  final String? id;
  final int? xl;
  final int? l;
  final int? xxxl;
  final int? m;
  final int? s;
  final int? xs;

  Size({
    this.xxl,
    this.id,
    this.xl,
    this.l,
    this.xxxl,
    this.m,
    this.s,
    this.xs,
  });

  factory Size.fromRawJson(String str) => Size.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Size.fromJson(Map<String, dynamic> json) => Size(
        xxl: json["xxl"],
        id: json["_id"],
        xl: json["xl"],
        l: json["l"],
        xxxl: json["xxxl"],
        m: json["m"],
        s: json["s"],
        xs: json["xs"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "_id": id,
        "xl": xl,
        "l": l,
        "xxxl": xxxl,
        "m": m,
        "s": s,
        "xs": xs,
      };
}
