import 'dart:convert';

class FabricGalleryDetailResponseModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<FabricDetails>? fabrics;

  FabricGalleryDetailResponseModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.fabrics,
  });

  factory FabricGalleryDetailResponseModel.fromRawJson(String str) => FabricGalleryDetailResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabricGalleryDetailResponseModel.fromJson(Map<String, dynamic> json) => FabricGalleryDetailResponseModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null ? null : ShowingResults.fromJson(json["showingResults"]),
        fabrics: json["fabrics"] == null ? [] : List<FabricDetails>.from(json["fabrics"]!.map((x) => FabricDetails.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResults": showingResults?.toJson(),
        "fabrics": fabrics == null ? [] : List<dynamic>.from(fabrics!.map((x) => x.toJson())),
      };
}

class FabricDetails {
  String? id;
  String? storeId;
  String? fabDashNumber;
  String? fabImage;
  String? storeNumber;
  String? shopType;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricType;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  String? fabricQuantity;
  List<String>? fabricGsm;
  String? perMeterPrice;
  String? fabricDiscount;
  List<RollInfo>? rollInfo;
  String? fabDescription;
  DateTime? createdAt;
  String? fabName;
  String? qrCodeURL;

  FabricDetails({
    this.id,
    this.storeId,
    this.fabDashNumber,
    this.fabImage,
    this.storeNumber,
    this.shopType,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricQuantity,
    this.fabricGsm,
    this.perMeterPrice,
    this.fabricDiscount,
    this.rollInfo,
    this.fabDescription,
    this.createdAt,
    this.fabName,
    this.qrCodeURL,
  });

  factory FabricDetails.fromRawJson(String str) => FabricDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabricDetails.fromJson(Map<String, dynamic> json) => FabricDetails(
        id: json["_id"],
        storeId: json["storeId"],
        fabDashNumber: json["fabDashNumber"],
        fabImage: json["fabImage"],
        storeNumber: json["storeNumber"],
        shopType: json["shopType"],
        fabricCategory: json["fabricCategory"] == null ? [] : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null ? [] : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null ? [] : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricSubCategory: json["fabricSubCategory"] == null ? [] : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null ? [] : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null ? [] : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        fabricType: json["fabricType"] == null ? [] : List<String>.from(json["fabricType"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null ? [] : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null ? [] : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        fabricQuantity: json["fabricQuantity"] == null ? null : json["fabricQuantity"].toString(),
        fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        perMeterPrice: json["perMeterPrice"] == null ? null : json["perMeterPrice"].toString(),
        fabricDiscount: json["fabricDiscount"] == null ? null : json["fabricDiscount"].toString(),
        rollInfo: json["rollInfo"] == null ? [] : List<RollInfo>.from(json["rollInfo"]!.map((x) => RollInfo.fromJson(x))),
        fabDescription: json["fabDescription"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        fabName: json["fabName"],
        qrCodeURL: json["qrCodeURL"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "fabDashNumber": fabDashNumber,
        "fabImage": fabImage,
        "storeNumber": storeNumber,
        "shopType": shopType,
        "fabricCategory": fabricCategory == null ? [] : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null ? [] : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null ? [] : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricSubCategory": fabricSubCategory == null ? [] : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null ? [] : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricPattern": fabricPattern == null ? [] : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabricType": fabricType == null ? [] : List<dynamic>.from(fabricType!.map((x) => x)),
        "fabricCharacteristics": fabricCharacteristics == null ? [] : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null ? [] : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricQuantity": fabricQuantity,
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "perMeterPrice": perMeterPrice,
        "fabricDiscount": fabricDiscount,
        "rollInfo": rollInfo == null ? [] : List<dynamic>.from(rollInfo!.map((x) => x.toJson())),
        "fabDescription": fabDescription,
        "createdAt": createdAt?.toIso8601String(),
        "fabName": fabName,
        "qrCodeURL": qrCodeURL,
      };
}

class RollInfo {
  String? rollLength;
  String? rollIdentity;
  String? rackNumber;
  String? stockLocation;
  String? warehouse_location;
  String? unit;
  String? id;

  RollInfo({
    this.rollLength,
    this.rollIdentity,
    this.rackNumber,
    this.stockLocation,
    this.warehouse_location,
    this.unit,
    this.id,
  });

  factory RollInfo.fromRawJson(String str) => RollInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RollInfo.fromJson(Map<String, dynamic> json) => RollInfo(
        rollLength: json["rollLength"] == null ? null : json["rollLength"].toString(),
        rollIdentity: json["rollIdentity"],
        rackNumber: json["rackNumber"],
        stockLocation: json["stockLocation"],
        warehouse_location: json['warehouse_location'],
        unit: json['unit'],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        "warehouse_location":warehouse_location,
        "unit": unit,
        "stockLocation":stockLocation,
        "rackNumber":rackNumber,
        "_id": id,
      };
}

class ShowingResults {
  int? from;
  int? to;

  ShowingResults({
    this.from,
    this.to,
  });

  factory ShowingResults.fromRawJson(String str) => ShowingResults.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResults.fromJson(Map<String, dynamic> json) => ShowingResults(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
