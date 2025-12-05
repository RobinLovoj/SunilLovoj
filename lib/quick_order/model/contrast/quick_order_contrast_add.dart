import 'dart:convert';

class QuickOrderContrastAdd {
  String? storeId;
  String? customerId;

  List<Product>? products;

  QuickOrderContrastAdd({
    this.storeId,
    this.customerId,
    this.products,
  });

  factory QuickOrderContrastAdd.fromRawJson(String str) =>
      QuickOrderContrastAdd.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderContrastAdd.fromJson(Map<String, dynamic> json) =>
      QuickOrderContrastAdd(
        storeId: json["storeId"],
        customerId: json["customerId"],
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  String? productId;
  String? name;
  List<ProductCategory>? categories;
  String? defaultButton;
  String? customButton;
  String? defaultButtonContrast;
  String? allContrast;
  String? onlyCuffsContrast;
  String? buttonHoles;
  String? buttonThreads;
  String? embroideryText;
  String? embroideryFonts;
  String? embroideryThreadColor;
  String? embroideryThreadPosition;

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
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productId: json["productId"],
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<ProductCategory>.from(
                json["categories"]!.map((x) => ProductCategory.fromJson(x))),
        defaultButton: json["DefaultButton"],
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
      };
}

class ProductCategory {
  String? name;
  List<Style>? styles;

  ProductCategory({
    this.name,
    this.styles,
  });

  factory ProductCategory.fromRawJson(String str) =>
      ProductCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        name: json["name"],
        styles: json["styles"] == null
            ? []
            : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
      };
}

class Style {
  String? styleName;
  String? styleImage;
  String? styleFabricImage;
  String? stylePostion;
  String? postionImage;

  Style({
    this.styleName,
    this.styleImage,
    this.styleFabricImage,
    this.postionImage,
    this.stylePostion,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        styleName: json["styleName"],
        styleImage: json["styleImage"],
        styleFabricImage: json["styleFabricImage"],
        stylePostion: json['stylePosition'],
        postionImage: json['styleImage'],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleImage": styleImage,
        "styleFabricImage": styleFabricImage,
        "stylePosition": stylePostion,
      };
}
