import 'dart:convert';

import 'package:lovoj/master_tailor/model/master_tailor_qr_response_model.dart';

// 👆 update this import path as per your project structure

class MtPidSearchResponseModel {
  final bool? success;
  final String? message;
  final Productqr? productqr; // 👈 Reused from master_tailor_qr_response_model.dart

  MtPidSearchResponseModel({
    this.success,
    this.message,
    this.productqr,
  });

  factory MtPidSearchResponseModel.fromRawJson(String str) => MtPidSearchResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MtPidSearchResponseModel.fromJson(Map<String, dynamic> json) => MtPidSearchResponseModel(
        success: json["success"],
        message: json["message"],
        productqr:
            json["productqr"] == null ? null : Productqr.fromJson(json["productqr"]), // 👈 Using shared Productqr
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "productqr": productqr?.toJson(),
      };
}
