import 'dart:convert';

class ReadyMadeDeleteResponseModel {
  final bool? status;
  final String? message;
  final List<UpdatedProduct>? updatedProducts;

  ReadyMadeDeleteResponseModel({
    this.status,
    this.message,
    this.updatedProducts,
  });

  factory ReadyMadeDeleteResponseModel.fromRawJson(String str) =>
      ReadyMadeDeleteResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeDeleteResponseModel.fromJson(Map<String, dynamic> json) => ReadyMadeDeleteResponseModel(
        status: json["status"],
        message: json["message"],
        updatedProducts: json["updatedProducts"] == null
            ? []
            : List<UpdatedProduct>.from(json["updatedProducts"]!.map((x) => UpdatedProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "updatedProducts": updatedProducts == null ? [] : List<dynamic>.from(updatedProducts!.map((x) => x.toJson())),
      };
}

class UpdatedProduct {
  final String? gender;
  final String? productName;
  final String? productNumber;
  final String? productPrice;
  final String? readymadeProductImage;
  final Size? size;
  final String? id;

  UpdatedProduct({
    this.gender,
    this.productName,
    this.productNumber,
    this.productPrice,
    this.readymadeProductImage,
    this.size,
    this.id,
  });

  factory UpdatedProduct.fromRawJson(String str) => UpdatedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpdatedProduct.fromJson(Map<String, dynamic> json) => UpdatedProduct(
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        productPrice: json["productPrice"] == null ? null : json['productPrice'].toString(),
        readymadeProductImage: json["ReadymadeProductImage"],
        size: json["Size"] == null ? null : Size.fromJson(json["Size"]),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "ReadymadeProductImage": readymadeProductImage,
        "Size": size?.toJson(),
        "_id": id,
      };
}

class Size {
  final int? xxl;
  final String? id;

  Size({
    this.xxl,
    this.id,
  });

  factory Size.fromRawJson(String str) => Size.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Size.fromJson(Map<String, dynamic> json) => Size(
        xxl: json["xxl"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "_id": id,
      };
}
