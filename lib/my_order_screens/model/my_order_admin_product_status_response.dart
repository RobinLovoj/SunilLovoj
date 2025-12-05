import 'dart:convert';

class MyOrderAdminProductStatusResponse {
  String? message;
  UpdatedOrder? updatedOrder;

  MyOrderAdminProductStatusResponse({
    this.message,
    this.updatedOrder,
  });

  factory MyOrderAdminProductStatusResponse.fromRawJson(String str) =>
      MyOrderAdminProductStatusResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrderAdminProductStatusResponse.fromJson(Map<String, dynamic> json) => MyOrderAdminProductStatusResponse(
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
  List<dynamic>? reAligned;
  List<dynamic>? notAssignedProductIds;
  List<CutterStatus>? cutterStatus;
  List<dynamic>? mastertailorStatus;
  List<dynamic>? stitchingStatus;
  List<dynamic>? qcStatus;
  List<dynamic>? deliveryStatus;
  List<dynamic>? stylishStatus;
  List<dynamic>? adminStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? specialIntructionId;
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
        reAligned: json["reAligned"] == null ? [] : List<dynamic>.from(json["reAligned"]!.map((x) => x)),
        notAssignedProductIds: json["notAssignedProductIds"] == null
            ? []
            : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null
            ? []
            : List<CutterStatus>.from(json["cutterStatus"]!.map((x) => CutterStatus.fromJson(x))),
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
        "billInvoiceID": billInvoiceId,
        "markedStatus": markedStatus,
        "orderNumber": orderNumber,
      };
}

class Aligned {
  String? productId;
  String? alignedTo;
  String? editedRole;
  String? workerName;
  bool? alignedStatus;
  String? id;

  Aligned({
    this.productId,
    this.alignedTo,
    this.editedRole,
    this.workerName,
    this.alignedStatus,
    this.id,
  });

  factory Aligned.fromRawJson(String str) => Aligned.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Aligned.fromJson(Map<String, dynamic> json) => Aligned(
        productId: json["productId"],
        alignedTo: json["alignedTo"],
        editedRole: json["editedRole"],
        workerName: json["workerName"],
        alignedStatus: json["alignedStatus"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "alignedTo": alignedTo,
        "editedRole": editedRole,
        "workerName": workerName,
        "alignedStatus": alignedStatus,
        "_id": id,
      };
}

class CutterStatus {
  String? status;
  String? workerId;
  String? editedRole;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;

  CutterStatus({
    this.status,
    this.workerId,
    this.editedRole,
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
        editedRole: json["editedRole"],
        workerName: json["workerName"],
        productId: json["productId"],
        problem: json["problem"],
        timmer: json["timmer"] == null ? null : DateTime.parse(json["timmer"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "workerId": workerId,
        "editedRole": editedRole,
        "workerName": workerName,
        "productId": productId,
        "problem": problem,
        "timmer": timmer?.toIso8601String(),
        "_id": id,
      };
}
