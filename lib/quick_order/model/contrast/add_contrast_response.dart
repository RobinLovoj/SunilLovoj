import 'dart:convert';

class QuickOrderAddContrastResponse {
  String? message;
  bool? updated;
  bool? newCustomerContrast;
  ExistingCustomerContrast? existingCustomerContrast;

  QuickOrderAddContrastResponse({
    this.message,
    this.updated,
    this.newCustomerContrast,
    this.existingCustomerContrast,
  });

  factory QuickOrderAddContrastResponse.fromRawJson(String str) =>
      QuickOrderAddContrastResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderAddContrastResponse.fromJson(Map<String, dynamic> json) =>
      QuickOrderAddContrastResponse(
        message: json["message"],
        updated: json["updated"],
        newCustomerContrast: json["newCustomerContrast"],
        existingCustomerContrast: json["existingCustomerContrast"] == null
            ? json["savedCustomerContrast"] == null
                ? null
                : ExistingCustomerContrast.fromJson(
                    json["savedCustomerContrast"])
            : ExistingCustomerContrast.fromJson(
                json["existingCustomerContrast"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "updated": updated,
        "newCustomerContrast": newCustomerContrast,
        "existingCustomerContrast": existingCustomerContrast?.toJson(),
        "savedCustomerContrast": existingCustomerContrast?.toJson(),
      };
}

class ExistingCustomerContrast {
  String? id;
  String? storeId;
  String? customerId;
  List<Product>? products;
  DateTime? timestamps;
  int? v;

  ExistingCustomerContrast({
    this.id,
    this.storeId,
    this.customerId,
    this.products,
    this.timestamps,
    this.v,
  });

  factory ExistingCustomerContrast.fromRawJson(String str) =>
      ExistingCustomerContrast.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ExistingCustomerContrast.fromJson(Map<String, dynamic> json) =>
      ExistingCustomerContrast(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
        timestamps: json["timestamps"] == null
            ? null
            : DateTime.parse(json["timestamps"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "timestamps": timestamps?.toIso8601String(),
        "__v": v,
      };
}

class Product {
  String? productId;
  String? name;
  List<Category>? categories;
  String? defaultButton;
  String? customButton;
  bool? defaultButtonContrast;
  bool? allContrast;
  bool? onlyCuffsContrast;
  String? buttonHoles;
  String? buttonThreads;
  String? embroideryText;
  String? embroideryFonts;
  String? embroideryThreadColor;
  String? embroideryThreadPosition;
  String? id;

  Product({
    this.productId,
    this.name,
    this.categories,
    this.defaultButton,
    this.customButton,
    this.defaultButtonContrast,
    this.allContrast,
    this.onlyCuffsContrast,
    this.buttonHoles,
    this.buttonThreads,
    this.embroideryText,
    this.embroideryFonts,
    this.embroideryThreadColor,
    this.embroideryThreadPosition,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<Category>.from(
                json["categories"]!.map((x) => Category.fromJson(x))),
        defaultButton: json["DefaultButton"]== null ? null : json["DefaultButton"].toString(),
        customButton: json["customButton"],
        defaultButtonContrast: json["DefaultButtonContrast"],
        allContrast: json["AllContrast"],
        onlyCuffsContrast: json["OnlyCuffsContrast"],
        buttonHoles: json["buttonHoles"],
        buttonThreads: json["buttonThreads"],
        embroideryText: json["embroideryText"],
        embroideryFonts: json["embroideryFonts"],
        embroideryThreadColor: json["embroideryThreadColor"],
        embroideryThreadPosition: json["embroideryThreadPosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "productId": productId,
        "name": name,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "DefaultButton": defaultButton,
        "customButton": customButton,
        "DefaultButtonContrast": defaultButtonContrast,
        "AllContrast": allContrast,
        "OnlyCuffsContrast": onlyCuffsContrast,
        "buttonHoles": buttonHoles,
        "buttonThreads": buttonThreads,
        "embroideryText": embroideryText,
        "embroideryFonts": embroideryFonts,
        "embroideryThreadColor": embroideryThreadColor,
        "embroideryThreadPosition": embroideryThreadPosition,
        "_id": id,
      };
}

class Category {
  String? name;
  List<Style>? styles;
  String? id;

  Category({
    this.name,
    this.styles,
    this.id,
  });

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        styles: json["styles"] == null
            ? []
            : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
      };
}

class Style {
  String? styleName;
  String? styleImage;
  String? styleFabricImage;
  String? stylePosition;
  String? id;

  Style({
    this.styleName,
    this.styleImage,
    this.styleFabricImage,
    this.stylePosition,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        styleFabricImage: json["styleFabricImage"],
        stylePosition: json["stylePosition"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleImage": styleImage,
        "styleFabricImage": styleFabricImage,
        "stylePosition": stylePosition,
        "_id": id,
      };
}
