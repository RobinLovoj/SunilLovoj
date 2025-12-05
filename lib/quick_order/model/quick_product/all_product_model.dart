// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProductListModel {
  bool? success;
  List<Datum>? data;

  ProductListModel({
    this.success,
    this.data,
  });

  factory ProductListModel.fromRawJson(String str) =>
      ProductListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  String? id;
  String? name;
  String? productNumber;
  String? productImage;
  Gender? gender;

  Datum({
    this.id,
    this.name,
    this.productNumber,
    this.productImage,
    this.gender,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"],
        productNumber: json["productNumber"],
        productImage: json["productImage"],
        gender: json["gender"] == null ? null : Gender.fromJson(json["gender"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "productNumber": productNumber,
        "productImage": productImage,
        "gender": gender?.toJson(),
      };
}

class Gender {
  String? name;
  List<Category>? categories;

  Gender({
    this.name,
    this.categories,
  });

  factory Gender.fromRawJson(String str) => Gender.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Gender.fromJson(Map<String, dynamic> json) => Gender(
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<Category>.from(
                json["categories"]!.map((x) => Category.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
      };
}

class Category {
  String? id;
  String? name;
  List<Subcategory>? subcategories;

  Category({
    this.id,
    this.name,
    this.subcategories,
  });

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["_id"],
        name: json["name"],
        subcategories: json["subcategories"] == null
            ? []
            : List<Subcategory>.from(
                json["subcategories"]!.map((x) => Subcategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "subcategories": subcategories == null
            ? []
            : List<dynamic>.from(subcategories!.map((x) => x.toJson())),
      };
}

class Subcategory {
  String? id;
  String? name;
  String? subCatImage;
  String? subCatNumber;
  List<Style>? styles;

  Subcategory({
    this.id,
    this.name,
    this.subCatImage,
    this.subCatNumber,
    this.styles,
  });

  factory Subcategory.fromRawJson(String str) =>
      Subcategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
        id: json["_id"],
        name: json["name"],
        subCatImage: json["subCatImage"],
        subCatNumber: json["subCatNumber"],
        styles: json["styles"] == null
            ? []
            : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "subCatImage": subCatImage,
        "subCatNumber": subCatNumber,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
      };
}

class Style {
  String? catStyleName;
  String? catStyleNumber;
  String? styleImage;
  bool? flag;
  String? id;

  Style({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.flag,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        styleImage: json["styleImage"],
        flag: json["flag"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "styleImage": styleImage,
        "flag": flag,
        "_id": id,
      };
}
