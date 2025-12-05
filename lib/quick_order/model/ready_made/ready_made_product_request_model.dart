import 'dart:convert';

class ReadyMadeProductRequestModel {
  String? customerId;
  List<ReadyMadeSaveProduct>? products;

  ReadyMadeProductRequestModel({
    this.customerId,
    this.products,
  });

  factory ReadyMadeProductRequestModel.fromRawJson(String str) =>
      ReadyMadeProductRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeProductRequestModel.fromJson(Map<String, dynamic> json) =>
      ReadyMadeProductRequestModel(
        customerId: json["customerId"],
        products: json["products"] == null
            ? []
            : List<ReadyMadeSaveProduct>.from(
                json["products"]!.map((x) => ReadyMadeSaveProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerId": customerId,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class ReadyMadeSaveProduct {
  String? id;
  String? gender;
  String? productName;
  String? productImage;
  String? productNumber;
  String? productPrice;
  ReadyMadeSize? size;

  ReadyMadeSaveProduct({
    this.id,
    this.gender,
    this.productName,
    this.productImage,
    this.productNumber,
    this.productPrice,
    this.size,
  });

  factory ReadyMadeSaveProduct.fromRawJson(String str) =>
      ReadyMadeSaveProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeSaveProduct.fromJson(Map<String, dynamic> json) =>
      ReadyMadeSaveProduct(
        id: json["id"],
        gender: json["gender"],
        productName: json["productName"],
        productImage: json["ReadymadeProductImage"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"]?.toDouble(),
        size:
            json["Size"] == null ? null : ReadyMadeSize.fromJson(json["Size"]),
      );

  Map<String, dynamic> toJson() => {
         "id": id,
        "gender": gender,
        "productName": productName,
        "ReadymadeProductImage": productImage,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "Size": size?.toJson(),
      };
}

class ReadyMadeSize {
  String key;
  int value;

  ReadyMadeSize({
    required this.key,
    required this.value,
  });

  factory ReadyMadeSize.fromRawJson(String str) =>
      ReadyMadeSize.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeSize.fromJson(Map<String, dynamic> json) => ReadyMadeSize(
        key: json["key"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "value": value,
      };
}
