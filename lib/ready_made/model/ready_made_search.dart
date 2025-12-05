import 'dart:convert';

class ReadyMadeSetupSearch {
  bool? success;
  String? message;
  int? totalCount;
  int? page;
  ShowingResults? showingResults;
  List<FoundProduct>? foundProducts;

  ReadyMadeSetupSearch({
    this.success,
    this.message,
    this.totalCount,
    this.page,
    this.showingResults,
    this.foundProducts,
  });

  factory ReadyMadeSetupSearch.fromRawJson(String str) =>
      ReadyMadeSetupSearch.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReadyMadeSetupSearch.fromJson(Map<String, dynamic> json) =>
      ReadyMadeSetupSearch(
        success: json["success"],
        message: json["message"],
        totalCount: json["totalCount"],
        page: json["page"],
        showingResults: json["showingResults"] == null
            ? null
            : ShowingResults.fromJson(json["showingResults"]),
        foundProducts: json["foundProducts"] == null
            ? []
            : List<FoundProduct>.from(
                json["foundProducts"]!.map((x) => FoundProduct.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "totalCount": totalCount,
        "page": page,
        "showingResults": showingResults?.toJson(),
        "foundProducts": foundProducts == null
            ? []
            : List<dynamic>.from(foundProducts!.map((x) => x.toJson())),
      };
}

class FoundProduct {
  String? id;
  String? storeId;
  String? gender;
  String? productName;
  String? qrCodeURL;
  String? productNumber;
  String? productPrice;
  List<String>? adminReadymadeProductImage;
  List<Size>? size;
  String? hsnSacCode;
  String? productDescription;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  FoundProduct({
    this.id,
    this.storeId,
    this.gender,
    this.productName,
    this.qrCodeURL,
    this.productNumber,
    this.productPrice,
    this.adminReadymadeProductImage,
    this.size,
    this.hsnSacCode,
    this.productDescription,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory FoundProduct.fromRawJson(String str) =>
      FoundProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FoundProduct.fromJson(Map<String, dynamic> json) => FoundProduct(
        id: json["_id"],
        storeId: json["storeId"],
        gender: json["gender"],
        productName: json["productName"],
        productNumber: json["productNumber"],
        qrCodeURL: json["qrCodeURL"],
        productPrice: json["productPrice"].toString(),
        adminReadymadeProductImage: json["AdminReadymadeProductImage"] == null
            ? []
            : List<String>.from(
                json["AdminReadymadeProductImage"]!.map((x) => x)),
        size: json["Size"] == null
            ? []
            : List<Size>.from(json["Size"]!.map((x) => Size.fromJson(x))),
        hsnSacCode: json["HSN_SAC_Code"],
        productDescription: json["Product_Description"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "storeId": storeId,
        "gender": gender,
        "productName": productName,
        "productNumber": productNumber,
        "productPrice": productPrice,
        "qrCodeURL": qrCodeURL,
        "AdminReadymadeProductImage": adminReadymadeProductImage == null
            ? []
            : List<dynamic>.from(adminReadymadeProductImage!.map((x) => x)),
        "Size": size == null
            ? []
            : List<dynamic>.from(size!.map((x) => x.toJson())),
        "HSN_SAC_Code": hsnSacCode,
        "Product_Description": productDescription,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Size {
  int? xxxl;
  int? xxl;
  int? xl;
  int? l;
  int? m;
  int? s;
  int? xs;
  String? id;

  Size({
    this.xxxl,
    this.xxl,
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
        xxxl: json["xxxl"],
        xxl: json["xxl"],
        xl: json["xl"],
        l: json["l"],
        m: json["m"],
        s: json["s"],
        xs: json["xs"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "xxxl": xxxl,
        "xxl": xxl,
        "xl": xl,
        "l": l,
        "m": m,
        "s": s,
        "xs": xs,
        "_id": id,
      };
}

class ShowingResults {
  int? from;
  int? to;

  ShowingResults({
    this.from,
    this.to,
  });

  factory ShowingResults.fromRawJson(String str) =>
      ShowingResults.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ShowingResults.fromJson(Map<String, dynamic> json) => ShowingResults(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
