import 'dart:convert';

class EmbroideryThreadColorRequest {
  String? name;
  List<ColorRequest>? colors;

  EmbroideryThreadColorRequest({
    this.name,
    this.colors,
  });

  EmbroideryThreadColorRequest copyWith({
    String? name,
    List<ColorRequest>? colors,
  }) =>
      EmbroideryThreadColorRequest(
        name: name ?? this.name,
        colors: colors ?? this.colors,
      );

  factory EmbroideryThreadColorRequest.fromRawJson(String str) =>
      EmbroideryThreadColorRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmbroideryThreadColorRequest.fromJson(Map<String, dynamic> json) =>
      EmbroideryThreadColorRequest(
        name: json["name"],
        colors: json["Colors"] == null
            ? []
            : List<ColorRequest>.from(
                json["Colors"]!.map((x) => ColorRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "Colors": colors == null
            ? []
            : List<dynamic>.from(colors!.map((x) => x.toJson())),
      };
}

class ColorRequest {
  String? name;
  String? colorCode;

  ColorRequest({
    this.name,
    this.colorCode,
  });

  ColorRequest copyWith({
    String? name,
    String? colorCode,
  }) =>
      ColorRequest(
        name: name ?? this.name,
        colorCode: colorCode ?? this.colorCode,
      );

  factory ColorRequest.fromRawJson(String str) =>
      ColorRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ColorRequest.fromJson(Map<String, dynamic> json) => ColorRequest(
        name: json["name"],
        colorCode: json["colorCode"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "colorCode": colorCode,
      };
}
