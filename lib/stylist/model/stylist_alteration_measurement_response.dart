import 'dart:convert';

class StylistAlterationMeasurementResponse {
  bool? success;
  String? message;
  AlterationMeasurementData? data;
  ExistingCustomerMeasurement? existingCustomerMesurment;

  StylistAlterationMeasurementResponse({
    this.success,
    this.message,
    this.data,
    this.existingCustomerMesurment,
  });

  factory StylistAlterationMeasurementResponse.fromRawJson(String str) =>
      StylistAlterationMeasurementResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistAlterationMeasurementResponse.fromJson(Map<String, dynamic> json) =>
      StylistAlterationMeasurementResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : AlterationMeasurementData.fromJson(json["data"]),
        existingCustomerMesurment: json["existingCustomerMesurment"] == null
            ? null
            : ExistingCustomerMeasurement.fromJson(json["existingCustomerMesurment"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
        "existingCustomerMesurment": existingCustomerMesurment?.toJson(),
      };
}

class AlterationMeasurementData {
  int? productsMeasurementUpdatedCount;

  AlterationMeasurementData({
    this.productsMeasurementUpdatedCount,
  });

  factory AlterationMeasurementData.fromRawJson(String str) =>
      AlterationMeasurementData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AlterationMeasurementData.fromJson(Map<String, dynamic> json) =>
      AlterationMeasurementData(
        productsMeasurementUpdatedCount: json["productsMeasurementUpdatedCount"],
      );

  Map<String, dynamic> toJson() => {
        "productsMeasurementUpdatedCount": productsMeasurementUpdatedCount,
      };
}

class ExistingCustomerMeasurement {
  String? id;
  String? stylishId;
  String? customerId;
  String? orderId;
  List<AlterationProduct>? products;
  String? createdAt;
  String? updatedAt;
  int? v;

  ExistingCustomerMeasurement({
    this.id,
    this.stylishId,
    this.customerId,
    this.orderId,
    this.products,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ExistingCustomerMeasurement.fromRawJson(String str) =>
      ExistingCustomerMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ExistingCustomerMeasurement.fromJson(Map<String, dynamic> json) =>
      ExistingCustomerMeasurement(
        id: json["_id"],
        stylishId: json["stylish_id"],
        customerId: json["customerId"],
        orderId: json["orderId"],
        products: json["products"] == null
            ? []
            : List<AlterationProduct>.from(json["products"]!.map((x) => AlterationProduct.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "stylish_id": stylishId,
        "customerId": customerId,
        "orderId": orderId,
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}

class AlterationProduct {
  String? productId;
  List<String>? measurmentVoiceRecording;
  String? measurmentSizePreference;
  String? name;
  List<AlterationMeasurement>? mesurments;
  String? id;

  AlterationProduct({
    this.productId,
    this.measurmentVoiceRecording,
    this.measurmentSizePreference,
    this.name,
    this.mesurments,
    this.id,
  });

  factory AlterationProduct.fromRawJson(String str) =>
      AlterationProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AlterationProduct.fromJson(Map<String, dynamic> json) => AlterationProduct(
        productId: json["productId"],
        measurmentVoiceRecording: json["MeasurmentVoiceRecording"] == null
            ? []
            : List<String>.from(json["MeasurmentVoiceRecording"]!.map((x) => x)),
        measurmentSizePreference: json["MeasurmentSizePreference"],
        name: json["name"],
        mesurments: json["mesurments"] == null
            ? []
            : List<AlterationMeasurement>.from(json["mesurments"]!.map((x) => AlterationMeasurement.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "MeasurmentVoiceRecording": measurmentVoiceRecording == null
            ? []
            : List<dynamic>.from(measurmentVoiceRecording!.map((x) => x)),
        "MeasurmentSizePreference": measurmentSizePreference,
        "name": name,
        "mesurments": mesurments == null ? [] : List<dynamic>.from(mesurments!.map((x) => x.toJson())),
        "_id": id,
      };
}

class AlterationMeasurement {
  String? mesurmentName;
  String? mesurmentNumber;
  String? mesurmentImage;
  String? size;
  String? alt1;
  String? alt2;
  String? customerOwnMeasurmentImage;
  String? id;

  AlterationMeasurement({
    this.mesurmentName,
    this.mesurmentNumber,
    this.mesurmentImage,
    this.size,
    this.alt1,
    this.alt2,
    this.customerOwnMeasurmentImage,
    this.id,
  });

  factory AlterationMeasurement.fromRawJson(String str) =>
      AlterationMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AlterationMeasurement.fromJson(Map<String, dynamic> json) => AlterationMeasurement(
        mesurmentName: json["mesurmentName"],
        mesurmentNumber: json["mesurmentNumber"],
        mesurmentImage: json["mesurmentImage"],
        size: json["size"],
        alt1: json["alt1"],
        alt2: json["alt2"],
        customerOwnMeasurmentImage: json["customerOwnMeasurmentImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "mesurmentName": mesurmentName,
        "mesurmentNumber": mesurmentNumber,
        "mesurmentImage": mesurmentImage,
        "size": size,
        "alt1": alt1,
        "alt2": alt2,
        "customerOwnMeasurmentImage": customerOwnMeasurmentImage,
        "_id": id,
      };
}
