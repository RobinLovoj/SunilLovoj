import 'dart:convert';

class QuickOrderSetupAddButtonRequest {
  String? name;
  List<ButtonRequest>? buttons;

  QuickOrderSetupAddButtonRequest({
    this.name,
    this.buttons,
  });

  QuickOrderSetupAddButtonRequest copyWith({
    String? name,
    List<ButtonRequest>? buttons,
  }) =>
      QuickOrderSetupAddButtonRequest(
        name: name ?? this.name,
        buttons: buttons ?? this.buttons,
      );

  factory QuickOrderSetupAddButtonRequest.fromRawJson(String str) =>
      QuickOrderSetupAddButtonRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonRequest.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonRequest(
        name: json["name"],
        buttons: json["Buttons"] == null
            ? []
            : List<ButtonRequest>.from(
                json["Buttons"]!.map((x) => ButtonRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "Buttons": buttons == null
            ? []
            : List<dynamic>.from(buttons!.map((x) => x.toJson())),
      };
}

class ButtonRequest {
  String? name;
  String? buttonImage;

  ButtonRequest({
    this.name,
    this.buttonImage,
  });

  ButtonRequest copyWith({
    String? name,
    String? buttonImage,
  }) =>
      ButtonRequest(
        name: name ?? this.name,
        buttonImage: buttonImage ?? this.buttonImage,
      );

  factory ButtonRequest.fromRawJson(String str) =>
      ButtonRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonRequest.fromJson(Map<String, dynamic> json) => ButtonRequest(
        name: json["name"],
        buttonImage: json["buttonImage"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonImage": buttonImage,
      };
}
