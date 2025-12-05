import 'dart:convert';

class CustomerProducts {
  String? id;
  String? storeId;
  String? customerId;
  String? orderNumber;
  List<Product>? product;
  DateTime? timestamps;

  CustomerProducts({
    this.id,
    this.storeId,
    this.customerId,
    this.orderNumber,
    this.product,
    this.timestamps,
  });

  factory CustomerProducts.fromRawJson(String str) =>
      CustomerProducts.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerProducts.fromJson(Map<String, dynamic> json) =>
      CustomerProducts(
        id: json["_id"],
        storeId: json["storeId"],
        customerId: json["customerId"],
        orderNumber: json["orderNumber"] == null ? null : json["orderNumber"].toString(),
        product: json["product"] == null
            ? []
            : List<Product>.from(
                json["product"]!.map((x) => Product.fromJson(x))),
        timestamps: json["timestamps"] == null
            ? null
            : DateTime.parse(json["timestamps"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "customerId": customerId,
        "orderNumber": orderNumber,
        "product": product == null
            ? []
            : List<dynamic>.from(product!.map((x) => x.toJson())),
        "timestamps": timestamps?.toIso8601String(),
      };
}

class Product {
  String? name;
  List<Category>? categories;
  String? fabricImage;
  dynamic customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuantity;
  String? quantityType;
  String? id;

  Product({
    this.name,
    this.categories,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.id,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        name: json["name"],
        categories: json["categories"] == null
            ? []
            : List<Category>.from(
                json["categories"]!.map((x) => Category.fromJson(x))),
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"].toString(),
        quantityType: json["quantityType"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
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
  String? styleType;
  String? styleImage;
  String? id;

  Style({
    this.styleName,
    this.styleType,
    this.styleImage,
    this.id,
  });

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        styleName: json["styleName"],
        styleType: json["styleType"],
        styleImage: json["styleImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleType": styleType,
        "styleImage": styleImage,
        "_id": id,
      };
}
