import 'dart:convert';

class QuickOrderSetupOwnButtons {
  bool? success;
  String? message;
  Data? data;

  QuickOrderSetupOwnButtons({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupOwnButtons.fromRawJson(String str) =>
      QuickOrderSetupOwnButtons.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupOwnButtons.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupOwnButtons(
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
  List<Button>? buttons;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.id,
    this.storeId,
    this.name,
    this.buttons,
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
        buttons: json["Buttons"] == null
            ? []
            : List<Button>.from(
                json["Buttons"]!.map((x) => Button.fromJson(x))),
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
        "Buttons": buttons == null
            ? []
            : List<dynamic>.from(buttons!.map((x) => x.toJson())),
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
