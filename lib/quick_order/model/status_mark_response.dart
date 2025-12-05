import 'dart:convert';

class QuickOrderMarkStatus {
  bool? success;
  String? message;
  QuickorderStatus? quickorderStatus;

  QuickOrderMarkStatus({
    this.success,
    this.message,
    this.quickorderStatus,
  });

  factory QuickOrderMarkStatus.fromRawJson(String str) => QuickOrderMarkStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderMarkStatus.fromJson(Map<String, dynamic> json) => QuickOrderMarkStatus(
        success: json["success"],
        message: json["message"],
        quickorderStatus: json["quickorderStatus"] == null ? null : QuickorderStatus.fromJson(json["quickorderStatus"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "quickorderStatus": quickorderStatus?.toJson(),
      };
}

class QuickorderStatus {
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
  String? orderNumber;
  String? markedStatus;

  QuickorderStatus({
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
    this.orderNumber,
    this.markedStatus,
  });

  factory QuickorderStatus.fromRawJson(String str) => QuickorderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickorderStatus.fromJson(Map<String, dynamic> json) => QuickorderStatus(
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
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        markedStatus: json["markedStatus"],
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
        "orderNumber": orderNumber,
        "markedStatus": markedStatus,
      };
}
