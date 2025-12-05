// To parse this JSON data, do
//
//     final searchFilterModel = searchFilterModelFromJson(jsonString);

import 'dart:convert';

SearchFilterModel searchFilterModelFromJson(String str) =>
    SearchFilterModel.fromJson(json.decode(str));

String searchFilterModelToJson(SearchFilterModel data) =>
    json.encode(data.toJson());

class SearchFilterModel {
  final bool? success;
  final String? message;
  final int? totalCount;
  final int? page;
  final ShowingResults? showingResults;
  final List<Fabric>? fabrics;

  SearchFilterModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.fabrics,
  });

  SearchFilterModel copyWith({
    bool? success,
    String? message,
    int? totalCount,
    int? page,
    ShowingResults? showingResults,
    List<Fabric>? fabrics,
  }) =>
      SearchFilterModel(
        success: success ?? this.success,
        message: message ?? this.message,
        totalCount: totalCount ?? this.totalCount,
        page: page ?? this.page,
        showingResults: showingResults ?? this.showingResults,
        fabrics: fabrics ?? this.fabrics,
      );

  factory SearchFilterModel.fromJson(Map<String, dynamic> json) =>
      SearchFilterModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null
            ? null
            : ShowingResults.fromJson(json["showingResults"]),
        fabrics: json["fabrics"] == null
            ? []
            : List<Fabric>.from(
                json["fabrics"]!.map((x) => Fabric.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResults": showingResults?.toJson(),
        "fabrics": fabrics == null
            ? []
            : List<dynamic>.from(fabrics!.map((x) => x.toJson())),
      };
}

