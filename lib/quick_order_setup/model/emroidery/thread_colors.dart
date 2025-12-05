import 'dart:convert';

class QuickOrderSetupColors {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupColors({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupColors.fromRawJson(String str) =>
      QuickOrderSetupColors.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupColors.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupColors(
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
  List<ThreadColor>? colors;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.name,
    this.colors,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"],
        colors: json["Colors"] == null
            ? []
            : List<ThreadColor>.from(
                json["Colors"]!.map((x) => ThreadColor.fromJson(x))),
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
        "Colors": colors == null
            ? []
            : List<dynamic>.from(colors!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ThreadColor {
  String? name;
  String? colorCode;
  String? id;

  ThreadColor({
    this.name,
    this.colorCode,
    this.id,
  });

  factory ThreadColor.fromRawJson(String str) =>
      ThreadColor.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ThreadColor.fromJson(Map<String, dynamic> json) => ThreadColor(
        name: json["name"],
        colorCode: json["colorCode"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "colorCode": colorCode,
        "_id": id,
      };
}
