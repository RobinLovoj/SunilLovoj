import 'dart:convert';

class StylistMeasurementList {
  bool? success;
  String? message;
  Data? data;

  StylistMeasurementList({
    this.success,
    this.message,
    this.data,
  });

  factory StylistMeasurementList.fromRawJson(String str) => StylistMeasurementList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistMeasurementList.fromJson(Map<String, dynamic> json) => StylistMeasurementList(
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
  bool? ownFlag;
  String? id;
  String? storeId;
  String? name;
  String? gender;
  String? categoriename;
  List<Measurement>? measurements;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.ownFlag,
    this.id,
    this.storeId,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        ownFlag: json["ownFlag"],
        id: json["_id"],
        storeId: json["storeId"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null ? [] : List<Measurement>.from(json["measurements"]!.map((x) => Measurement.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "ownFlag": ownFlag,
        "_id": id,
        "storeId": storeId,
        "name": name,
        "gender": gender,
        "categoriename": categoriename,
        "measurements": measurements == null ? [] : List<dynamic>.from(measurements!.map((x) => x.toJson())),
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

  factory Measurement.fromRawJson(String str) => Measurement.fromJson(json.decode(str));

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
