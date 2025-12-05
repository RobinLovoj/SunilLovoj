import 'dart:convert';

class QuickOrderSetupProductAddResponse {
  String? message;
  Data? data;

  QuickOrderSetupProductAddResponse({
    this.message,
    this.data,
  });

  factory QuickOrderSetupProductAddResponse.fromRawJson(String str) =>
      QuickOrderSetupProductAddResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupProductAddResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupProductAddResponse(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  Gender? gender;
  String? id;
  String? name;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? productImage;

  Data({
    this.gender,
    this.id,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.productImage,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        gender: json["gender"] == null ? null : Gender.fromJson(json["gender"]),
        id: json["_id"],
        name: json["name"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        productImage: json["productImage"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender?.toJson(),
        "_id": id,
        "name": name,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "productImage": productImage,
      };
}

class Gender {
  String? name;
  List<ProductCategory>? categories;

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
            : List<ProductCategory>.from(
                json["categories"]!.map((x) => ProductCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
      };
}

class ProductCategory {
  String? name;
  List<ProductSubcategory>? subcategories;
  String? id;

  ProductCategory({
    this.name,
    this.subcategories,
    this.id,
  });

  factory ProductCategory.fromRawJson(String str) =>
      ProductCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        name: json["name"],
        subcategories: json["subcategories"] == null
            ? []
            : List<ProductSubcategory>.from(json["subcategories"]!
                .map((x) => ProductSubcategory.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "subcategories": subcategories == null
            ? []
            : List<dynamic>.from(subcategories!.map((x) => x.toJson())),
        "_id": id,
      };
}

class ProductSubcategory {
  String? name;
  String? subCatImage;
  String? subCatNumber;
  String? id;

  ProductSubcategory({
    this.name,
    this.subCatImage,
    this.subCatNumber,
    this.id,
  });

  factory ProductSubcategory.fromRawJson(String str) =>
      ProductSubcategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSubcategory.fromJson(Map<String, dynamic> json) =>
      ProductSubcategory(
        name: json["name"],
        subCatImage: json["subCatImage"],
        subCatNumber: json["subCatNumber"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "subCatImage": subCatImage,
        "subCatNumber": subCatNumber,
        "_id": id,
      };
}
