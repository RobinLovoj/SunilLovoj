import 'dart:convert';

class QuickOrderProductUpdate {
  String? storeId;
  String? customerId;
  List<UpdatedProduct>? productData;

  QuickOrderProductUpdate({
    this.storeId,
    this.customerId,
    this.productData,
  });

  factory QuickOrderProductUpdate.fromRawJson(String str) => QuickOrderProductUpdate.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderProductUpdate.fromJson(Map<String, dynamic> json) => QuickOrderProductUpdate(
        storeId: json["storeId"],
        customerId: json["customerId"],
        productData: json["productData"] == null
            ? []
            : List<UpdatedProduct>.from(json["productData"]!.map((x) => UpdatedProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "storeId": storeId,
        "customerId": customerId,
        "productData": productData == null ? [] : List<dynamic>.from(productData!.map((x) => x.toJson())),
      };
}

class UpdatedProduct {
  String? id;
  String? name;
  String? fabricImage;
  String? customerOwnFabricImage;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? customNumber;
  String? gender;
  List<ProductUpdateCategory>? categories;

  UpdatedProduct({
    this.id,
    this.name,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.customNumber,
    this.categories,
    this.gender,
  });

  factory UpdatedProduct.fromRawJson(String str) => UpdatedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedProduct.fromJson(Map<String, dynamic> json) => UpdatedProduct(
        id: json['_id'],
        name: json["name"],
        fabricImage: json["fabricImage"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"],
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        customNumber: json["customNumber"],
        gender:json['gender'],
        categories: json["categories"] == null
            ? []
            : List<ProductUpdateCategory>.from(json["categories"]!.map((x) => ProductUpdateCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "customNumber": customNumber,
        "gender":gender,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
      };
}

class ProductUpdateCategory {
  String? name;
  List<UpdatedStyle>? styles;

  ProductUpdateCategory({
    this.name,
    this.styles,
  });

  factory ProductUpdateCategory.fromRawJson(String str) => ProductUpdateCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductUpdateCategory.fromJson(Map<String, dynamic> json) => ProductUpdateCategory(
        name: json["name"],
        styles:
            json["styles"] == null ? [] : List<UpdatedStyle>.from(json["styles"]!.map((x) => UpdatedStyle.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
      };
}

class UpdatedStyle {
  String? styleName;
  String? styleType;
  String? styleImage;

  UpdatedStyle({
    this.styleName,
    this.styleType,
    this.styleImage,
  });

  factory UpdatedStyle.fromRawJson(String str) => UpdatedStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedStyle.fromJson(Map<String, dynamic> json) => UpdatedStyle(
        styleName: json["styleName"],
        styleType: json["styleType"],
        styleImage: json["styleImage"],
      );

  Map<String, dynamic> toJson() => {
        "styleName": styleName,
        "styleType": styleType,
        "styleImage": styleImage,
      };
}
