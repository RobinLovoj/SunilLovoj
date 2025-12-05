import 'dart:convert';

class QuickOrderSearchFabricResponseModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<Fabric>? fabrics;

  QuickOrderSearchFabricResponseModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.fabrics,
  });

  factory QuickOrderSearchFabricResponseModel.fromRawJson(String str) =>
      QuickOrderSearchFabricResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSearchFabricResponseModel.fromJson(Map<String, dynamic> json) =>
      QuickOrderSearchFabricResponseModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null ? null : ShowingResults.fromJson(json["showingResults"]),
        fabrics: json["fabrics"] == null ? [] : List<Fabric>.from(json["fabrics"]!.map((x) => Fabric.fromJson(x))),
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

class Fabric {
  String? id;
  String? fabDashNumber;
  String? fabName;
  String? fabImage;
  int? tilex;
  int? tiley;
  int? rotation;
  bool? glossy;
  String? shopType;
  String? fabricSupplierContact;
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
  int? totalRollsLength;
  int? perMeterPrice;
  int? fabricDiscount;
  List<RollInfo>? rollInfo;
  String? fabDescription;
  StoreDetails? storeDetails;

  Fabric({
    this.id,
    this.fabDashNumber,
    this.fabName,
    this.fabImage,
    this.tilex,
    this.tiley,
    this.glossy = false,
    this.rotation,
    this.shopType,
    this.fabricSupplierContact,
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
    this.totalRollsLength,
    this.perMeterPrice,
    this.fabricDiscount,
    this.rollInfo,
    this.fabDescription,
    this.storeDetails,
  });

  factory Fabric.fromRawJson(String str) => Fabric.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Fabric.fromJson(Map<String, dynamic> json) => Fabric(
        id: json["_id"],
        fabDashNumber: json["fabDashNumber"],
        fabName: json["fabName"],
        fabImage: json["fabImage"],
        tilex: json["tilex"],
        tiley: json["tiley"],
        glossy: json['glossy'],
        rotation: json["rotation"],
        shopType: json["shopType"],
        fabricSupplierContact: json["fabricSupplierContact"],
        fabricCategory: json["fabricCategory"] == null ? [] : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null ? [] : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null ? [] : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricSubCategory:
            json["fabricSubCategory"] == null ? [] : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null ? [] : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null ? [] : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        fabricType: json["fabricType"] == null ? [] : List<String>.from(json["fabricType"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null
            ? []
            : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null ? [] : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        // fabricQuantity: json["fabricQuantity"],
        fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        totalRollsLength: json["totalRollsLength"],
        perMeterPrice: json["perMeterPrice"],
        fabricDiscount: json["fabricDiscount"],
        rollInfo:
            json["rollInfo"] == null ? [] : List<RollInfo>.from(json["rollInfo"]!.map((x) => RollInfo.fromJson(x))),
        fabDescription: json["fabDescription"],
        storeDetails: json["storeDetails"] == null ? null : StoreDetails.fromJson(json["storeDetails"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabDashNumber": fabDashNumber,
        "fabName": fabName,
        "fabImage": fabImage,
        "tilex": tilex,
        "tiley": tiley,
        "glossy": glossy,
        "rotation": rotation,
        "shopType": shopType,
        "fabricSupplierContact": fabricSupplierContact,
        "fabricCategory": fabricCategory == null ? [] : List<dynamic>.from(fabricCategory!.map((x) => x)),
        "fabricBrand": fabricBrand == null ? [] : List<dynamic>.from(fabricBrand!.map((x) => x)),
        "fabricColor": fabricColor == null ? [] : List<dynamic>.from(fabricColor!.map((x) => x)),
        "fabricSubCategory": fabricSubCategory == null ? [] : List<dynamic>.from(fabricSubCategory!.map((x) => x)),
        "fabricMaterial": fabricMaterial == null ? [] : List<dynamic>.from(fabricMaterial!.map((x) => x)),
        "fabricPattern": fabricPattern == null ? [] : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "fabricType": fabricType == null ? [] : List<dynamic>.from(fabricType!.map((x) => x)),
        "fabricCharacteristics":
            fabricCharacteristics == null ? [] : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null ? [] : List<dynamic>.from(fabricSeason!.map((x) => x)),
        // "fabricQuantity": fabricQuantity,
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "totalRollsLength": totalRollsLength,
        "perMeterPrice": perMeterPrice,
        "fabricDiscount": fabricDiscount,
        "rollInfo": rollInfo == null ? [] : List<dynamic>.from(rollInfo!.map((x) => x.toJson())),
        "fabDescription": fabDescription,
        "storeDetails": storeDetails?.toJson(),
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
        rollLength: json["rollLength"] != null ? json["rollLength"].toString() : null,
        rollIdentity: json["rollIdentity"],
        rackNumber: json["rackNumber"],
        stockLocation: json['stockLocation'],
        warehouse_location: json['warehouse_location'],
        unit: json['unit'],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "rollLength": rollLength,
        "rollIdentity": rollIdentity,
        "rackNumber": rackNumber,
        "stockLocation": stockLocation,
        "warehouse_location": warehouse_location,
        "unit": unit,
        "_id": id,
      };
}

class StoreDetails {
  String? id;
  String? storeNumber;
  String? storeType;
  String? email;
  String? mobileNumber;
  String? name;
  int? totalLike;
  String? averageRating;
  List<int>? notAssociated;
  List<int>? associated;
  String? storeHeading;
  String? storeDescription;

  StoreDetails({
    this.id,
    this.storeNumber,
    this.storeType,
    this.email,
    this.mobileNumber,
    this.name,
    this.totalLike,
    this.averageRating,
    this.notAssociated,
    this.associated,
    this.storeHeading,
    this.storeDescription,
  });

  factory StoreDetails.fromRawJson(String str) => StoreDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StoreDetails.fromJson(Map<String, dynamic> json) => StoreDetails(
        id: json["_id"],
        storeNumber: json["storeNumber"],
        storeType: json["storeType"],
        email: json["email"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        totalLike: json["totalLike"],
        averageRating: json["averageRating"],
        notAssociated: json["notAssociated"] == null ? [] : List<int>.from(json["notAssociated"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<int>.from(json["Associated"]!.map((x) => x)),
        storeHeading: json["storeHeading"],
        storeDescription: json["storeDescription"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeNumber": storeNumber,
        "storeType": storeType,
        "email": email,
        "mobileNumber": mobileNumber,
        "name": name,
        "totalLike": totalLike,
        "averageRating": averageRating,
        "notAssociated": notAssociated == null ? [] : List<dynamic>.from(notAssociated!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "storeHeading": storeHeading,
        "storeDescription": storeDescription,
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
