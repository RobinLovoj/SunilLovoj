import 'dart:convert';

class QuickOrderSetupButtonList {
  bool? success;
  String? message;
  List<Datum>? data;

  QuickOrderSetupButtonList({
    this.success,
    this.message,
    this.data,
  });

  factory QuickOrderSetupButtonList.fromRawJson(String str) =>
      QuickOrderSetupButtonList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupButtonList.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupButtonList(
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
  List<Button>? buttons;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.name,
    this.buttons,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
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
