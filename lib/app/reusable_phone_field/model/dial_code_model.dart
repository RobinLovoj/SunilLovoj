import 'dart:convert';

class DialCodeModel {
    String? name;
    String? code;
    String? emoji;
    String? unicode;
    String? image;
    String? dialCode;

    DialCodeModel({
        this.name,
        this.code,
        this.emoji,
        this.unicode,
        this.image,
        this.dialCode,
    });

    factory DialCodeModel.fromRawJson(String str) => DialCodeModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DialCodeModel.fromJson(Map<String, dynamic> json) => DialCodeModel(
        name: json["name"],
        code: json["code"],
        emoji: json["emoji"],
        unicode: json["unicode"],
        image: json["image"],
        dialCode: json["dial_code"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "code": code,
        "emoji": emoji,
        "unicode": unicode,
        "image": image,
        "dial_code": dialCode,
    };
}
