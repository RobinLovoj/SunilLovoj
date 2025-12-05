import 'dart:convert';

class UserProductAddRequest {
  String? name;
  String? productNumber;
  String? genderName;
  String? productName;
  String? productImage;
  List<Category>? categories;
  List<String>? catStyleNameArraytoDelete;

  UserProductAddRequest({
    this.name,
    this.productNumber,
    this.genderName,
    this.productName,
    this.productImage,
    this.categories,
    this.catStyleNameArraytoDelete,
  });

  factory UserProductAddRequest.fromRawJson(String str) => UserProductAddRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserProductAddRequest.fromJson(Map<String, dynamic> json) => UserProductAddRequest(
        name: json["name"],
        productNumber: json["productNumber"],
        genderName: json["genderName"],
        productName: json["productName"],
        productImage: json["productImage"],
        categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        catStyleNameArraytoDelete: json["catStyleNameArraytoDelete"] == null ? [] : List<String>.from(json["catStyleNameArraytoDelete"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "productNumber": productNumber,
        "genderName": genderName,
        "productName": productName,
        "productImage": productImage,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "catStyleNameArraytoDelete": catStyleNameArraytoDelete == null ? [] : List<dynamic>.from(catStyleNameArraytoDelete!.map((x) => x)),
      };
}

class Category {
  String? name;
  String? catImage;
  String? catNumber;
  List<Style>? styles;
  String? id;

  Category({
    this.name,
    this.catImage,
    this.catNumber,
    this.styles,
    this.id,
  });

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        catImage: json["catImage"],
        catNumber: json["catNumber"],
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "catImage": catImage,
        "catNumber": catNumber,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Style {
  String? catStyleName;
  String? catStyleNumber;
  String? styleImage;
  String? styleGlbImage;
  bool? flag;
  String? id;

  Style({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.styleGlbImage,
    this.flag,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        styleImage: json["styleImage"],
        styleGlbImage: json["styleGlbImage"],
        flag: json["flag"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "styleImage": styleImage,
        "styleGlbImage": styleGlbImage,
        "flag": flag,
        "_id": id,
      };
}
