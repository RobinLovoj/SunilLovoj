import 'dart:convert';

class UserFabricGetModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<Fabric>? fabrics;

  UserFabricGetModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.fabrics,
  });

  factory UserFabricGetModel.fromRawJson(String str) => UserFabricGetModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserFabricGetModel.fromJson(Map<String, dynamic> json) => UserFabricGetModel(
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
  String? fabImage;
  int? tilex;
  int? tiley;
  int? rotation;
  String? storeNumber;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricSubCategory;
  List<String>? fabricMaterial;
  List<String>? fabricPattern;
  List<String>? fabricType;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<String>? fabricGsm;
  double? perMeterPrice;
  double? fabricDiscount;
  List<RollInfo>? rollInfo;
  String? fabDescription;
  DateTime? createdAt;
  String? fabName;

  Fabric({
    this.id,
    this.fabDashNumber,
    this.fabImage,
    this.tilex,
    this.tiley,
    this.rotation,
    this.storeNumber,
    this.fabricCategory,
    this.fabricBrand,
    this.fabricColor,
    this.fabricSubCategory,
    this.fabricMaterial,
    this.fabricPattern,
    this.fabricType,
    this.fabricCharacteristics,
    this.fabricSeason,
    this.fabricGsm,
    this.perMeterPrice,
    this.fabricDiscount,
    this.rollInfo,
    this.fabDescription,
    this.createdAt,
    this.fabName,
  });

  factory Fabric.fromRawJson(String str) => Fabric.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Fabric.fromJson(Map<String, dynamic> json) => Fabric(
        id: json["_id"],
        fabDashNumber: json["fabDashNumber"],
        fabImage: json["fabImage"],
        tilex: json["tilex"],
        tiley: json["tiley"],
        rotation: json["rotation"],
        storeNumber: json["storeNumber"],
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
        fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        perMeterPrice: json["perMeterPrice"] == null ? null : double.parse(json["perMeterPrice"].toString()),
        fabricDiscount: json['fabricDiscount'] == null ? null : double.parse(json['fabricDiscount'].toString()),
        rollInfo:
            json["rollInfo"] == null ? [] : List<RollInfo>.from(json["rollInfo"]!.map((x) => RollInfo.fromJson(x))),
        fabDescription: json["fabDescription"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        fabName: json["fabName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabDashNumber": fabDashNumber,
        "fabImage": fabImage,
        "tilex": tilex,
        "tiley": tiley,
        "rotation": rotation,
        "storeNumber": storeNumber,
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
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "perMeterPrice": perMeterPrice,
        "fabricDiscount": fabricDiscount,
        "rollInfo": rollInfo == null ? [] : List<dynamic>.from(rollInfo!.map((x) => x.toJson())),
        "fabDescription": fabDescription,
        "createdAt": createdAt?.toIso8601String(),
        "fabName": fabName,
      };
}

class RollInfo {
  int? rollLength;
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
        rollLength: json["rollLength"],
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
        "rackNumber": rackNumber,
        "stockLocation": stockLocation,
        "warehouse_location":warehouse_location,
        "unit":unit,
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
