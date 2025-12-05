import 'dart:convert';

class QuickOrderSetupOwnButtonThread {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupOwnButtonThread({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupOwnButtonThread.fromRawJson(String str) =>
      QuickOrderSetupOwnButtonThread.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupOwnButtonThread.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupOwnButtonThread(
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
  List<ButtonThread>? buttonThreads;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.buttonThreads,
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
        buttonThreads: json["ButtonThreads"] == null
            ? []
            : List<ButtonThread>.from(
                json["ButtonThreads"]!.map((x) => ButtonThread.fromJson(x))),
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
        "ButtonThreads": buttonThreads == null
            ? []
            : List<dynamic>.from(buttonThreads!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class ButtonThread {
  String? name;
  String? buttonThreadcode;
  String? id;

  ButtonThread({
    this.name,
    this.buttonThreadcode,
    this.id,
  });

  factory ButtonThread.fromRawJson(String str) =>
      ButtonThread.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonThread.fromJson(Map<String, dynamic> json) => ButtonThread(
        name: json["name"],
        buttonThreadcode: json["buttonThreadcode"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonThreadcode": buttonThreadcode,
        "_id": id,
      };
}
