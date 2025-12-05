import 'dart:convert';

class TaxRequestModel {
  List<String>? taxName;
  List<String>? taxRate;
  List<String>? taxType;
  String? gst;
  String? vat;

  TaxRequestModel({
    this.taxName,
    this.taxRate,
    this.taxType,
    this.gst,
    this.vat,
  });

  factory TaxRequestModel.fromRawJson(String str) =>
      TaxRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaxRequestModel.fromJson(Map<String, dynamic> json) =>
      TaxRequestModel(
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
      );

  Map<String, dynamic> toJson() => {
        "taxName":
            taxName == null ? [] : List<dynamic>.from(taxName!.map((x) => x)),
        "taxRate":
            taxRate == null ? [] : List<dynamic>.from(taxRate!.map((x) => x)),
        "taxType":
            taxType == null ? [] : List<dynamic>.from(taxType!.map((x) => x)),
        "Gst": gst,
        "Vat": vat,
      };
}
