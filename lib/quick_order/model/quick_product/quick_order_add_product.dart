import 'dart:convert';

class QuickOrderProductAddModel {
  String? customerId;
  List<AddProduct>? product;

  QuickOrderProductAddModel({
    this.customerId,
    this.product,
  });

  factory QuickOrderProductAddModel.fromRawJson(String str) => QuickOrderProductAddModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderProductAddModel.fromJson(Map<String, dynamic> json) => QuickOrderProductAddModel(
        customerId: json["customerId"],
        product:
            json["product"] == null ? [] : List<AddProduct>.from(json["product"]!.map((x) => AddProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
      };
}

class AddProduct {
  String? fabricImage;
  String? fabricName;
  String? fabricMaterial;
  String? fabricQuantity;
  String? quantityType;
  String? fabDashNumber;
  String? customerOwnFabricImage;
  String? name;
  String? productNumber;
  String? gender;
  List<AddCategory>? categories;
  bool? isLovojFabric;

  AddProduct({
    this.fabricImage,
    this.fabricName,
    this.fabricMaterial,
    this.fabricQuantity,
    this.quantityType,
    this.fabDashNumber,
    this.customerOwnFabricImage,
    this.name,
    this.productNumber,
    this.gender,
    this.categories,
    this.isLovojFabric,
  });

  factory AddProduct.fromRawJson(String str) => AddProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddProduct.fromJson(Map<String, dynamic> json) => AddProduct(
        fabricImage: json["fabricImage"],
        fabricName: json["fabricName"],
        fabricMaterial: json["fabricMaterial"],
        fabricQuantity: json["fabricQuantity"],
        quantityType: json["quantityType"],
        fabDashNumber: json["fabDashNumber"],
        customerOwnFabricImage: json["customerOwnFabricImage"],
        name: json["name"],
        gender: json['gender'],
        productNumber: json["productNumber"],
        categories: json["categories"] == null
            ? []
            : List<AddCategory>.from(json["categories"]!.map((x) => AddCategory.fromJson(x))),
        isLovojFabric: json["isLovojFabric"],
      );

  Map<String, dynamic> toJson() => {
        "fabricImage": fabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "fabDashNumber": fabDashNumber,
        "customerOwnFabricImage": customerOwnFabricImage,
        "name": name,
        "gender": gender,
        "productNumber": productNumber,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        if (isLovojFabric != null) "isLovojFabric": isLovojFabric,
      };
}

class AddCategory {
  String? name;
  List<AddStyle>? styles;

  AddCategory({
    this.name,
    this.styles,
  });

  factory AddCategory.fromRawJson(String str) => AddCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddCategory.fromJson(Map<String, dynamic> json) => AddCategory(
        name: json["name"],
        styles: json["styles"] == null ? [] : List<AddStyle>.from(json["styles"]!.map((x) => AddStyle.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
      };
}

class AddStyle {
  String? styleName;
  String? styleType;
  String? styleImage;

  AddStyle({
    this.styleName,
    this.styleType,
    this.styleImage,
  });

  factory AddStyle.fromRawJson(String str) => AddStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddStyle.fromJson(Map<String, dynamic> json) => AddStyle(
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
