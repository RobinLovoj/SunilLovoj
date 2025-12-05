import 'dart:convert';

class QcPassFailResponse {
  bool? success;
  String? message;
  OrderInfo? orderInfo;
  SavedWorkerLog? savedWorkerLog;

  QcPassFailResponse({
    this.success,
    this.message,
    this.orderInfo,
    this.savedWorkerLog,
  });

  factory QcPassFailResponse.fromRawJson(String str) => QcPassFailResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QcPassFailResponse.fromJson(Map<String, dynamic> json) => QcPassFailResponse(
        success: json["success"],
        message: json["message"],
        orderInfo: json["orderInfo"] == null ? null : OrderInfo.fromJson(json["orderInfo"]),
        savedWorkerLog: json["savedWorkerLog"] == null ? null : SavedWorkerLog.fromJson(json["savedWorkerLog"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "orderInfo": orderInfo?.toJson(),
        "savedWorkerLog": savedWorkerLog?.toJson(),
      };
}

class OrderInfo {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  bool? activeStatus;
  List<Aligned>? aligned;
  List<ReAligned>? reAligned;
  List<dynamic>? notAssignedProductIds;
  List<Status>? cutterStatus;
  List<Status>? mastertailorStatus;
  List<Status>? stitchingStatus;
  List<Status>? qcStatus;
  List<dynamic>? deliveryStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;
  String? billInvoiceId;
  String? markedStatus;
  String? orderNumber;

  OrderInfo({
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

  factory OrderInfo.fromRawJson(String str) => OrderInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderInfo.fromJson(Map<String, dynamic> json) => OrderInfo(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        activeStatus: json["activeStatus"],
        aligned: json["aligned"] == null ? [] : List<Aligned>.from(json["aligned"]!.map((x) => Aligned.fromJson(x))),
        reAligned: json["reAligned"] == null ? [] : List<ReAligned>.from(json["reAligned"]!.map((x) => ReAligned.fromJson(x))),
        notAssignedProductIds: json["notAssignedProductIds"] == null ? [] : List<dynamic>.from(json["notAssignedProductIds"]!.map((x) => x)),
        cutterStatus: json["cutterStatus"] == null ? [] : List<Status>.from(json["cutterStatus"]!.map((x) => Status.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<Status>.from(json["mastertailorStatus"]!.map((x) => Status.fromJson(x))),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<Status>.from(json["stitchingStatus"]!.map((x) => Status.fromJson(x))),
        qcStatus: json["QCStatus"] == null ? [] : List<Status>.from(json["QCStatus"]!.map((x) => Status.fromJson(x))),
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
        "reAligned": reAligned == null ? [] : List<dynamic>.from(reAligned!.map((x) => x.toJson())),
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x)),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x.toJson())),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x.toJson())),
        "QCStatus": qcStatus == null ? [] : List<dynamic>.from(qcStatus!.map((x) => x.toJson())),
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

class Status {
  String? status;
  String? workerId;
  String? workerName;
  String? productId;
  bool? problem;
  DateTime? timmer;
  String? id;

  Status({
    this.status,
    this.workerId,
    this.workerName,
    this.productId,
    this.problem,
    this.timmer,
    this.id,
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

class ReAligned {
  String? workerId;
  String? productId;
  String? reAlignedTo;
  String? workerName;
  bool? reAlignedStatus;
  String? id;

  ReAligned({
    this.workerId,
    this.productId,
    this.reAlignedTo,
    this.workerName,
    this.reAlignedStatus,
    this.id,
  });

  factory ReAligned.fromRawJson(String str) => ReAligned.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReAligned.fromJson(Map<String, dynamic> json) => ReAligned(
        workerId: json["workerId"],
        productId: json["productId"],
        reAlignedTo: json["reAlignedTo"],
        workerName: json["workerName"],
        reAlignedStatus: json["reAlignedStatus"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "workerId": workerId,
        "productId": productId,
        "reAlignedTo": reAlignedTo,
        "workerName": workerName,
        "reAlignedStatus": reAlignedStatus,
        "_id": id,
      };
}

class SavedWorkerLog {
  String? storeId;
  String? workerId;
  bool? orderStatus;
  String? customerId;
  String? orderId;
  String? productId;
  String? productNumber;
  bool? problem;
  String? role;
  QcLog? qcLog;
  String? id;
  List<dynamic>? problemStatements;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SavedWorkerLog({
    this.storeId,
    this.workerId,
    this.orderStatus,
    this.customerId,
    this.orderId,
    this.productId,
    this.productNumber,
    this.problem,
    this.role,
    this.qcLog,
    this.id,
    this.problemStatements,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedWorkerLog.fromRawJson(String str) => SavedWorkerLog.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedWorkerLog.fromJson(Map<String, dynamic> json) => SavedWorkerLog(
        storeId: json["storeId"],
        workerId: json["workerId"],
        orderStatus: json["orderStatus"],
        customerId: json["customerId"],
        orderId: json["orderId"],
        productId: json["productId"],
        productNumber: json["productNumber"],
        problem: json["problem"],
        role: json["role"],
        qcLog: json["qcLog"] == null ? null : QcLog.fromJson(json["qcLog"]),
        id: json["_id"],
        problemStatements: json["problemStatements"] == null ? [] : List<dynamic>.from(json["problemStatements"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "workerId": workerId,
        "orderStatus": orderStatus,
        "customerId": customerId,
        "orderId": orderId,
        "productId": productId,
        "productNumber": productNumber,
        "problem": problem,
        "role": role,
        "qcLog": qcLog?.toJson(),
        "_id": id,
        "problemStatements": problemStatements == null ? [] : List<dynamic>.from(problemStatements!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class QcLog {
  bool? productCheckStatus;
  ReAlign? reAlign;
  List<Style>? styles;
  List<Mesurment>? mesurments;
  List<Style>? contrastStyles;
  String? stylesPercentage;
  String? measurementsPercentage;
  String? contrastStylesPercentage;
  String? overallPercentage;

  QcLog({
    this.productCheckStatus,
    this.reAlign,
    this.styles,
    this.mesurments,
    this.contrastStyles,
    this.stylesPercentage,
    this.measurementsPercentage,
    this.contrastStylesPercentage,
    this.overallPercentage,
  });

  factory QcLog.fromRawJson(String str) => QcLog.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QcLog.fromJson(Map<String, dynamic> json) => QcLog(
        productCheckStatus: json["productCheckStatus"],
        reAlign: json["reAlign"] == null ? null : ReAlign.fromJson(json["reAlign"]),
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        mesurments: json["mesurments"] == null ? [] : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        contrastStyles: json["contrastStyles"] == null ? [] : List<Style>.from(json["contrastStyles"]!.map((x) => Style.fromJson(x))),
        stylesPercentage: json["stylesPercentage"],
        measurementsPercentage: json["measurementsPercentage"],
        contrastStylesPercentage: json["contrastStylesPercentage"],
        overallPercentage: json["overallPercentage"],
      );

  Map<String, dynamic> toJson() => {
        "productCheckStatus": productCheckStatus,
        "reAlign": reAlign?.toJson(),
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "contrastStyles": contrastStyles == null ? [] : List<dynamic>.from(contrastStyles!.map((x) => x.toJson())),
        "stylesPercentage": stylesPercentage,
        "measurementsPercentage": measurementsPercentage,
        "contrastStylesPercentage": contrastStylesPercentage,
        "overallPercentage": overallPercentage,
      };
}

class Style {
  String? styleName;
  bool? qcCheck;
  String? id;

  Style({
    this.styleName,
    this.qcCheck,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        styleName: json["styleName"],
        qcCheck: json["qcCheck"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "qcCheck": qcCheck,
        "_id": id,
      };
}

class Mesurment {
  String? mesurmentName;
  bool? qcCheck;
  String? id;

  Mesurment({
    this.mesurmentName,
    this.qcCheck,
    this.id,
  });

  factory Mesurment.fromRawJson(String str) => Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        qcCheck: json["qcCheck"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "qcCheck": qcCheck,
        "_id": id,
      };
}

class ReAlign {
  String? masterTailorName;
  String? masterTailorId;
  String? role;
  bool? reverted;

  ReAlign({
    this.masterTailorName,
    this.masterTailorId,
    this.role,
    this.reverted,
  });

  factory ReAlign.fromRawJson(String str) => ReAlign.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReAlign.fromJson(Map<String, dynamic> json) => ReAlign(
        masterTailorName: json["masterTailorName"],
        masterTailorId: json["masterTailorId"],
        role: json["role"],
        reverted: json["reverted"],
      );

  Map<String, dynamic> toJson() => {
        "masterTailorName": masterTailorName,
        "masterTailorId": masterTailorId,
        "role": role,
        "reverted": reverted,
      };
}
