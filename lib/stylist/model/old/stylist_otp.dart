import 'dart:convert';

class StylistOtpModel {
    bool? success;
    String? message;

    StylistOtpModel({
        this.success,
        this.message,
    });

    factory StylistOtpModel.fromRawJson(String str) => StylistOtpModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory StylistOtpModel.fromJson(Map<String, dynamic> json) => StylistOtpModel(
        success: json["success"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
    };
}
