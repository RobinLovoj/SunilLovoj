// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class QuickOrderSetupProductRequest {
  String? name;
  String? productImage;
  String? productNumber;
  Gender? gender;
  bool isOwn;

  QuickOrderSetupProductRequest({
    this.name,
    this.productImage,
    this.productNumber,
    this.gender,
    this.isOwn = true,
  });

  factory QuickOrderSetupProductRequest.fromRawJson(String str) =>
      QuickOrderSetupProductRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupProductRequest.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupProductRequest(
        isOwn: json['ownFlag'],
        name: json["name"],
        productNumber: json["productNumber"],
        productImage: json["productImage"],
        gender: json["gender"] == null ? null : Gender.fromJson(json["gender"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "productImage": productImage,
        "productNumber": productNumber,
        "gender": gender?.toJson(),
        "ownFlag": isOwn,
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
  String? name;
  List<Subcategory>? subcategories;

  Category({
    this.name,
    this.subcategories,
  });

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        subcategories: json["subcategories"] == null
            ? []
            : List<Subcategory>.from(
                json["subcategories"]!.map((x) => Subcategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "subcategories": subcategories == null
            ? []
            : List<dynamic>.from(subcategories!.map((x) => x.toJson())),
      };
}

class Subcategory {
  String? name;
  String? subCatImage;
  String? subCatNumber;
  List<Style>? styles;

  Subcategory({
    this.name,
    this.subCatImage,
    this.subCatNumber,
    this.styles,
  });

  factory Subcategory.fromRawJson(String str) =>
      Subcategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
        name: json["name"],
        subCatImage: json["subCatImage"],
        subCatNumber: json["subCatNumber"],
        styles: json["styles"] == null
            ? []
            : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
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
  bool flag;

  Style({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.flag = false,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        styleImage: json["styleImage"],
        flag: json["flag"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "styleImage": styleImage,
        "flag": flag,
      };
}
