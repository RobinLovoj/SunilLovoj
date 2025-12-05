import 'dart:convert';

class ButtonList {
  String? name;
  String? buttonImage;
  String? id;

  ButtonList({
    this.name,
    this.buttonImage,
    this.id,
  });

  factory ButtonList.fromRawJson(String str) =>
      ButtonList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonList.fromJson(Map<String, dynamic> json) => ButtonList(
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
