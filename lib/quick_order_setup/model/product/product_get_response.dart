import 'dart:convert';

class QuickOrderSetupGetProductResponse {
  bool? success;
  List<Datum>? data;

  QuickOrderSetupGetProductResponse({
    this.success,
    this.data,
  });

  factory QuickOrderSetupGetProductResponse.fromRawJson(String str) =>
      QuickOrderSetupGetProductResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupGetProductResponse.fromJson(Map<String, dynamic> json) => QuickOrderSetupGetProductResponse(
        success: json["success"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };

  QuickOrderSetupGetProductResponse copyWith({
    bool? success,
    List<Datum>? data,
  }) =>
      QuickOrderSetupGetProductResponse(
        success: success ?? this.success,
        data: data ?? this.data,
      );
}

class Datum {
  String? id;
  String? name;
  String? productImage;
  String? productNumber;
  ProductGender? gender;

  Datum({
    this.id,
    this.name,
    this.productImage,
    this.productNumber,
    this.gender,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"],
        productNumber: json["productNumber"],
        productImage: json["productImage"],
        gender: json["gender"] == null ? null : ProductGender.fromJson(json["gender"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "productNumber": productNumber,
        "productImage": productImage,
        "gender": gender?.toJson(),
      };

  Datum copyWith({
    String? id,
    String? name,
    String? productImage,
    String? productNumber,
    ProductGender? gender,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        productImage: productImage ?? this.productImage,
        productNumber: productNumber ?? this.productNumber,
        gender: gender ?? this.gender,
      );
}

class ProductGender {
  String? name;
  List<ProductCategory>? categories;

  ProductGender({
    this.name,
    this.categories,
  });

  factory ProductGender.fromRawJson(String str) => ProductGender.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductGender.fromJson(Map<String, dynamic> json) => ProductGender(
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<ProductCategory>.from(json["categories"]!.map((x) => ProductCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
      };

  ProductGender copyWith({
    String? name,
    List<ProductCategory>? categories,
  }) =>
      ProductGender(
        name: name ?? this.name,
        categories: categories ?? this.categories,
      );
}

class ProductCategory {
  String? id;
  String? name;
  List<ProductSubcategory>? subcategories;

  ProductCategory({
    this.id,
    this.name,
    this.subcategories,
  });

  factory ProductCategory.fromRawJson(String str) => ProductCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
        id: json["_id"],
        name: json["name"],
        subcategories: json["subcategories"] == null
            ? []
            : List<ProductSubcategory>.from(json["subcategories"]!.map((x) => ProductSubcategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "subcategories": subcategories == null ? [] : List<dynamic>.from(subcategories!.map((x) => x.toJson())),
      };

  ProductCategory copyWith({
    String? id,
    String? name,
    List<ProductSubcategory>? subcategories,
  }) =>
      ProductCategory(
        id: id ?? this.id,
        name: name ?? this.name,
        subcategories: subcategories ?? this.subcategories,
      );
}

class ProductSubcategory {
  String? id;
  String? name;
  String? subCatImage;
  String? subCatNumber;
  List<ProductStyle>? styles;

  ProductSubcategory({
    this.id,
    this.name,
    this.subCatImage,
    this.subCatNumber,
    this.styles,
  });

  factory ProductSubcategory.fromRawJson(String str) => ProductSubcategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSubcategory.fromJson(Map<String, dynamic> json) => ProductSubcategory(
        id: json["_id"],
        name: json["name"],
        subCatImage: json["subCatImage"],
        subCatNumber: json["subCatNumber"],
        styles:
            json["styles"] == null ? [] : List<ProductStyle>.from(json["styles"]!.map((x) => ProductStyle.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "subCatImage": subCatImage,
        "subCatNumber": subCatNumber,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
      };

  ProductSubcategory copyWith({
    String? id,
    String? name,
    String? subCatImage,
    String? subCatNumber,
    List<ProductStyle>? styles,
  }) =>
      ProductSubcategory(
        id: id ?? this.id,
        name: name ?? this.name,
        subCatImage: subCatImage ?? this.subCatImage,
        subCatNumber: subCatNumber ?? this.subCatNumber,
        styles: styles ?? this.styles,
      );
}

class ProductStyle {
  String? catStyleName;
  String? catStyleNumber;
  String? styleImage;
  bool? flag;
  String? id;

  ProductStyle({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.flag,
    this.id,
  });

  factory ProductStyle.fromRawJson(String str) => ProductStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductStyle.fromJson(Map<String, dynamic> json) => ProductStyle(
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

  ProductStyle copyWith({
    String? catStyleName,
    String? catStyleNumber,
    String? styleImage,
    bool? flag,
    String? id,
  }) =>
      ProductStyle(
        catStyleName: catStyleName ?? this.catStyleName,
        catStyleNumber: catStyleNumber ?? this.catStyleNumber,
        styleImage: styleImage ?? this.styleImage,
        flag: flag ?? this.flag,
        id: id ?? this.id,
      );
}
