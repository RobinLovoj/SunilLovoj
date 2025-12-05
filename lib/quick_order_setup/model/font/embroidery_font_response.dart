import 'dart:convert';

class EmbroideryFontResponse {
  bool? success;
  String? message;
  Data? data;

  EmbroideryFontResponse({
    this.success,
    this.message,
    this.data,
  });

  factory EmbroideryFontResponse.fromRawJson(String str) =>
      EmbroideryFontResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmbroideryFontResponse.fromJson(Map<String, dynamic> json) =>
      EmbroideryFontResponse(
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
  List<Font>? fonts;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.fonts,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        storeId: json["storeId"],
        name: json["name"],
        fonts: json["Fonts"] == null
            ? []
            : List<Font>.from(json["Fonts"]!.map((x) => Font.fromJson(x))),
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
        "storeId": storeId,
        "name": name,
        "Fonts": fonts == null
            ? []
            : List<dynamic>.from(fonts!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Font {
  String? name;
  String? fontCode;
  String? id;

  Font({
    this.name,
    this.fontCode,
    this.id,
  });

  factory Font.fromRawJson(String str) => Font.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Font.fromJson(Map<String, dynamic> json) => Font(
        name: json["name"],
        fontCode: json["fontCode"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "fontCode": fontCode,
        "_id": id,
      };
}
