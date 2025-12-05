import 'dart:convert';

class UserMeasurementAddRequest {
  String? name;
  String? categoriename;
  String? gender;
  List<Measurement>? measurements;
  List<String>? catMeasurmentNameArraytoDelete;

  UserMeasurementAddRequest({
    this.name,
    this.categoriename,
    this.gender,
    this.measurements,
    this.catMeasurmentNameArraytoDelete,
  });

  factory UserMeasurementAddRequest.fromRawJson(String str) => UserMeasurementAddRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserMeasurementAddRequest.fromJson(Map<String, dynamic> json) => UserMeasurementAddRequest(
        name: json["name"],
        categoriename: json["categoriename"],
        gender: json["gender"],
        measurements: json["measurements"] == null ? [] : List<Measurement>.from(json["measurements"]!.map((x) => Measurement.fromJson(x))),
        catMeasurmentNameArraytoDelete: json["catMeasurmentNameArraytoDelete"] == null ? [] : List<String>.from(json["catMeasurmentNameArraytoDelete"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categoriename": categoriename,
        "gender": gender,
        "measurements": measurements == null ? [] : List<dynamic>.from(measurements!.map((x) => x.toJson())),
        "catMeasurmentNameArraytoDelete": catMeasurmentNameArraytoDelete == null ? [] : List<dynamic>.from(catMeasurmentNameArraytoDelete!.map((x) => x)),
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
