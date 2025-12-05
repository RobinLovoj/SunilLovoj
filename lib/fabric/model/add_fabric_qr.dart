import 'dart:convert';

class AddFabricQr {
  String? message;
  bool? success;
  Fabric? fabric;

  AddFabricQr({
    this.message,
    this.success,
    this.fabric,
  });

  factory AddFabricQr.fromRawJson(String str) =>
      AddFabricQr.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddFabricQr.fromJson(Map<String, dynamic> json) => AddFabricQr(
        message: json["message"],
        success: json["success"],
        fabric: json["fabric"] == null ? null : Fabric.fromJson(json["fabric"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "success": success,
        "fabric": fabric?.toJson(),
      };
}

class Fabric {
  String? id;
  String? qrCodeUrl;

  Fabric({
    this.id,
    this.qrCodeUrl,
  });

  factory Fabric.fromRawJson(String str) => Fabric.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Fabric.fromJson(Map<String, dynamic> json) => Fabric(
        id: json["id"],
        qrCodeUrl: json["qrCodeURL"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "qrCodeURL": qrCodeUrl,
      };
}
