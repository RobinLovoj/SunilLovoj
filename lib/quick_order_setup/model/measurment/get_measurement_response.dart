import 'dart:convert';

class QuickOrderSetupGetMeasurement {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupGetMeasurement({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupGetMeasurement.fromRawJson(String str) => QuickOrderSetupGetMeasurement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupGetMeasurement.fromJson(Map<String, dynamic> json) => QuickOrderSetupGetMeasurement(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  String? id;
  String? storeId;
  bool? ownFlag;
  String? name;
  String? gender;
  String? categoriename;
  List<Measurement>? measurements;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.storeId,
    this.ownFlag,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        storeId: json["storeId"],
        ownFlag: json["ownFlag"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null ? [] : List<Measurement>.from(json["measurements"]!.map((x) => Measurement.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "ownFlag": ownFlag,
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
        mesurmentImage: json["mesurmentImage"] != null
            ? json["mesurmentImage"]
            : json['customerOwnMeasurmentImage'] != null
                ? json['customerOwnMeasurmentImage']
                : null,
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "mesurmentImage": mesurmentImage,
        "_id": id,
      };
}
