import 'dart:convert';

class FabricGalleryResponseModel {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<FabricStoreModel>? stores;

  FabricGalleryResponseModel({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.stores,
  });

  factory FabricGalleryResponseModel.fromRawJson(String str) => FabricGalleryResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabricGalleryResponseModel.fromJson(Map<String, dynamic> json) => FabricGalleryResponseModel(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null ? null : ShowingResults.fromJson(json["showingResults"]),
        stores: json["stores"] == null ? [] : List<FabricStoreModel>.from(json["stores"]!.map((x) => FabricStoreModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResults": showingResults?.toJson(),
        "stores": stores == null ? [] : List<dynamic>.from(stores!.map((x) => x.toJson())),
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

class FabricStoreModel {
  String? id;
  String? storeNumber;
  String? email;
  String? mobileNumber;
  String? name;
  bool? flag;
  int? totalLike;
  String? averageRating;
  int? totalReviews;
  List<int>? notAssociated;
  List<int>? associated;
  String? storeType;
  String? storeHeading;
  String? storeDescription;
  String? storeImage;
  String? delivery;
  List<dynamic>? userLikes;

  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  List<FabImage>? fabImages;

  FabricStoreModel({
    this.id,
    this.storeNumber,
    this.email,
    this.mobileNumber,
    this.name,
    this.flag,
    this.totalLike,
    this.averageRating,
    this.totalReviews,
    this.notAssociated,
    this.associated,
    this.storeType,
    this.storeHeading,
    this.storeDescription,
    this.storeImage,
    this.delivery,
    this.userLikes,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.fabImages,
  });

  factory FabricStoreModel.fromRawJson(String str) => FabricStoreModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabricStoreModel.fromJson(Map<String, dynamic> json) => FabricStoreModel(
        id: json["_id"],
        storeNumber: json["storeNumber"],
        email: json["email"],
        mobileNumber: json["mobileNumber"],
        name: json["name"],
        flag: json["flag"],
        totalLike: json["totalLike"],
        averageRating: json["averageRating"],
        totalReviews: json["totalReviews"],
        notAssociated: json["notAssociated"] == null ? [] : List<int>.from(json["notAssociated"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<int>.from(json["Associated"]!.map((x) => x)),
        storeType: json["storeType"],
        storeHeading: json["storeHeading"],
        storeDescription: json["storeDescription"],
        storeImage: json["storeImage"],
        delivery: json["delivery"],
        userLikes: json["userLikes"] == null ? [] : List<dynamic>.from(json["userLikes"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        fabImages: json["fabImages"] == null ? [] : List<FabImage>.from(json["fabImages"]!.map((x) => FabImage.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeNumber": storeNumber,
        "email": email,
        "mobileNumber": mobileNumber,
        "name": name,
        "flag": flag,
        "totalLike": totalLike,
        "averageRating": averageRating,
        "totalReviews": totalReviews,
        "notAssociated": notAssociated == null ? [] : List<dynamic>.from(notAssociated!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "storeType": storeType,
        "storeHeading": storeHeading,
        "storeDescription": storeDescription,
        "storeImage": storeImage,
        "delivery": delivery,
        "userLikes": userLikes == null ? [] : List<dynamic>.from(userLikes!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "fabImages": fabImages == null ? [] : List<dynamic>.from(fabImages!.map((x) => x.toJson())),
      };
}

class FabImage {
  String? id;
  String? fabImage;
  String? fabName;
  String? fabNumber;
  String? fabDashNumber;
  String? perMeterPrice;
  List<String>? fabricCategory;
  List<String>? fabricBrand;
  List<String>? fabricColor;
  List<String>? fabricMaterial;
  List<String>? fabricType;
  List<String>? fabricSubCategory;
  List<String>? fabricCharacteristics;
  List<String>? fabricSeason;
  List<String>? fabricPattern;
  String? shopType;
  String? fabDescription;
  List<String>? fabricGsm;
  String? fabricQuantity;
  int? tilex;
  int? tiley;
  int? rotation;
  DateTime? createdAt;
  DateTime? updatedAt;

  FabImage({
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
    this.shopType,
    this.fabDescription,
    this.fabricGsm,
    this.fabricQuantity,
    this.tilex,
    this.tiley,
    this.rotation,
    this.createdAt,
    this.updatedAt,
  });

  factory FabImage.fromRawJson(String str) => FabImage.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabImage.fromJson(Map<String, dynamic> json) => FabImage(
        id: json["_id"],
        fabImage: json["fabImage"],
        fabName: json["fabName"],
        fabNumber: json["fabNumber"],
        fabDashNumber: json["fabDashNumber"],
        perMeterPrice: json["perMeterPrice"] == null ? null : json["perMeterPrice"].toString(),
        fabricCategory: json["fabricCategory"] == null ? [] : List<String>.from(json["fabricCategory"]!.map((x) => x)),
        fabricBrand: json["fabricBrand"] == null ? [] : List<String>.from(json["fabricBrand"]!.map((x) => x)),
        fabricColor: json["fabricColor"] == null ? [] : List<String>.from(json["fabricColor"]!.map((x) => x)),
        fabricMaterial: json["fabricMaterial"] == null ? [] : List<String>.from(json["fabricMaterial"]!.map((x) => x)),
        fabricType: json["fabricType"] == null ? [] : List<String>.from(json["fabricType"]!.map((x) => x)),
        fabricSubCategory: json["fabricSubCategory"] == null ? [] : List<String>.from(json["fabricSubCategory"]!.map((x) => x)),
        fabricCharacteristics: json["fabricCharacteristics"] == null ? [] : List<String>.from(json["fabricCharacteristics"]!.map((x) => x)),
        fabricSeason: json["fabricSeason"] == null ? [] : List<String>.from(json["fabricSeason"]!.map((x) => x)),
        fabricPattern: json["fabricPattern"] == null ? [] : List<String>.from(json["fabricPattern"]!.map((x) => x)),
        shopType: json["shopType"],
        fabDescription: json["fabDescription"],
        fabricGsm: json["fabricGsm"] == null ? [] : List<String>.from(json["fabricGsm"]!.map((x) => x)),
        fabricQuantity: json["fabricQuantity"] == null ? null : json["fabricQuantity"].toString(),
        tilex: json["tilex"],
        tiley: json["tiley"],
        rotation: json["rotation"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
      );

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
        "fabricCharacteristics": fabricCharacteristics == null ? [] : List<dynamic>.from(fabricCharacteristics!.map((x) => x)),
        "fabricSeason": fabricSeason == null ? [] : List<dynamic>.from(fabricSeason!.map((x) => x)),
        "fabricPattern": fabricPattern == null ? [] : List<dynamic>.from(fabricPattern!.map((x) => x)),
        "shopType": shopType,
        "fabDescription": fabDescription,
        "fabricGsm": fabricGsm == null ? [] : List<dynamic>.from(fabricGsm!.map((x) => x)),
        "fabricQuantity": fabricQuantity == null ? null : fabricQuantity,
        "tilex": tilex,
        "tiley": tiley,
        "rotation": rotation,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
