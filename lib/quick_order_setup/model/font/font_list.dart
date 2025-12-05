import 'dart:convert';

class QuickOrderSetupFonts {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupFonts({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupFonts.fromRawJson(String str) =>
      QuickOrderSetupFonts.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupFonts.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupFonts(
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
  List<Font>? fonts;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.name,
    this.fonts,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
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
