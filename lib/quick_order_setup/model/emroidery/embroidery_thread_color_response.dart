import 'dart:convert';

class EmbroideryThreadColorResponse {
  bool? success;
  String? message;
  Data? data;

  EmbroideryThreadColorResponse({
    this.success,
    this.message,
    this.data,
  });

  EmbroideryThreadColorResponse copyWith({
    bool? success,
    String? message,
    Data? data,
  }) =>
      EmbroideryThreadColorResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory EmbroideryThreadColorResponse.fromRawJson(String str) =>
      EmbroideryThreadColorResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmbroideryThreadColorResponse.fromJson(Map<String, dynamic> json) =>
      EmbroideryThreadColorResponse(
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
  List<Color>? colors;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.colors,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Data copyWith({
    String? id,
    String? storeId,
    String? name,
    List<Color>? colors,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Data(
        id: id ?? this.id,
        storeId: storeId ?? this.storeId,
        name: name ?? this.name,
        colors: colors ?? this.colors,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        storeId: json["storeId"],
        name: json["name"],
        colors: json["Colors"] == null
            ? []
            : List<Color>.from(json["Colors"]!.map((x) => Color.fromJson(x))),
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
        "Colors": colors == null
            ? []
            : List<dynamic>.from(colors!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Color {
  String? name;
  String? colorCode;
  String? id;

  Color({
    this.name,
    this.colorCode,
    this.id,
  });

  Color copyWith({
    String? name,
    String? colorCode,
    String? id,
  }) =>
      Color(
        name: name ?? this.name,
        colorCode: colorCode ?? this.colorCode,
        id: id ?? this.id,
      );

  factory Color.fromRawJson(String str) => Color.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Color.fromJson(Map<String, dynamic> json) => Color(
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
