import 'dart:convert';

class QuickOrderSetupButtonThreads {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupButtonThreads({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupButtonThreads.fromRawJson(String str) =>
      QuickOrderSetupButtonThreads.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupButtonThreads.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupButtonThreads(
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
  List<ButtonThread>? buttonThreads;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.name,
    this.buttonThreads,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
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
