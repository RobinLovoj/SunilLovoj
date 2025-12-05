import 'dart:convert';

class QuickOrderSetupAddButtonHoleResponse {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupAddButtonHoleResponse({
    this.success,
    this.message,
    this.data,
  });

  QuickOrderSetupAddButtonHoleResponse copyWith({
    bool? success,
    String? message,
    Data? data,
  }) =>
      QuickOrderSetupAddButtonHoleResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory QuickOrderSetupAddButtonHoleResponse.fromRawJson(String str) =>
      QuickOrderSetupAddButtonHoleResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonHoleResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonHoleResponse(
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
  String? name;
  List<ButtonHole>? buttonHoles;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.storeId,
    this.name,
    this.buttonHoles,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Data copyWith({
    String? storeId,
    String? name,
    List<ButtonHole>? buttonHoles,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Data(
        storeId: storeId ?? this.storeId,
        name: name ?? this.name,
        buttonHoles: buttonHoles ?? this.buttonHoles,
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        storeId: json["storeId"],
        name: json["name"],
        buttonHoles: json["ButtonHoles"] == null
            ? []
            : List<ButtonHole>.from(
                json["ButtonHoles"]!.map((x) => ButtonHole.fromJson(x))),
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
        "name": name,
        "ButtonHoles": buttonHoles == null
            ? []
            : List<dynamic>.from(buttonHoles!.map((x) => x.toJson())),
        "_id": id,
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

  ButtonHole copyWith({
    String? name,
    String? buttonHolecode,
    String? id,
  }) =>
      ButtonHole(
        name: name ?? this.name,
        buttonHolecode: buttonHolecode ?? this.buttonHolecode,
        id: id ?? this.id,
      );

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
