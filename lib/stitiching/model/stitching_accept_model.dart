import 'dart:convert';

class StitchingAcceptModel {
  String? message;
  UpdatedOrder? updatedOrder;

  StitchingAcceptModel({
    this.message,
    this.updatedOrder,
  });

  factory StitchingAcceptModel.fromRawJson(String str) => StitchingAcceptModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StitchingAcceptModel.fromJson(Map<String, dynamic> json) => StitchingAcceptModel(
        message: json["message"],
        updatedOrder: json["updatedOrder"] == null ? null : UpdatedOrder.fromJson(json["updatedOrder"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "updatedOrder": updatedOrder?.toJson(),
      };
}

class UpdatedOrder {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  bool? activeStatus;
  List<Aligned>? aligned;
  List<dynamic>? notAssignedProductIds;
  List<CutterStatus>? cutterStatus;
  List<MasterTailorStatus>? mastertailorStatus;
  List<MasterTailorStatus>? stitchingStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? billInvoiceId;
  String? markedStatus;
  String? orderNumber;

  UpdatedOrder({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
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
    this.measurementId,
    this.billInvoiceId,
    this.markedStatus,
    this.orderNumber,
  });

  factory UpdatedOrder.fromRawJson(String str) => UpdatedOrder.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedOrder.fromJson(Map<String, dynamic> json) => UpdatedOrder(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null ? [] : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<CutterStatus>.from(json["cutterStatus"]!.map((x) => CutterStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<MasterTailorStatus>.from(json["mastertailorStatus"]!.map((x) => MasterTailorStatus.fromJson(x))),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<MasterTailorStatus>.from(json["stitchingStatus"]!.map((x) => MasterTailorStatus.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
        billInvoiceId: json["billInvoiceID"],
        markedStatus: json["markedStatus"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "status": status,
        "activeStatus": activeStatus,
        "aligned": aligned == null ? [] : List<dynamic>.from(aligned!.map((x) => x.toJson())),
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "measurementID": measurementId,
        "billInvoiceID": billInvoiceId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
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

  CutterStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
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
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
      };
}

class MasterTailorStatus {
  String? status;
  String? workerId;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;

  MasterTailorStatus({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
  });

  factory MasterTailorStatus.fromRawJson(String str) => MasterTailorStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MasterTailorStatus.fromJson(Map<String, dynamic> json) => MasterTailorStatus(
        status: json["status"],
        workerId: json["workerId"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"] == null ? null : DateTime.parse(json["timmer"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
      };
}
