import 'dart:convert';

class EmbroideryFontRequest {
  String? name;
  List<FontRequest>? fonts;

  EmbroideryFontRequest({
    this.name,
    this.fonts,
  });

  factory EmbroideryFontRequest.fromRawJson(String str) =>
      EmbroideryFontRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmbroideryFontRequest.fromJson(Map<String, dynamic> json) =>
      EmbroideryFontRequest(
        name: json["name"],
        fonts: json["Fonts"] == null
            ? []
            : List<FontRequest>.from(
                json["Fonts"]!.map((x) => FontRequest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "Fonts": fonts == null
            ? []
            : List<dynamic>.from(fonts!.map((x) => x.toJson())),
      };
}

class FontRequest {
  String? name;
  String? fontCode;

  FontRequest({
    this.name,
    this.fontCode,
  });

  factory FontRequest.fromRawJson(String str) =>
      FontRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FontRequest.fromJson(Map<String, dynamic> json) => FontRequest(
        name: json["name"],
        fontCode: json["fontCode"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "fontCode": fontCode,
      };
}
