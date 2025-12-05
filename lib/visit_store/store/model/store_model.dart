import 'dart:convert';

import 'package:lovoj/visit_store/store/model/store_fabric_model.dart';

class StoreModel {
  String? id;
  String? storeNumber;
  String? email;
  String? name;
  bool? superAdminPermission;
  bool? flag;
  int? totalLike;
  String? averageRating;
  String? totalReviews;
  List<int>? notAssociated;
  List<int>? associated;
  String? storeType;
  String? experience;
  String? storeHeading;
  String? storeDescription;
  String? storeImage;
  String? delivery;
  List<User>? userLikes;
  List<User>? userRatings;
  String? createdAt;
  String? updatedAt;
  int? v;
  bool? websitePermission;
  List<String>? makingProductList;
  List<StoreFabImages>? fabImages;
  String? mobileNumber;

  StoreModel({
    this.id,
    this.storeNumber,
    this.email,
    this.name,
    this.superAdminPermission,
    this.flag,
    this.totalLike,
    this.averageRating,
    this.totalReviews,
    this.notAssociated,
    this.associated,
    this.storeType,
    this.experience,
    this.storeHeading,
    this.storeDescription,
    this.storeImage,
    this.delivery,
    this.userLikes,
    this.userRatings,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.websitePermission,
    this.fabImages,
    this.mobileNumber,
    this.makingProductList,
  });

  factory StoreModel.fromRawJson(String str) => StoreModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StoreModel.fromJson(Map<String, dynamic> json) => StoreModel(
        id: json["_id"],
        storeNumber: json["storeNumber"],
        email: json["email"],
        name: json["name"],
        superAdminPermission: json["superAdminPermission"],
        flag: json["flag"],
        totalLike: json["totalLike"],
        averageRating: json["averageRating"].toString(),
        totalReviews: json["totalReviews"].toString(),
        notAssociated: json["notAssociated"] == null ? [] : List<int>.from(json["notAssociated"]!.map((x) => x)),
        associated: json["Associated"] == null ? [] : List<int>.from(json["Associated"]!.map((x) => x)),
        storeType: json["storeType"],
        experience: json["experience"].toString(),
        storeHeading: json["storeHeading"],
        storeDescription: json["storeDescription"],
        storeImage: json["storeImage"],
        delivery: json["delivery"],
        userLikes: json["userLikes"] == null ? [] : List<User>.from(json["userLikes"]!.map((x) => User.fromJson(x))),
        userRatings:
            json["userRatings"] == null ? [] : List<User>.from(json["userRatings"]!.map((x) => User.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : json["createdAt"],
        updatedAt: json["updatedAt"] == null ? null : json["updatedAt"],
        v: json["__v"],
        websitePermission: json["websitePermission"],
        fabImages: json["fabImages"] == null
            ? []
            : List<StoreFabImages>.from(json["fabImages"]!.map((x) => StoreFabImages.fromJson(x))),
        mobileNumber: json["mobileNumber"],
        makingProductList: json['makingProductList'] == null
            ? []
            : List<String>.from(json['makingProductList'].map((e) => e.toString())),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeNumber": storeNumber,
        "email": email,
        "name": name,
        "superAdminPermission": superAdminPermission,
        "flag": flag,
        "totalLike": totalLike,
        "averageRating": averageRating,
        "totalReviews": totalReviews,
        "notAssociated": notAssociated == null ? [] : List<dynamic>.from(notAssociated!.map((x) => x)),
        "Associated": associated == null ? [] : List<dynamic>.from(associated!.map((x) => x)),
        "storeType": storeType,
        "experience": experience,
        "storeHeading": storeHeading,
        "storeDescription": storeDescription,
        "storeImage": storeImage,
        "delivery": delivery,
        "userLikes": userLikes == null ? [] : List<dynamic>.from(userLikes!.map((x) => x.toJson())),
        "userRatings": userRatings == null ? [] : List<dynamic>.from(userRatings!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "websitePermission": websitePermission,
        "fabImages": fabImages == null ? [] : List<dynamic>.from(fabImages!.map((x) => x.toJson())),
        "mobileNumber": mobileNumber,
        "makingProductList": makingProductList == null ? [] : List<dynamic>.from(makingProductList!.map((e) => e)),
      };
}

class User {
  String? userId;
  String? name;
  String? email;
  String? id;

  User({
    this.userId,
    this.name,
    this.email,
    this.id,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
        userId: json["userId"],
        name: json["name"],
        email: json["email"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "name": name,
        "email": email,
        "_id": id,
      };
}
