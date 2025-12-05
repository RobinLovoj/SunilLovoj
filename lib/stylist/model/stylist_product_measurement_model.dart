import 'dart:convert';

class StylistProductMeasurementModel {
  bool? success;
  String? message;
  List<StylistAllMesurment>? allMesurments;

  StylistProductMeasurementModel({
    this.success,
    this.message,
    this.allMesurments,
  });

  factory StylistProductMeasurementModel.fromRawJson(String str) =>
      StylistProductMeasurementModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductMeasurementModel.fromJson(Map<String, dynamic> json) => StylistProductMeasurementModel(
        success: json["success"],
        message: json["message"],
        allMesurments: json["allMesurments"] == null
            ? []
            : List<StylistAllMesurment>.from(json["allMesurments"]!.map((x) => StylistAllMesurment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "allMesurments": allMesurments == null ? [] : List<dynamic>.from(allMesurments!.map((x) => x.toJson())),
      };
}

class StylistAllMesurment {
  String? id;
  String? name;
  String? gender;
  String? categoriename;
  List<StylistPMesurment>? measurements;
  String? createdAt;
  String? updatedAt;
  int? v;

  StylistAllMesurment({
    this.id,
    this.name,
    this.gender,
    this.categoriename,
    this.measurements,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory StylistAllMesurment.fromRawJson(String str) => StylistAllMesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistAllMesurment.fromJson(Map<String, dynamic> json) => StylistAllMesurment(
        id: json["_id"],
        name: json["name"],
        gender: json["gender"],
        categoriename: json["categoriename"],
        measurements: json["measurements"] == null
            ? []
            : List<StylistPMesurment>.from(json["measurements"]!.map((x) => StylistPMesurment.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "gender": gender,
        "categoriename": categoriename,
        "measurements": measurements == null ? [] : List<dynamic>.from(measurements!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
      };
}

class StylistPMesurment {
  String? name;
  String? mesurmentImage;
  String? id;

  StylistPMesurment({
    this.name,
    this.mesurmentImage,
    this.id,
  });

  factory StylistPMesurment.fromRawJson(String str) => StylistPMesurment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistPMesurment.fromJson(Map<String, dynamic> json) => StylistPMesurment(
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
