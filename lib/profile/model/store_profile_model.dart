import 'dart:convert';

class StoreProfileModel {
  bool? success;
  Data? data;
  String? message;

  StoreProfileModel({
    this.success,
    this.data,
    this.message,
  });

  factory StoreProfileModel.fromRawJson(String str) => StoreProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StoreProfileModel.fromJson(Map<String, dynamic> json) => StoreProfileModel(
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
        "message": message,
      };
}

class Data {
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
  List<UserRating>? userRatings;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  bool? personalProfileStatus;
  bool? businessProfileStatus;

  Data({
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
    this.userRatings,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.personalProfileStatus,
    this.businessProfileStatus,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
        userRatings: json["userRatings"] == null ? [] : List<UserRating>.from(json["userRatings"]!.map((x) => UserRating.fromJson(x))),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        personalProfileStatus: json["personalProfileStatus"],
        businessProfileStatus: json["businessProfileStatus"],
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
        "userRatings": userRatings == null ? [] : List<dynamic>.from(userRatings!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "personalProfileStatus": personalProfileStatus,
        "businessProfileStatus": businessProfileStatus,
      };
}

class UserRating {
  String? userId;
  String? name;
  String? email;
  String? id;

  UserRating({
    this.userId,
    this.name,
    this.email,
    this.id,
  });

  factory UserRating.fromRawJson(String str) => UserRating.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserRating.fromJson(Map<String, dynamic> json) => UserRating(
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
