// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class StylistInprogressCompleteModel {
  bool? success;
  String? message;
  int? totalCount;
  String? page;
  ShowingResult? showingResult;
  int? count;
  List<MyOrder>? myOrders;

  StylistInprogressCompleteModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.count,
    this.myOrders,
  });

  factory StylistInprogressCompleteModel.fromRawJson(String str) => StylistInprogressCompleteModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistInprogressCompleteModel.fromJson(Map<String, dynamic> json) => StylistInprogressCompleteModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        count: json["count"],
        myOrders: json["myOrders"] == null ? [] : List<MyOrder>.from(json["myOrders"]!.map((x) => MyOrder.fromJson(x))),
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

class MyOrder {
  String? id;
  DateTime? createdAt;
  List<QuickOrderStatusonline>? quickOrderStatusonline;
  WorkerInfo? workerInfo;
  ProductData? productData;
  AppointmentData? appointmentData;

  MyOrder({
    this.id,
    this.createdAt,
    this.quickOrderStatusonline,
    this.workerInfo,
    this.productData,
    this.appointmentData,
  });

  factory MyOrder.fromRawJson(String str) => MyOrder.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyOrder.fromJson(Map<String, dynamic> json) => MyOrder(
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        quickOrderStatusonline:
            json["quickOrderStatusonline"] == null ? [] : List<QuickOrderStatusonline>.from(json["quickOrderStatusonline"]!.map((x) => QuickOrderStatusonline.fromJson(x))),
        workerInfo: json["WorkerInfo"] == null ? null : WorkerInfo.fromJson(json["WorkerInfo"]),
        productData: json["productData"] == null ? null : ProductData.fromJson(json["productData"]),
        appointmentData: json["appointmentData"] == null ? null : AppointmentData.fromJson(json["appointmentData"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "quickOrderStatusonline": quickOrderStatusonline == null ? [] : List<dynamic>.from(quickOrderStatusonline!.map((x) => x.toJson())),
        "WorkerInfo": workerInfo?.toJson(),
        "productData": productData?.toJson(),
        "appointmentData": appointmentData?.toJson(),
      };
}

class AppointmentData {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  String? orderNumber;
  bool? measurmentpresent;
  bool? acceptappointement;
  DateTime? appointmentDate;
  String? appointmentTimeSlot;
  bool? offlineAppointment;
  int? serviceCharges;
  String? customerName;
  String? customerNumber;
  String? customerEmail;
  String? location;
  String? customerFullAddress;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  bool? onlineAppointment;
  bool? onlineAppointmentForWholeProcess;
  bool? offlineAppointmentForWholeProcess;

  AppointmentData({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.orderNumber,
    this.measurmentpresent,
    this.acceptappointement,
    this.appointmentDate,
    this.appointmentTimeSlot,
    this.offlineAppointment,
    this.serviceCharges,
    this.customerName,
    this.customerNumber,
    this.customerEmail,
    this.location,
    this.customerFullAddress,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.onlineAppointment,
    this.onlineAppointmentForWholeProcess,
    this.offlineAppointmentForWholeProcess,
  });

  factory AppointmentData.fromRawJson(String str) => AppointmentData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AppointmentData.fromJson(Map<String, dynamic> json) => AppointmentData(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        measurmentpresent: json["measurmentpresent"],
        acceptappointement: json["acceptappointement"],
        appointmentDate: json["appointmentDate"] == null ? null : DateTime.parse(json["appointmentDate"]),
        appointmentTimeSlot: json["appointmentTimeSlot"],
        offlineAppointment: json["offlineAppointment"],
        serviceCharges: json["serviceCharges"],
        customerName: json["CustomerName"],
        customerNumber: json["CustomerNumber"],
        customerEmail: json["CustomerEmail"],
        location: json["location"],
        customerFullAddress: json["customerFullAddress"],
        description: json["Description"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        onlineAppointment: json["onlineAppointment"],
        onlineAppointmentForWholeProcess: json["onlineAppointmentForWholeProcess"],
        offlineAppointmentForWholeProcess: json["offlineAppointmentForWholeProcess"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeID": storeId,
        "customerID": customerId,
        "productID": productId,
        "orderNumber": orderNumber,
        "measurmentpresent": measurmentpresent,
        "acceptappointement": acceptappointement,
        "appointmentDate":
            "${appointmentDate!.year.toString().padLeft(4, '0')}-${appointmentDate!.month.toString().padLeft(2, '0')}-${appointmentDate!.day.toString().padLeft(2, '0')}",
        "appointmentTimeSlot": appointmentTimeSlot,
        "offlineAppointment": offlineAppointment,
        "serviceCharges": serviceCharges,
        "CustomerName": customerName,
        "CustomerNumber": customerNumber,
        "CustomerEmail": customerEmail,
        "location": location,
        "customerFullAddress": customerFullAddress,
        "Description": description,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "onlineAppointment": onlineAppointment,
        "onlineAppointmentForWholeProcess": onlineAppointmentForWholeProcess,
        "offlineAppointmentForWholeProcess": offlineAppointmentForWholeProcess,
      };
}

class ProductData {
  String? id;
  String? storeId;
  String? customerId;
  List<Product>? product;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  ProductData({
    this.id,
    this.storeId,
    this.customerId,
    this.product,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ProductData.fromRawJson(String str) => ProductData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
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
  String? fabricName;
  String? fabricMaterial;
  double? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? perMeterPrice;
  String? id;

  Product({
    this.name,
    this.categories,
    this.fabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.perMeterPrice,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        fabricImage: json["fabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"]?.toDouble(),
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        perMeterPrice: json["perMeterPrice"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "perMeterPrice": perMeterPrice,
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
  List<NotAssignedProductId>? notAssignedProductIds;
  List<CutterStatus>? cutterStatus;
  List<dynamic>? mastertailorStatus;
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
        notAssignedProductIds:
            json["notAssignedProductIds"] == null ? [] : List<NotAssignedProductId>.from(json["notAssignedProductIds"]!.map((x) => NotAssignedProductId.fromJson(x))),
        cutterStatus: json["cutterStatus"] == null ? [] : List<CutterStatus>.from(json["cutterStatus"]!.map((x) => CutterStatus.fromJson(x))),
        mastertailorStatus: json["mastertailorStatus"] == null ? [] : List<dynamic>.from(json["mastertailorStatus"]!.map((x) => x)),
        stitchingStatus: json["stitchingStatus"] == null ? [] : List<dynamic>.from(json["stitchingStatus"]!.map((x) => x)),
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
        "notAssignedProductIds": notAssignedProductIds == null ? [] : List<dynamic>.from(notAssignedProductIds!.map((x) => x.toJson())),
        "cutterStatus": cutterStatus == null ? [] : List<dynamic>.from(cutterStatus!.map((x) => x.toJson())),
        "mastertailorStatus": mastertailorStatus == null ? [] : List<dynamic>.from(mastertailorStatus!.map((x) => x)),
        "stitchingStatus": stitchingStatus == null ? [] : List<dynamic>.from(stitchingStatus!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "orderNumber": orderNumber,
        "billInvoiceID": billInvoiceId,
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

class NotAssignedProductId {
  String? productId;
  String? id;

  NotAssignedProductId({
    this.productId,
    this.id,
  });

  factory NotAssignedProductId.fromRawJson(String str) => NotAssignedProductId.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotAssignedProductId.fromJson(Map<String, dynamic> json) => NotAssignedProductId(
        productId: json["productId"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "_id": id,
      };
}

class WorkerInfo {
  String? storeId;
  bool? orderStatus;
  String? productId;
  String? orderNumber;
  String? workerId;
  String? createdAt;
  String? type;

  WorkerInfo({
    this.storeId,
    this.orderStatus,
    this.productId,
    this.orderNumber,
    this.workerId,
    this.createdAt,
    this.type,
  });

  factory WorkerInfo.fromRawJson(String str) => WorkerInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WorkerInfo.fromJson(Map<String, dynamic> json) => WorkerInfo(
        storeId: json["storeId"],
        orderStatus: json["orderStatus"],
        productId: json["productId"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        workerId: json["workerId"],
        createdAt: json['createdAt'],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "orderStatus": orderStatus,
        "productId": productId,
        "orderNumber": orderNumber,
        "createdAt": createdAt,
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
