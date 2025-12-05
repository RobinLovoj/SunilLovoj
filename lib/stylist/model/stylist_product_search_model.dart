import 'dart:convert';

class StylsitProductSearchModel {
    bool? success;
    String? message;
    List<AllProduct>? allProducts;

    StylsitProductSearchModel({
        this.success,
        this.message,
        this.allProducts,
    });

    factory StylsitProductSearchModel.fromRawJson(String str) => StylsitProductSearchModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory StylsitProductSearchModel.fromJson(Map<String, dynamic> json) => StylsitProductSearchModel(
        success: json["success"],
        message: json["message"],
        allProducts: json["allProducts"] == null ? [] : List<AllProduct>.from(json["allProducts"]!.map((x) => AllProduct.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "allProducts": allProducts == null ? [] : List<dynamic>.from(allProducts!.map((x) => x.toJson())),
    };
}

class AllProduct {
    Gender? gender;
    String? id;
    String? name;
    String? productImage;
    String? productNumber;
    String? createdAt;
    String? updatedAt;
    int? v;

    AllProduct({
        this.gender,
        this.id,
        this.name,
        this.productImage,
        this.productNumber,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory AllProduct.fromRawJson(String str) => AllProduct.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AllProduct.fromJson(Map<String, dynamic> json) => AllProduct(
        gender: json["gender"] == null ? null : Gender.fromJson(json["gender"]),
        id: json["_id"],
        name: json["name"],
        productImage: json["productImage"],
        productNumber: json["productNumber"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "gender": gender?.toJson(),
        "_id": id,
        "name": name,
        "productImage": productImage,
        "productNumber": productNumber,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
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
        categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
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

    factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        subcategories: json["subcategories"] == null ? [] : List<Subcategory>.from(json["subcategories"]!.map((x) => Subcategory.fromJson(x))),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "subcategories": subcategories == null ? [] : List<dynamic>.from(subcategories!.map((x) => x.toJson())),
        "_id": id,
    };
}

class Subcategory {
    String? name;
    String? subCatImage;
    String? subCatNumber;
    List<Style>? styles;
    String? id;

    Subcategory({
        this.name,
        this.subCatImage,
        this.subCatNumber,
        this.styles,
        this.id,
    });

    factory Subcategory.fromRawJson(String str) => Subcategory.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Subcategory.fromJson(Map<String, dynamic> json) => Subcategory(
        name: json["name"],
        subCatImage: json["subCatImage"],
        subCatNumber: json["subCatNumber"],
        styles: json["styles"] == null ? [] : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "subCatImage": subCatImage,
        "subCatNumber": subCatNumber,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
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
