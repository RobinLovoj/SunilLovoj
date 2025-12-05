import 'dart:convert';

class StylistProductAddModel {
  List<ProductElement>? products;
  String? appointmentId;
  String? customerId;
  bool? isSelected;

  StylistProductAddModel({
    this.products,
    this.customerId,
    this.appointmentId,
    this.isSelected = true,
  });

  factory StylistProductAddModel.fromRawJson(String str) => StylistProductAddModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductAddModel.fromJson(Map<String, dynamic> json) => StylistProductAddModel(
      products: json["products"] == null
          ? []
          : List<ProductElement>.from(json["products"]!.map((x) => ProductElement.fromJson(x))),
      customerId: json["customer_id"],
      isSelected: json["is_selected"],
      appointmentId: json['appointment_id']);

  Map<String, dynamic> toJson() => {
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "customer_id": customerId,
        "is_selected": isSelected,
        "appointment_id": appointmentId,
      };
}

class ProductElement {
  ProductItem? product;
  List<ProductItemStyle>? styles;
  int? quantity;

  ProductElement({
    this.product,
    this.styles,
    this.quantity = 1,
  });

  factory ProductElement.fromRawJson(String str) => ProductElement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductElement.fromJson(Map<String, dynamic> json) => ProductElement(
        product: json["product"] == null ? null : ProductItem.fromJson(json["product"]),
        styles: json["styles"] == null
            ? []
            : List<ProductItemStyle>.from(json["styles"]!.map((x) => ProductItemStyle.fromJson(x))),
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "quantity": quantity,
      };
}

class ProductItem {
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
  List<ProductImageUrl>? productImageUrl;
  bool? isLovojFabric;

  ProductItem({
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

  factory ProductItem.fromRawJson(String str) => ProductItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
        fabricId: json["fabric_id"],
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
            : List<ProductImageUrl>.from(json["product_image_url"]!.map((x) => ProductImageUrl.fromJson(x))),
        isLovojFabric: json["isLovojFabric"],
      );

  Map<String, dynamic> toJson() => {
        "fabric_id": fabricId,
        "price": price,
        "category": category,
        "gender": gender,
        "fabDashNumber": fabDashNumber,
        "customNumber": customNumber,
        "fabricImage": fabricImage,
        "customerOwnFabricImage": customerOwnFabricImage,
        "fabricName": fabricName,
        "fabricMaterial": fabricMaterial,
        "type": type,
        "category_id": categoryId,
        "fabricQuantity": fabricQuantity,
        "quantityType": quantityType,
        "unit": unit,
        "product_image_url": productImageUrl == null ? [] : List<dynamic>.from(productImageUrl!.map((x) => x.toJson())),
        if (isLovojFabric != null) "isLovojFabric": isLovojFabric,
      };
}

class ProductImageUrl {
  String? name;
  String? url;

  ProductImageUrl({
    this.name,
    this.url,
  });

  factory ProductImageUrl.fromRawJson(String str) => ProductImageUrl.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductImageUrl.fromJson(Map<String, dynamic> json) => ProductImageUrl(
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "url": url,
      };
}

class ProductItemStyle {
  String? type;
  String? name;
  String? image;

  ProductItemStyle({
    this.type,
    this.name,
    this.image,
  });

  factory ProductItemStyle.fromRawJson(String str) => ProductItemStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductItemStyle.fromJson(Map<String, dynamic> json) => ProductItemStyle(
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
