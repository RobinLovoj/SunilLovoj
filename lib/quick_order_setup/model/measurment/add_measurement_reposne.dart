import 'dart:convert';

class QuickOrderSetupAddMeasurementResponse {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupAddMeasurementResponse({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupAddMeasurementResponse.fromRawJson(String str) =>
      QuickOrderSetupAddMeasurementResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddMeasurementResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddMeasurementResponse(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? storeId;
  bool? ownFlag;
  String? name;
  String? gender;
  String? categoriename;
  List<Measurement>? measurements;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.storeId,
    this.ownFlag,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        storeId: json["storeId"],
        ownFlag: json["ownFlag"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null
            ? []
            : List<Measurement>.from(
                json["measurements"]!.map((x) => Measurement.fromJson(x))),
        id: json["_id"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "ownFlag": ownFlag,
        "name": name,
        "gender": gender,
        "categoriename": categoriename,
        "measurements": measurements == null
            ? []
            : List<dynamic>.from(measurements!.map((x) => x.toJson())),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Measurement {
  String? name;
  String? mesurmentImage;
  String? id;

  Measurement({
    this.name,
    this.mesurmentImage,
    this.id,
  });

  factory Measurement.fromRawJson(String str) =>
      Measurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Measurement.fromJson(Map<String, dynamic> json) => Measurement(
        name: json["name"],
        mesurmentImage: json["mesurmentImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurmentImage": mesurmentImage,
        "_id": id,
      };
}
