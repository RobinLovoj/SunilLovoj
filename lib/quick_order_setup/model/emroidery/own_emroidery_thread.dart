import 'dart:convert';

class EmbroideryThreadOwn {
  bool? success;
  String? message;
  Data? data;

  EmbroideryThreadOwn({
    this.success,
    this.message,
    this.data,
  });

  factory EmbroideryThreadOwn.fromRawJson(String str) =>
      EmbroideryThreadOwn.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmbroideryThreadOwn.fromJson(Map<String, dynamic> json) =>
      EmbroideryThreadOwn(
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
  List<ThreadColor>? colors;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.colors,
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
        colors: json["Colors"] == null
            ? []
            : List<ThreadColor>.from(
                json["Colors"]!.map((x) => ThreadColor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "name": name,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "Colors": colors == null
            ? []
            : List<dynamic>.from(colors!.map((x) => x.toJson())),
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
