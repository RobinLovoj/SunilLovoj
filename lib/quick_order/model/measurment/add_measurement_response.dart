import 'dart:convert';

class QuickOrderAddMeasurementResponse {
  bool? success;
  String? message;
  Data? data;
  OrderStatus? orderStatus;
  SavedCustomerMesurment? savedCustomerMesurment;

  QuickOrderAddMeasurementResponse({
    this.success,
    this.message,
    this.data,
    this.orderStatus,
    this.savedCustomerMesurment,
  });

  factory QuickOrderAddMeasurementResponse.fromRawJson(String str) =>
      QuickOrderAddMeasurementResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderAddMeasurementResponse.fromJson(Map<String, dynamic> json) => QuickOrderAddMeasurementResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json['data']),
        orderStatus: json["orderStatus"] == null ? null : OrderStatus.fromJson(json["orderStatus"]),
        savedCustomerMesurment: json["savedCustomerMesurment"] == null
            ? json["existingCustomerMesurment"] == null
                ? json['savedCustomerMesurmentAlteration'] == null
                    ? null
                    : SavedCustomerMesurment.fromJson(json["savedCustomerMesurmentAlteration"])
                : SavedCustomerMesurment.fromJson(json["existingCustomerMesurment"])
            : SavedCustomerMesurment.fromJson(json["savedCustomerMesurment"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data,
        "orderStatus": orderStatus?.toJson(),
        "savedCustomerMesurment": savedCustomerMesurment?.toJson(),
        "existingCustomerMesurment": savedCustomerMesurment?.toJson(),
      };
}

class Data {
  int? productsMeasurementUpdatedCount;
  int? productsMeasurementInsertedCount;

  Data({
    this.productsMeasurementUpdatedCount,
    this.productsMeasurementInsertedCount,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productsMeasurementUpdatedCount: json["productsMeasurementUpdatedCount"],
        productsMeasurementInsertedCount: json["productsMeasurementInsertedCount"],
      );

  Map<String, dynamic> toJson() => {
        "productsMeasurementUpdatedCount": productsMeasurementUpdatedCount,
        "productsMeasurementInsertedCount": productsMeasurementInsertedCount,
      };
}

class OrderStatus {
  String? id;
  String? storeId;
  String? customerId;
  String? productId;
  bool? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? measurementId;

  OrderStatus({
    this.id,
    this.storeId,
    this.customerId,
    this.productId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.measurementId,
  });

  factory OrderStatus.fromRawJson(String str) => OrderStatus.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderStatus.fromJson(Map<String, dynamic> json) => OrderStatus(
        id: json["_id"],
        storeId: json["storeID"],
        customerId: json["customerID"],
        productId: json["productID"],
        status: json["status"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        measurementId: json["measurementID"],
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
      };
}

class SavedCustomerMesurment {
  String? storeId;
  String? customerId;
  List<Product>? products;
  String? id;
  DateTime? timestamps;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  SavedCustomerMesurment({
    this.storeId,
    this.customerId,
    this.products,
    this.id,
    this.timestamps,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory SavedCustomerMesurment.fromRawJson(String str) => SavedCustomerMesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCustomerMesurment.fromJson(Map<String, dynamic> json) => SavedCustomerMesurment(
        storeId: json["storeId"],
        customerId: json["customerId"],
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
        id: json["_id"],
        timestamps: json["timestamps"] == null ? null : DateTime.parse(json["timestamps"]),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "_id": id,
        "timestamps": timestamps?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Product {
  String? productId;
  String? name;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  List<Mesurment>? mesurments;
  String? id;

  Product({
    this.productId,
    this.name,
    this.mesurments,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["productId"],
        name: json["name"],
        measurmentVoiceRecording: json['MeasurmentVoiceRecording'] == null
            ? []
            : List<String>.from(json["MeasurmentVoiceRecording"]!.map((x) => x)),
        measurmentSizePreference: json['MeasurmentSizePreference'],
        mesurments: json["mesurments"] == null
            ? []
            : List<Mesurment>.from(json["mesurments"]!.map((x) => Mesurment.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        'MeasurmentVoiceRecording': measurmentVoiceRecording == null ? [] : List<dynamic>.from(measurmentVoiceRecording!.map((x)=> x)),
        'MeasurmentSizePreference': measurmentSizePreference,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Mesurment {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? id;
  String? customerOwnMeasurmentImage;

  Mesurment({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.id,
    this.customerOwnMeasurmentImage,
  });

  factory Mesurment.fromRawJson(String str) => Mesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mesurment.fromJson(Map<String, dynamic> json) => Mesurment(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        id: json["_id"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "_id": id,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
      };
}
