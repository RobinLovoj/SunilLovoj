import 'dart:convert';

class ReadyMadeSetupAddResponse {
  bool? success;
  String? message;
  SavedProduct? savedProduct;

  ReadyMadeSetupAddResponse({
    this.success,
    this.message,
    this.savedProduct,
  });

  factory ReadyMadeSetupAddResponse.fromRawJson(String str) => ReadyMadeSetupAddResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeSetupAddResponse.fromJson(Map<String, dynamic> json) => ReadyMadeSetupAddResponse(
        success: json["success"],
        message: json["message"],
        savedProduct: json["savedProduct"] == null ? null : SavedProduct.fromJson(json["savedProduct"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "savedProduct": savedProduct?.toJson(),
      };
}

class SavedProduct {
  String? gender;
  String? productName;
  String? qrCodeURL;
  List<String>? readymadeProductImage;
  List<Size>? size;
  String? hsnSacCode;
  String? productDescription;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;

  SavedProduct({
    this.gender,
    this.productName,
    this.qrCodeURL,
    this.readymadeProductImage,
    this.size,
    this.hsnSacCode,
    this.productDescription,
    this.id,
    this.createdAt,
    this.updatedAt,
  });

  factory SavedProduct.fromRawJson(String str) => SavedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedProduct.fromJson(Map<String, dynamic> json) => SavedProduct(
        gender: json["gender"],
        productName: json["productName"],
        qrCodeURL: json["qrCodeURL"],
        readymadeProductImage: json["ReadymadeProductImage"] == null
            ? []
            : List<String>.from(json["ReadymadeProductImage"]!.map((x) => x)),
        size: json["Size"] == null ? [] : List<Size>.from(json["Size"]!.map((x) => Size.fromJson(x))),
        hsnSacCode: json["HSN_SAC_Code"],
        productDescription: json["Product_Description"],
        id: json["_id"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "gender": gender,
        "productName": productName,
        "qrCodeURL": qrCodeURL,
        "ReadymadeProductImage":
            readymadeProductImage == null ? [] : List<dynamic>.from(readymadeProductImage!.map((x) => x)),
        "Size": size == null ? [] : List<dynamic>.from(size!.map((x) => x.toJson())),
        "HSN_SAC_Code": hsnSacCode,
        "Product_Description": productDescription,
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class Size {
  int? xxl;
  int? xxxl;
  int? xl;
  int? l;
  int? m;
  int? xs;
  String? id;

  Size({
    this.xxl,
    this.xxxl,
    this.xl,
    this.l,
    this.m,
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
        xs: json["xs"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxl": xxl,
        "xxxl": xxxl,
        "xl": xl,
        "l": l,
        "m": m,
        "xs": xs,
        "_id": id,
      };
}