class Fabric {
  final String? id;
  final String? fabNumber;
  final String? fabDashNumber;
  final String? fabName;
  final String? fabImage;
  final int? tilex;
  final int? tiley;
  final dynamic contrast;
  final dynamic brightness;
  final dynamic rotation;
  final String? color;
  final bool? glossy;
  final String? storeNumber;
  final String? mobileNumber;
  final List<String>? fabricCategory;
  final List<String>? fabricBrand;
  final List<String>? fabricColor;
  final int? fabricPrice;
  final Location? location;
  final List<int>? fabricQuantity;
  final List<String>? fabricDiscount;
  final List<String>? fabricComposition;
  final List<String>? fabricSubCategory;
  final List<String>? fabricMaterial;
  final List<String>? fabricPattern;
  final List<String>? fabricType;
  final List<String>? fabricCharacteristics;
  final List<String>? fabricSeason;
  final int? totalPrice;
  final String? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Fabric({
    this.id,
    this.fabNumber,
    this.fabDashNumber,
    this.fabName,
    this.fabImage,
    this.tilex,
    this.tiley,
    this.contrast,
    this.brightness,
    this.rotation,
    this.color,
    this.glossy,
    this.storeNumber,
    this.mobileNumber,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricPrice,
    this.location,
    this.fabricQuantity,
    this.fabricDiscount,
    this.fabricComposition,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.totalPrice,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Fabric copyWith({
    String? id,
    String? fabNumber,
    String? fabDashNumber,
    String? fabName,
    String? fabImage,
    int? tilex,
    int? tiley,
    dynamic contrast,
    dynamic brightness,
    dynamic rotation,
    String? color,
    bool? glossy,
    String? storeNumber,
    String? mobileNumber,
    List<String>? fabricCategory,
    List<String>? fabricBrand,
    List<String>? fabricColor,
    int? fabricPrice,
    Location? location,
    List<int>? fabricQuantity,
    List<String>? fabricDiscount,
    List<String>? fabricComposition,
    List<String>? fabricSubCategory,
    List<String>? fabricMaterial,
    List<String>? fabricPattern,
    List<String>? fabricType,
    List<String>? fabricCharacteristics,
    List<String>? fabricSeason,
    int? totalPrice,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Fabric(
        id: id ?? this.id,
        fabNumber: fabNumber ?? this.fabNumber,
        fabDashNumber: fabDashNumber ?? this.fabDashNumber,
        fabName: fabName ?? this.fabName,
        fabImage: fabImage ?? this.fabImage,
        tilex: tilex ?? this.tilex,
        tiley: tiley ?? this.tiley,
        contrast: contrast ?? this.contrast,
        brightness: brightness ?? this.brightness,
        rotation: rotation ?? this.rotation,
        color: color ?? this.color,
        glossy: glossy ?? this.glossy,
        storeNumber: storeNumber ?? this.storeNumber,
        mobileNumber: mobileNumber ?? this.mobileNumber,
        fabricCategory: fabricCategory ?? this.fabricCategory,
        fabricBrand: fabricBrand ?? this.fabricBrand,
        fabricColor: fabricColor ?? this.fabricColor,
        fabricPrice: fabricPrice ?? this.fabricPrice,
        location: location ?? this.location,
        fabricQuantity: fabricQuantity ?? this.fabricQuantity,
        fabricDiscount: fabricDiscount ?? this.fabricDiscount,
        fabricComposition: fabricComposition ?? this.fabricComposition,
        fabricSubCategory: fabricSubCategory ?? this.fabricSubCategory,
        fabricMaterial: fabricMaterial ?? this.fabricMaterial,
        fabricPattern: fabricPattern ?? this.fabricPattern,
        fabricType: fabricType ?? this.fabricType,
        fabricCharacteristics:
            fabricCharacteristics ?? this.fabricCharacteristics,
        fabricSeason: fabricSeason ?? this.fabricSeason,
        totalPrice: totalPrice ?? this.totalPrice,
        createdBy: createdBy ?? this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory Fabric.fromJson(Map<String, dynamic> json) => Fabric(
        id: json["_id"],
        fabNumber: json["fabNumber"],
        fabDashNumber: json["fabDashNumber"],
        fabName: json["fabName"],
        fabImage: json["fabImage"],
        tilex: json["tilex"],
        tiley: json["tiley"],
        contrast: json["contrast"],
        brightness: json["brightness"],
        rotation: json["rotation"],
        color: json["color"],
        glossy: json["glossy"],
        storeNumber: json["storeNumber"],
        mobileNumber: json["mobileNumber"],
        fabricCategory: json["fabricCategory"] == null
            ? []
            : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null
            ? []
            : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null
            ? []
            : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricPrice: json["fabricPrice"],
        location: json["location"] == null
            ? null
            : Location.fromJson(json["location"]),
        fabricQuantity: json["fabricQuantity"] == null
            ? []
            : List<int>.from(json["fabricQuantity"]!.map((x) => x)),
        fabricDiscount: json["fabricDiscount"] == null
            ? []
            : List<String>.from(json["fabricDiscount"]!.map((x) => x)),
        fabricComposition: json["fabricComposition"] == null
            ? []
            : List<String>.from(json["fabricComposition"]!.map((x) => x)),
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
        totalPrice: json["totalPrice"],
        createdBy: json["createdBy"],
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
        "fabNumber": fabNumber,
        "fabDashNumber": fabDashNumber,
        "fabName": fabName,
        "fabImage": fabImage,
        "tilex": tilex,
        "tiley": tiley,
        "contrast": contrast,
        "brightness": brightness,
        "rotation": rotation,
        "color": color,
        "glossy": glossy,
        "storeNumber": storeNumber,
        "mobileNumber": mobileNumber,
        "fabricCategory": fabricCategory == null
            ? []
            : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null
            ? []
            : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null
            ? []
            : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricPrice": fabricPrice,
        "location": location?.toJson(),
        "fabricQuantity": fabricQuantity == null
            ? []
            : List<dynamic>.from(fabricQuantity!.map((x) => x)),
        "fabricDiscount": fabricDiscount == null
            ? []
            : List<dynamic>.from(fabricDiscount!.map((x) => x)),
        "fabricComposition": fabricComposition == null
            ? []
            : List<dynamic>.from(fabricComposition!.map((x) => x)),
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
        "totalPrice": totalPrice,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Location {
  final List<dynamic>? coordinates;

  Location({
    this.coordinates,
  });

  Location copyWith({
    List<dynamic>? coordinates,
  }) =>
      Location(
        coordinates: coordinates ?? this.coordinates,
      );

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        coordinates: json["coordinates"] == null
            ? []
            : List<dynamic>.from(json["coordinates"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
      };
}

class ShowingResults {
  final int? from;
  final int? to;

  ShowingResults({
    this.from,
    this.to,
  });

  ShowingResults copyWith({
    int? from,
    int? to,
  }) =>
      ShowingResults(
        from: from ?? this.from,
        to: to ?? this.to,
      );

  factory ShowingResults.fromJson(Map<String, dynamic> json) => ShowingResults(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
