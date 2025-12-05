// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ReadyMadeSetupGallary {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResult? showingResult;
  List<ReadymadeProduct>? readymadeProducts;

  ReadyMadeSetupGallary({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResult,
    this.readymadeProducts,
  });

  factory ReadyMadeSetupGallary.fromRawJson(String str) => ReadyMadeSetupGallary.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeSetupGallary.fromJson(Map<String, dynamic> json) => ReadyMadeSetupGallary(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        showingResult: json["showingResult"] == null ? null : ShowingResult.fromJson(json["showingResult"]),
        page: json["page"],
        readymadeProducts: json["foundProducts"] == null ? [] : List<ReadymadeProduct>.from(json["foundProducts"]!.map((x) => ReadymadeProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "showingResult": showingResult?.toJson(),
        "page": page,
        "foundProducts": readymadeProducts == null ? [] : List<dynamic>.from(readymadeProducts!.map((x) => x.toJson())),
      };
}

class ShowingResult {
  int? from;
  int? to;

  ShowingResult({
    this.from,
    this.to,
  });

  factory ShowingResult.fromRawJson(String str) => ShowingResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResult.fromJson(Map<String, dynamic> json) => ShowingResult(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}

class ReadymadeProduct {
  String? id;
  String? gender;
  String? productName;
  String? qrCodeURL;
  List<String>? readymadeProductImage;
  List<Size>? size;
  String? hsnSacCode;
  String? productNumber;
  String? productDescription;
  String? productPrice;
  String? productDiscount;
  List<String>? productColor;
  String? productType;
  String? fabricUse;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  ReadymadeProduct({
    this.id,
    this.gender,
    this.productName,
    this.qrCodeURL,
    this.readymadeProductImage,
    this.productPrice,
    this.size,
    this.productNumber,
    this.hsnSacCode,
    this.productDescription,
    this.createdAt,
    this.productDiscount,
    this.productColor,
    this.productType,
    this.fabricUse,
    this.updatedAt,
    this.v,
  });

  factory ReadymadeProduct.fromRawJson(String str) => ReadymadeProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadymadeProduct.fromJson(Map<String, dynamic> json) => ReadymadeProduct(
        id: json["_id"],
        gender: json["gender"],
        productName: json["productName"],
        qrCodeURL: json["qrCodeURL"],
        productPrice: json["productPrice"].toString(),
        productNumber: json["productNumber"],
        readymadeProductImage: json["AdminReadymadeProductImage"] == null ? [] : List<String>.from(json["AdminReadymadeProductImage"]!.map((x) => x)),
        size: json["Size"] == null ? [] : List<Size>.from(json["Size"]!.map((x) => Size.fromJson(x))),
        hsnSacCode: json["HSN_SAC_Code"],
        productDescription: json["Product_Description"],
        productColor: json["productColor"] == null ? [] : List<String>.from(json["productColor"]!.map((x) => x)),
        productType: json["productType"],
        fabricUse: json["fabricUse"],
        productDiscount: json["productDiscount"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "gender": gender,
        "productName": productName,
        "qrCodeURL": qrCodeURL,
        "productPrice": productPrice,
        "productNumber": productNumber,
        "AdminReadymadeProductImage": readymadeProductImage == null ? [] : List<dynamic>.from(readymadeProductImage!.map((x) => x)),
        "Size": size == null ? [] : List<dynamic>.from(size!.map((x) => x.toJson())),
        "HSN_SAC_Code": hsnSacCode,
        "Product_Description": productDescription,
        "productColor": productColor == null ? [] : List<dynamic>.from(productColor!.map((e) => e)),
        "productType": productType,
        "fabricUse": fabricUse,
        "productDiscount": productDiscount,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Size {
  int? xxl;
  int? xxxl;
  int? xl;
  int? l;
  int? m;
  int? xs;
  int? s;
  String? id;

  Size({
    this.xxl,
    this.xxxl,
    this.xl,
    this.l,
    this.m,
    this.s,
    this.xs,
    this.id,
  });

  factory Size.fromRawJson(String str) => Size.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Size.fromJson(Map<String, dynamic> json) => Size(
        xxl: json["xxl"],
        xxxl: json["xxxl"],
        xl: json["xl"],
        l: json["l"],
        m: json["m"],
        s: json["s"],
        xs: json["xs"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "xxxl": xxxl,
        "xl": xl,
        "l": l,
        "m": m,
        "s": s,
        "xs": xs,
        "_id": id,
      };
}
