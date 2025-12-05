import 'dart:convert';

class QuickOrderSetupProductStyles {
  bool? success;
  String? message;
  List<Product>? products;

  QuickOrderSetupProductStyles({
    this.success,
    this.message,
    this.products,
  });

  factory QuickOrderSetupProductStyles.fromRawJson(String str) =>
      QuickOrderSetupProductStyles.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupProductStyles.fromJson(Map<String, dynamic> json) =>
      QuickOrderSetupProductStyles(
        success: json["success"],
        message: json["message"],
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  Gender? gender;
  String? id;
  String? name;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? productImage;

  Product({
    this.gender,
    this.id,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.productImage,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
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
  String? id;

  Category({
    this.name,
    this.subcategories,
    this.id,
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

class Subcategory {
  String? name;
  String? subCatImage;
  String? subCatNumber;
  String? id;

  Subcategory({
    this.name,
    this.subCatImage,
    this.subCatNumber,
    this.id,
  });

  factory Subcategory.fromRawJson(String str) =>
      Subcategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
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
