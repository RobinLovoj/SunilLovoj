import 'dart:convert';

class QuickOrderSetupAddButtonThreadRequest {
  String? name;
  List<ButtonThreadRequest>? buttonThreads;

  QuickOrderSetupAddButtonThreadRequest({
    this.name,
    this.buttonThreads,
  });

  QuickOrderSetupAddButtonThreadRequest copyWith({
    String? name,
    List<ButtonThreadRequest>? buttonThreads,
  }) =>
      QuickOrderSetupAddButtonThreadRequest(
        name: name ?? this.name,
        buttonThreads: buttonThreads ?? this.buttonThreads,
      );

  factory QuickOrderSetupAddButtonThreadRequest.fromRawJson(String str) =>
      QuickOrderSetupAddButtonThreadRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupAddButtonThreadRequest.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupAddButtonThreadRequest(
        name: json["name"],
        buttonThreads: json["ButtonThreads"] == null
            ? []
            : List<ButtonThreadRequest>.from(json["ButtonThreads"]!
                .map((x) => ButtonThreadRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "ButtonThreads": buttonThreads == null
            ? []
            : List<dynamic>.from(buttonThreads!.map((x) => x.toJson())),
      };
}

class ButtonThreadRequest {
  String? name;
  String? buttonThreadcode;

  ButtonThreadRequest({
    this.name,
    this.buttonThreadcode,
  });

  ButtonThreadRequest copyWith({
    String? name,
    String? buttonThreadcode,
  }) =>
      ButtonThreadRequest(
        name: name ?? this.name,
        buttonThreadcode: buttonThreadcode ?? this.buttonThreadcode,
      );

  factory ButtonThreadRequest.fromRawJson(String str) =>
      ButtonThreadRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ButtonThreadRequest.fromJson(Map<String, dynamic> json) =>
      ButtonThreadRequest(
        name: json["name"],
        buttonThreadcode: json["buttonThreadcode"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "buttonThreadcode": buttonThreadcode,
      };
}
