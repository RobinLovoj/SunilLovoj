import 'dart:convert';

class StoreFabImages {
  String? id;
  String? fabImage;
  String? fabName;
  String? fabNumber;
  String? fabDashNumber;
  double? perMeterPrice;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricMaterial;
  List<String>? fabricType;
  List<String>? fabricSubCategory;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<String>? fabricPattern;
  String? fabDescription;
  List<String>? fabricGsm;
  double? fabricQuantity;
  double? fabricDiscount;
  int? tilex;
  int? tiley;
  int? rotation;

  StoreFabImages({
    this.id,
    this.fabImage,
    this.fabName,
    this.fabNumber,
    this.fabDashNumber,
    this.perMeterPrice,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricMaterial,
    this.fabricType,
    this.fabricSubCategory,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricPattern,
    this.fabDescription,
    this.fabricGsm,
    this.fabricQuantity,
    this.tilex,
    this.tiley,
    this.rotation,
    this.fabricDiscount,
  });

  factory StoreFabImages.fromRawJson(String str) => StoreFabImages.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StoreFabImages.fromJson(Map<String, dynamic> json) => StoreFabImages(
      id: json["_id"],
      fabImage: json["fabImage"],
      fabName: json["fabName"],
      fabNumber: json["fabNumber"],
      fabDashNumber: json["fabDashNumber"],
      perMeterPrice: json["perMeterPrice"] == null ? null : double.tryParse(json["perMeterPrice"].toString()),
      fabricCategory: json["fabricCategory"] == null ? [] : List<String>.from(json["fabricCategory"]!.map((x) => x)),
      fabricBrand: json["fabricBrand"] == null ? [] : List<String>.from(json["fabricBrand"]!.map((x) => x)),
      fabricColor: json["fabricColor"] == null ? [] : List<String>.from(json["fabricColor"]!.map((x) => x)),
      fabricMaterial: json["fabricMaterial"] == null ? [] : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
      fabricType: json["fabricType"] == null ? [] : List<String>.from(json["fabricType"]!.map((x) => x)),
      fabricSubCategory:
          json["fabricSubCategory"] == null ? [] : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
      fabricCharacteristics:
          json["fabricCharacteristics"] == null ? [] : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
      fabricSeason: json["fabricSeason"] == null ? [] : List<String>.from(json["fabricSeason"]!.map((x) => x)),
      fabricPattern: json["fabricPattern"] == null ? [] : List<String>.from(json["fabricPattern"]!.map((x) => x)),
      fabDescription: json["fabDescription"],
      fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
      fabricQuantity: (json["fabricQuantity"] == null || json["fabricQuantity"].toString() == "[]")
          ? null
          : double.tryParse(json["fabricQuantity"].toString()),
      tilex: json["tilex"],
      tiley: json["tiley"],
      rotation: json["rotation"],
      fabricDiscount: json['fabricDiscount'] == null ? null : double.tryParse(json['fabricDiscount'].toString()));

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabImage": fabImage,
        "fabName": fabName,
        "fabNumber": fabNumber,
        "fabDashNumber": fabDashNumber,
        "perMeterPrice": perMeterPrice,
        "fabricCategory": fabricCategory == null ? [] : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null ? [] : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null ? [] : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null ? [] : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricType": fabricType == null ? [] : List<dynamic>.from(fabricType!.map((x) => x)),
        "fabricSubCategory": fabricSubCategory == null ? [] : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricCharacteristics":
            fabricCharacteristics == null ? [] : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null ? [] : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricPattern": fabricPattern == null ? [] : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabDescription": fabDescription,
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "fabricQuantity": fabricQuantity,
        "tilex": tilex,
        "tiley": tiley,
        "fabricDiscount": fabricDiscount,
        "rotation": rotation,
      };
}
