import 'dart:convert';

class QuickOrderSetupAddButtonHoleRequest {
  String? name;
  List<ButtonHoleRequest>? buttonHoles;

  QuickOrderSetupAddButtonHoleRequest({
    this.name,
    this.buttonHoles,
  });

  QuickOrderSetupAddButtonHoleRequest copyWith({
    String? name,
    List<ButtonHoleRequest>? buttonHoles,
  }) =>
      QuickOrderSetupAddButtonHoleRequest(
        name: name ?? this.name,
        buttonHoles: buttonHoles ?? this.buttonHoles,
      );

  factory QuickOrderSetupAddButtonHoleRequest.fromRawJson(String str) =>
      QuickOrderSetupAddButtonHoleRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonHoleRequest.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonHoleRequest(
        name: json["name"],
        buttonHoles: json["ButtonHoles"] == null
            ? []
            : List<ButtonHoleRequest>.from(
                json["ButtonHoles"]!.map((x) => ButtonHoleRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "ButtonHoles": buttonHoles == null
            ? []
            : List<dynamic>.from(buttonHoles!.map((x) => x.toJson())),
      };
}

class ButtonHoleRequest {
  String? name;
  String? buttonHolecode;

  ButtonHoleRequest({
    this.name,
    this.buttonHolecode,
  });

  ButtonHoleRequest copyWith({
    String? name,
    String? buttonHolecode,
  }) =>
      ButtonHoleRequest(
        name: name ?? this.name,
        buttonHolecode: buttonHolecode ?? this.buttonHolecode,
      );

  factory ButtonHoleRequest.fromRawJson(String str) =>
      ButtonHoleRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonHoleRequest.fromJson(Map<String, dynamic> json) =>
      ButtonHoleRequest(
        name: json["name"],
        buttonHolecode: json["buttonHolecode"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonHolecode": buttonHolecode,
      };
}
