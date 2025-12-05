import 'dart:convert';

class FindFabricFabrics {
  String? id;
  String? storeId;
  String? fabDashNumber;
  String? fabImage;
  String? storeNumber;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  String? shopType;
  List<String>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricType;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<dynamic>? fabricGsm;
  int? perMeterPrice;
  int? fabricDiscount;
  DateTime? createdAt;
  String? fabName;

  FindFabricFabrics({
    this.id,
    this.storeId,
    this.fabDashNumber,
    this.fabImage,
    this.storeNumber,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.shopType,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricGsm,
    this.perMeterPrice,
    this.fabricDiscount,
    this.createdAt,
    this.fabName,
  });

  FindFabricFabrics copyWith({
    String? id,
    String? storeId,
    String? fabDashNumber,
    String? fabImage,
    String? storeNumber,
    List<String>? fabricCategory,
    List<String>? fabricBrand,
    List<String>? fabricColor,
    String? shopType,
    List<String>? fabricSubCategory,
    List<String>? fabricMaterial,
    List<String>? fabricPattern,
    List<String>? fabricType,
    List<String>? fabricCharacteristics,
    List<String>? fabricSeason,
    List<dynamic>? fabricGsm,
    int? perMeterPrice,
    int? fabricDiscount,
    DateTime? createdAt,
    String? fabName,
  }) =>
      FindFabricFabrics(
        id: id ?? this.id,
        storeId: storeId ?? this.storeId,
        fabDashNumber: fabDashNumber ?? this.fabDashNumber,
        fabImage: fabImage ?? this.fabImage,
        storeNumber: storeNumber ?? this.storeNumber,
        fabricCategory: fabricCategory ?? this.fabricCategory,
        fabricBrand: fabricBrand ?? this.fabricBrand,
        fabricColor: fabricColor ?? this.fabricColor,
        shopType: shopType ?? this.shopType,
        fabricSubCategory: fabricSubCategory ?? this.fabricSubCategory,
        fabricMaterial: fabricMaterial ?? this.fabricMaterial,
        fabricPattern: fabricPattern ?? this.fabricPattern,
        fabricType: fabricType ?? this.fabricType,
        fabricCharacteristics:
            fabricCharacteristics ?? this.fabricCharacteristics,
        fabricSeason: fabricSeason ?? this.fabricSeason,
        fabricGsm: fabricGsm ?? this.fabricGsm,
        perMeterPrice: perMeterPrice ?? this.perMeterPrice,
        fabricDiscount: fabricDiscount ?? this.fabricDiscount,
        createdAt: createdAt ?? this.createdAt,
        fabName: fabName ?? this.fabName,
      );

  factory FindFabricFabrics.fromRawJson(String str) =>
      FindFabricFabrics.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FindFabricFabrics.fromJson(Map<String, dynamic> json) =>
      FindFabricFabrics(
        id: json["_id"],
        storeId: json["storeId"],
        fabDashNumber: json["fabDashNumber"],
        fabImage: json["fabImage"],
        storeNumber: json["storeNumber"],
        fabricCategory: json["fabricCategory"] == null
            ? []
            : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null
            ? []
            : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null
            ? []
            : List<String>.from(json["fabricColor"]!.map((x) => x)),
        shopType: json["shopType"],
        fabricSubCategory: json["fabricSubCategory"] == null
            ? []
            : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null
            ? []
            : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null
            ? []
            : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        fabricType: json["fabricType"] == null
            ? []
            : List<String>.from(json["fabricType"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null
            ? []
            : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null
            ? []
            : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        fabricGsm: json["fabricGsm"] == null
            ? []
            : List<dynamic>.from(json["fabricGsm"]!.map((x) => x)),
        perMeterPrice: json["perMeterPrice"],
        fabricDiscount: json["fabricDiscount"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        fabName: json["fabName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "fabDashNumber": fabDashNumber,
        "fabImage": fabImage,
        "storeNumber": storeNumber,
        "fabricCategory": fabricCategory == null
            ? []
            : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null
            ? []
            : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null
            ? []
            : List<dynamic>.from(fabricColor!.map((x) => x)),
        "shopType": shopType,
        "fabricSubCategory": fabricSubCategory == null
            ? []
            : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null
            ? []
            : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricPattern": fabricPattern == null
            ? []
            : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabricType": fabricType == null
            ? []
            : List<dynamic>.from(fabricType!.map((x) => x)),
        "fabricCharacteristics": fabricCharacteristics == null
            ? []
            : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null
            ? []
            : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricGsm": fabricGsm == null
            ? []
            : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "perMeterPrice": perMeterPrice,
        "fabricDiscount": fabricDiscount,
        "createdAt": createdAt?.toIso8601String(),
        "fabName": fabName,
      };
}
