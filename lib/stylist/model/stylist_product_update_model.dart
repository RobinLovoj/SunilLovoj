import 'dart:convert';

class StylistProductUpdateModel {
  List<ProductUpdateElement>? products;
  String? customerId;
  String? appointmentId;
  bool? isSelected;

  StylistProductUpdateModel({
    this.products,
    this.customerId,
    this.appointmentId,
    this.isSelected = true,
  });

  factory StylistProductUpdateModel.fromRawJson(String str) => StylistProductUpdateModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductUpdateModel.fromJson(Map<String, dynamic> json) => StylistProductUpdateModel(
        products: json["products"] == null
            ? []
            : List<ProductUpdateElement>.from(json["products"]!.map((x) => ProductUpdateElement.fromJson(x))),
        customerId: json["customer_id"],
        isSelected: json["is_selected"],
        appointmentId: json['appointment_id'],
      );

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "customer_id": customerId,
        "is_selected": isSelected,
        "appointment_id": appointmentId,
      };
}

class ProductUpdateElement {
  ProductUpdateItem? product;
  List<ProductUpdateItemStyle>? styles;
  int? quantity;

  ProductUpdateElement({
    this.product,
    this.styles,
    this.quantity = 1,
  });

  factory ProductUpdateElement.fromRawJson(String str) => ProductUpdateElement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductUpdateElement.fromJson(Map<String, dynamic> json) => ProductUpdateElement(
        product: json["product"] == null ? null : ProductUpdateItem.fromJson(json["product"]),
        styles: json["styles"] == null
            ? []
            : List<ProductUpdateItemStyle>.from(json["styles"]!.map((x) => ProductUpdateItemStyle.fromJson(x))),
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "quantity": quantity,
      };
}

class ProductUpdateItem {
  String? id;
  String? fabricId;
  double? price;
  String? category;
  String? gender;
  String? type;
  String? categoryId;
  String? fabricImage;
  String? customerOwnFabricImage;
  String? fabricQuantity;
  String? fabricName;
  String? fabricMaterial;
  String? quantityType;
  String? fabDashNumber;
  String? customNumber;
  String? unit;
  List<SProductImageUrl>? productImageUrl;
  bool? isLovojFabric;

  ProductUpdateItem({
    this.id,
    this.fabricId,
    this.price,
    this.category,
    this.gender,
    this.fabDashNumber,
    this.customNumber,
    this.fabricImage,
    this.customerOwnFabricImage,
    this.fabricMaterial,
    this.fabricName,
    this.quantityType,
    this.type = 'customize',
    this.categoryId,
    this.fabricQuantity,
    this.unit = 'mtr',
    this.productImageUrl = const [],
    this.isLovojFabric,
  });

  factory ProductUpdateItem.fromRawJson(String str) => ProductUpdateItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductUpdateItem.fromJson(Map<String, dynamic> json) => ProductUpdateItem(
        fabricId: json["fabric_id"],
        id: json["_id"],
        price: json["price"]?.toDouble(),
        category: json["category"],
        gender: json["gender"],
        fabDashNumber: json['fabDashNumber'],
        customNumber: json['customNumber'],
        fabricImage: json['fabricImage'],
        customerOwnFabricImage: json['customerOwnFabricImage'],
        fabricMaterial: json['fabricMaterial'],
        fabricName: json['fabricName'],
        type: json["type"],
        categoryId: json["category_id"],
        fabricQuantity: json["fabricQuantity"],
        quantityType: json['quantityType'],
        unit: json["unit"],
        productImageUrl: json["product_image_url"] == null
            ? []
            : List<SProductImageUrl>.from(json["product_image_url"]!.map((x) => SProductImageUrl.fromJson(x))),
        isLovojFabric: json["isLovojFabric"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "fabric_id": fabricId,
        "price": price,
        "category": category,
        "gender": gender,
        "fabDashNumber":fabDashNumber,
        "customNumber":customNumber,
        "fabricImage":fabricImage,
        "customerOwnFabricImage":customerOwnFabricImage,
        "fabricName":fabricName,
        "fabricMaterial":fabricMaterial,
        "type": type,
        "category_id": categoryId,
        "fabricQuantity": fabricQuantity,
        "quantityType":quantityType,
        "unit": unit,
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        if (isLovojFabric != null) "isLovojFabric": isLovojFabric,
      };
}

class SProductImageUrl {
  String? name;
  String? url;

  SProductImageUrl({
    this.name,
    this.url,
  });

  factory SProductImageUrl.fromRawJson(String str) => SProductImageUrl.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SProductImageUrl.fromJson(Map<String, dynamic> json) => SProductImageUrl(
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "url": url,
      };
}

class ProductUpdateItemStyle {
  String? type;
  String? name;
  String? image;

  ProductUpdateItemStyle({
    this.type,
    this.name,
    this.image,
  });

  factory ProductUpdateItemStyle.fromRawJson(String str) => ProductUpdateItemStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductUpdateItemStyle.fromJson(Map<String, dynamic> json) => ProductUpdateItemStyle(
        type: json["type"],
        name: json["name"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "name": name,
        "image": image,
      };
}
