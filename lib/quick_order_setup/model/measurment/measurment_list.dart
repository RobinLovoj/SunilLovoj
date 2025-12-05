import 'dart:convert';

class QuickOrderSetupMeasurmentList {
  bool? success;
  String? message;
  List<MeasurementData>? data;

  QuickOrderSetupMeasurmentList({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupMeasurmentList.fromRawJson(String str) =>
      QuickOrderSetupMeasurmentList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupMeasurmentList.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupMeasurmentList(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<MeasurementData>.from(
                json["data"]!.map((x) => MeasurementData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class MeasurementData {
  String? id;
  String? name;
  String? gender;
  String? categoriename;
  List<MeasurementList>? measurements;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  MeasurementData({
    this.id,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory MeasurementData.fromRawJson(String str) =>
      MeasurementData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementData.fromJson(Map<String, dynamic> json) =>
      MeasurementData(
        id: json["_id"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null
            ? []
            : List<MeasurementList>.from(
                json["measurements"]!.map((x) => MeasurementList.fromJson(x))),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "gender": gender,
        "categoriename": categoriename,
        "measurements": measurements == null
            ? []
            : List<dynamic>.from(measurements!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class MeasurementList {
  String? name;
  String? mesurmentImage;
  String? id;

  MeasurementList({
    this.name,
    this.mesurmentImage,
    this.id,
  });

  factory MeasurementList.fromRawJson(String str) =>
      MeasurementList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeasurementList.fromJson(Map<String, dynamic> json) =>
      MeasurementList(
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
