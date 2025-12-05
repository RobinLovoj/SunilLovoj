import 'dart:convert';

class TaxResponseModel {
  bool? success;
  String? message;
  TaxData? taxData;

  TaxResponseModel({
    this.success,
    this.message,
    this.taxData,
  });

  factory TaxResponseModel.fromRawJson(String str) =>
      TaxResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaxResponseModel.fromJson(Map<String, dynamic> json) =>
      TaxResponseModel(
        success: json["success"],
        message: json["message"],
        taxData:
            json["taxData"] == null ? null : TaxData.fromJson(json["taxData"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "taxData": taxData?.toJson(),
      };
}

class TaxData {
  String? id;
  String? storeId;
  List<String>? taxName;
  List<String>? taxRate;
  List<String>? taxType;
  String? gst;
  String? vat;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  TaxData({
    this.id,
    this.storeId,
    this.taxName,
    this.taxRate,
    this.taxType,
    this.gst,
    this.vat,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory TaxData.fromRawJson(String str) => TaxData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaxData.fromJson(Map<String, dynamic> json) => TaxData(
        id: json["_id"],
        storeId: json["storeId"],
        taxName: json["taxName"] == null
            ? []
            : List<String>.from(json["taxName"]!.map((x) => x)),
        taxRate: json["taxRate"] == null
            ? []
            : List<String>.from(json["taxRate"]!.map((x) => x)),
        taxType: json["taxType"] == null
            ? []
            : List<String>.from(json["taxType"]!.map((x) => x)),
        gst: json["Gst"],
        vat: json["Vat"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "taxName":
            taxName == null ? [] : List<dynamic>.from(taxName!.map((x) => x)),
        "taxRate":
            taxRate == null ? [] : List<dynamic>.from(taxRate!.map((x) => x)),
        "taxType":
            taxType == null ? [] : List<dynamic>.from(taxType!.map((x) => x)),
        "Gst": gst,
        "Vat": vat,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
