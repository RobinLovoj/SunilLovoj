import 'dart:convert';

class ReadyMadeAccessoriesResponseModel {
  final bool? status;
  final String? message;
  final OrderStatus? orderStatus;
  final SavedCustomerReadymadeAccessories? savedCustomerReadymadeAccessories;

  ReadyMadeAccessoriesResponseModel({
    this.status,
    this.message,
    this.orderStatus,
    this.savedCustomerReadymadeAccessories,
  });

  factory ReadyMadeAccessoriesResponseModel.fromRawJson(String str) =>
      ReadyMadeAccessoriesResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeAccessoriesResponseModel.fromJson(Map<String, dynamic> json) => ReadyMadeAccessoriesResponseModel(
        status: json["status"],
        message: json["message"],
        orderStatus: json["orderStatus"] == null ? null : OrderStatus.fromJson(json["orderStatus"]),
        savedCustomerReadymadeAccessories: json["savedCustomerReadymadeAccessories"] == null
            ? null
            : SavedCustomerReadymadeAccessories.fromJson(json["savedCustomerReadymadeAccessories"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "orderStatus": orderStatus?.toJson(),
        "savedCustomerReadymadeAccessories": savedCustomerReadymadeAccessories?.toJson(),
      };
}

class OrderStatus {
  final String? id;
  final String? storeId;
  final String? customerId;
  final String? readyMadeAccessoriesId;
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
    this.readyMadeAccessoriesId,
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
        readyMadeAccessoriesId: json["readyMadeAccessoriesID"],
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
        "readyMadeAccessoriesID": readyMadeAccessoriesId,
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

class SavedCustomerReadymadeAccessories {
  final String? id;
  final String? storeId;
  final String? customerId;
  final List<Accessory>? accessories;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  SavedCustomerReadymadeAccessories({
    this.id,
    this.storeId,
    this.customerId,
    this.accessories,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedCustomerReadymadeAccessories.fromRawJson(String str) =>
      SavedCustomerReadymadeAccessories.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCustomerReadymadeAccessories.fromJson(Map<String, dynamic> json) => SavedCustomerReadymadeAccessories(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        accessories: json["accessories"] == null
            ? []
            : List<Accessory>.from(json["accessories"]!.map((x) => Accessory.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "accessories": accessories == null ? [] : List<dynamic>.from(accessories!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Accessory {
  final String? gender;
  final String? accessoriesName;
  final String? accessoriesNumber;
  final String? accessoriesPrice;
  final String? readymadeAccessoriesImage;
  final int? quantity;
  final String? id;

  Accessory({
    this.gender,
    this.accessoriesName,
    this.accessoriesNumber,
    this.accessoriesPrice,
    this.readymadeAccessoriesImage,
    this.quantity,
    this.id,
  });

  factory Accessory.fromRawJson(String str) => Accessory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Accessory.fromJson(Map<String, dynamic> json) => Accessory(
        gender: json["gender"],
        accessoriesName: json["accessoriesName"],
        accessoriesNumber: json["accessoriesNumber"],
        accessoriesPrice: json["accessoriesPrice"] == null ? null : json["accessoriesPrice"].toString(),
        readymadeAccessoriesImage: json["ReadymadeAccessoriesImage"],
        quantity: json["Quantity"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "accessoriesName": accessoriesName,
        "accessoriesNumber": accessoriesNumber,
        "accessoriesPrice": accessoriesPrice,
        "ReadymadeAccessoriesImage": readymadeAccessoriesImage,
        "Quantity": quantity,
        "_id": id,
      };
}
