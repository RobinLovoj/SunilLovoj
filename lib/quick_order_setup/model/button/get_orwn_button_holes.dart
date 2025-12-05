import 'dart:convert';

class QuickOrderSetupOwnButtonHoles {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupOwnButtonHoles({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupOwnButtonHoles.fromRawJson(String str) =>
      QuickOrderSetupOwnButtonHoles.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupOwnButtonHoles.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupOwnButtonHoles(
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
  String? id;
  String? storeId;
  String? name;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  List<ButtonHole>? buttonHoles;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.buttonHoles,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        storeId: json["storeId"],
        name: json["name"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        buttonHoles: json["ButtonHoles"] == null
            ? []
            : List<ButtonHole>.from(
                json["ButtonHoles"]!.map((x) => ButtonHole.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "name": name,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "ButtonHoles": buttonHoles == null
            ? []
            : List<dynamic>.from(buttonHoles!.map((x) => x.toJson())),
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
