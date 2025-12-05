import 'dart:convert';

class StylistProductAddedResponseModel {
  String? message;
  List<ProductRespnseDatum>? data;

  StylistProductAddedResponseModel({
    this.data,
    this.message,
  });

  factory StylistProductAddedResponseModel.fromRawJson(String str) =>
      StylistProductAddedResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory StylistProductAddedResponseModel.fromJson(Map<String, dynamic> json) => StylistProductAddedResponseModel(
        message: json['message'],
        data: json["data"] == null
            ? []
            : List<ProductRespnseDatum>.from(json["data"]!.map((x) => ProductRespnseDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ProductRespnseDatum {
  List<ProductRespnseStyle>? styles;
  String? productId;

  ProductRespnseDatum({
    this.styles,
    this.productId,
  });

  factory ProductRespnseDatum.fromRawJson(String str) => ProductRespnseDatum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductRespnseDatum.fromJson(Map<String, dynamic> json) => ProductRespnseDatum(
        styles: json["styles"] == null
            ? []
            : List<ProductRespnseStyle>.from(json["styles"]!.map((x) => ProductRespnseStyle.fromJson(x))),
        productId: json["productId"],
      );

  Map<String, dynamic> toJson() => {
        "styles": styles == null ? [] : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "productId": productId,
      };
}

class ProductRespnseStyle {
  String? type;
  String? name;
  String? image;
  String? productId;
  String? id;

  ProductRespnseStyle({
    this.type,
    this.name,
    this.image,
    this.productId,
    this.id,
  });

  factory ProductRespnseStyle.fromRawJson(String str) => ProductRespnseStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductRespnseStyle.fromJson(Map<String, dynamic> json) => ProductRespnseStyle(
        type: json["type"],
        name: json["name"],
        image: json["image"],
        productId: json["product_id"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "name": name,
        "image": image,
        "product_id": productId,
        "_id": id,
      };
}
