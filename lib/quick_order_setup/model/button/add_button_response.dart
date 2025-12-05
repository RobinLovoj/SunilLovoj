import 'dart:convert';

class QuickOrderSetupAddButtonResponse {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupAddButtonResponse({
    this.success,
    this.message,
    this.data,
  });

  QuickOrderSetupAddButtonResponse copyWith({
    bool? success,
    String? message,
    Data? data,
  }) =>
      QuickOrderSetupAddButtonResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory QuickOrderSetupAddButtonResponse.fromRawJson(String str) =>
      QuickOrderSetupAddButtonResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonResponse(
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
  List<Button>? buttons;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.storeId,
    this.name,
    this.buttons,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Data copyWith({
    String? storeId,
    String? name,
    List<Button>? buttons,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Data(
        storeId: storeId ?? this.storeId,
        name: name ?? this.name,
        buttons: buttons ?? this.buttons,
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
        buttons: json["Buttons"] == null
            ? []
            : List<Button>.from(
                json["Buttons"]!.map((x) => Button.fromJson(x))),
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
        "Buttons": buttons == null
            ? []
            : List<dynamic>.from(buttons!.map((x) => x.toJson())),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Button {
  String? name;
  String? buttonImage;
  String? id;

  Button({
    this.name,
    this.buttonImage,
    this.id,
  });

  Button copyWith({
    String? name,
    String? buttonImage,
    String? id,
  }) =>
      Button(
        name: name ?? this.name,
        buttonImage: buttonImage ?? this.buttonImage,
        id: id ?? this.id,
      );

  factory Button.fromRawJson(String str) => Button.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Button.fromJson(Map<String, dynamic> json) => Button(
        name: json["name"],
        buttonImage: json["buttonImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonImage": buttonImage,
        "_id": id,
      };
}
