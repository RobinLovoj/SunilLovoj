import 'dart:convert';

class SubStylesModel {
  bool? success;
  String? message;
  SubProduct? subProduct;

  SubStylesModel({
    this.success,
    this.message,
    this.subProduct,
  });

  SubStylesModel copyWith({
    bool? success,
    String? message,
    SubProduct? subProduct,
  }) =>
      SubStylesModel(
        success: success ?? this.success,
        message: message ?? this.message,
        subProduct: subProduct ?? this.subProduct,
      );

  factory SubStylesModel.fromRawJson(String str) =>
      SubStylesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubStylesModel.fromJson(Map<String, dynamic> json) => SubStylesModel(
        success: json["success"],
        message: json["message"],
        subProduct: json["subProduct"] == null
            ? null
            : SubProduct.fromJson(json["subProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "subProduct": subProduct?.toJson(),
      };
}

class SubProduct {
  String? id;
  String? product;
  String? category;
  String? subcategory;
  List<ProductSubStyle>? styles;
  DateTime? createdAt;
  DateTime? updatedAt;

  SubProduct({
    this.id,
    this.product,
    this.category,
    this.subcategory,
    this.styles,
    this.createdAt,
    this.updatedAt,
  });

  SubProduct copyWith({
    String? id,
    String? product,
    String? category,
    String? subcategory,
    List<ProductSubStyle>? styles,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      SubProduct(
        id: id ?? this.id,
        product: product ?? this.product,
        category: category ?? this.category,
        subcategory: subcategory ?? this.subcategory,
        styles: styles ?? this.styles,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory SubProduct.fromRawJson(String str) =>
      SubProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubProduct.fromJson(Map<String, dynamic> json) => SubProduct(
        id: json["_id"],
        product: json["product"],
        category: json["category"],
        subcategory: json["subcategory"],
        styles: json["styles"] == null
            ? []
            : List<ProductSubStyle>.from(
                json["styles"]!.map((x) => ProductSubStyle.fromJson(x))),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "product": product,
        "category": category,
        "subcategory": subcategory,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class ProductSubStyle {
  String? catStyleName;
  String? catStyleNumber;
  bool? flag;
  List<dynamic>? storesIdentities;
  String? id;
  String? styleImage;

  ProductSubStyle({
    this.catStyleName,
    this.catStyleNumber,
    this.flag,
    this.storesIdentities,
    this.id,
    this.styleImage,
  });

  ProductSubStyle copyWith({
    String? catStyleName,
    String? catStyleNumber,
    bool? flag,
    List<dynamic>? storesIdentities,
    String? id,
    String? styleImage,
  }) =>
      ProductSubStyle(
        catStyleName: catStyleName ?? this.catStyleName,
        catStyleNumber: catStyleNumber ?? this.catStyleNumber,
        flag: flag ?? this.flag,
        storesIdentities: storesIdentities ?? this.storesIdentities,
        id: id ?? this.id,
        styleImage: styleImage ?? this.styleImage,
      );

  factory ProductSubStyle.fromRawJson(String str) =>
      ProductSubStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductSubStyle.fromJson(Map<String, dynamic> json) =>
      ProductSubStyle(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        flag: json["flag"],
        storesIdentities: json["storesIdentities"] == null
            ? []
            : List<dynamic>.from(json["storesIdentities"]!.map((x) => x)),
        id: json["_id"],
        styleImage: json["styleImage"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "flag": flag,
        "storesIdentities": storesIdentities == null
            ? []
            : List<dynamic>.from(storesIdentities!.map((x) => x)),
        "_id": id,
        "styleImage": styleImage,
      };
}
