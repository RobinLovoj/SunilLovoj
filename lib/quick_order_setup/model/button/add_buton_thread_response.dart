import 'dart:convert';

class QuickOrderSetupAddButtonThreadResponse {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupAddButtonThreadResponse({
    this.success,
    this.message,
    this.data,
  });

  QuickOrderSetupAddButtonThreadResponse copyWith({
    bool? success,
    String? message,
    Data? data,
  }) =>
      QuickOrderSetupAddButtonThreadResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory QuickOrderSetupAddButtonThreadResponse.fromRawJson(String str) =>
      QuickOrderSetupAddButtonThreadResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonThreadResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonThreadResponse(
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
  List<ButtonThread>? buttonThreads;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.storeId,
    this.name,
    this.buttonThreads,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Data copyWith({
    String? storeId,
    String? name,
    List<ButtonThread>? buttonThreads,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Data(
        storeId: storeId ?? this.storeId,
        name: name ?? this.name,
        buttonThreads: buttonThreads ?? this.buttonThreads,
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
        buttonThreads: json["ButtonThreads"] == null
            ? []
            : List<ButtonThread>.from(
                json["ButtonThreads"]!.map((x) => ButtonThread.fromJson(x))),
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
        "ButtonThreads": buttonThreads == null
            ? []
            : List<dynamic>.from(buttonThreads!.map((x) => x.toJson())),
        "_id": id,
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

  ButtonThread copyWith({
    String? name,
    String? buttonThreadcode,
    String? id,
  }) =>
      ButtonThread(
        name: name ?? this.name,
        buttonThreadcode: buttonThreadcode ?? this.buttonThreadcode,
        id: id ?? this.id,
      );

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
