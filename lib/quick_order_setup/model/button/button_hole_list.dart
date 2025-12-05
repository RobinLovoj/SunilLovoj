import 'dart:convert';

class QuickOrderSetupButtonHoleList {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupButtonHoleList({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupButtonHoleList.fromRawJson(String str) =>
      QuickOrderSetupButtonHoleList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupButtonHoleList.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupButtonHoleList(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  String? id;
  String? name;
  List<ButtonHole>? buttonHoles;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.name,
    this.buttonHoles,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"],
        buttonHoles: json["ButtonHoles"] == null
            ? []
            : List<ButtonHole>.from(
                json["ButtonHoles"]!.map((x) => ButtonHole.fromJson(x))),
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
        "ButtonHoles": buttonHoles == null
            ? []
            : List<dynamic>.from(buttonHoles!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ButtonHole {
  String? name;
  String? buttonHolecode;
  String? id;

  ButtonHole({
    this.name,
    this.buttonHolecode,
    this.id,
  });

  factory ButtonHole.fromRawJson(String str) =>
      ButtonHole.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonHole.fromJson(Map<String, dynamic> json) => ButtonHole(
        name: json["name"],
        buttonHolecode: json["buttonHolecode"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonHolecode": buttonHolecode,
        "_id": id,
      };
}
