import 'dart:convert';

class QuickOrderSetupSubProductAddResponse {
  String? message;
  Data? data;

  QuickOrderSetupSubProductAddResponse({
    this.message,
    this.data,
  });

  factory QuickOrderSetupSubProductAddResponse.fromRawJson(String str) =>
      QuickOrderSetupSubProductAddResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory QuickOrderSetupSubProductAddResponse.fromJson(
          Map<String, dynamic> json) =>
      QuickOrderSetupSubProductAddResponse(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? product;
  String? category;
  String? subcategory;
  List<SubProductStyle>? styles;
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Data({
    this.product,
    this.category,
    this.subcategory,
    this.styles,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        product: json["product"],
        category: json["category"],
        subcategory: json["subcategory"],
        styles: json["styles"] == null
            ? []
            : List<SubProductStyle>.from(
                json["styles"]!.map((x) => SubProductStyle.fromJson(x))),
        id: json["_id"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "product": product,
        "category": category,
        "subcategory": subcategory,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "_id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class SubProductStyle {
  String? catStyleName;
  String? catStyleNumber;
  String? styleImage;
  bool? flag;
  List<dynamic>? storesIdentities;
  String? storeId;
  String? id;

  SubProductStyle({
    this.catStyleName,
    this.catStyleNumber,
    this.styleImage,
    this.flag,
    this.storesIdentities,
    this.storeId,
    this.id,
  });

  factory SubProductStyle.fromRawJson(String str) =>
      SubProductStyle.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubProductStyle.fromJson(Map<String, dynamic> json) =>
      SubProductStyle(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        styleImage: json["styleImage"],
        flag: json["flag"],
        storesIdentities: json["storesIdentities"] == null
            ? []
            : List<dynamic>.from(json["storesIdentities"]!.map((x) => x)),
        storeId: json["storeId"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "styleImage": styleImage,
        "flag": flag,
        "storesIdentities": storesIdentities == null
            ? []
            : List<dynamic>.from(storesIdentities!.map((x) => x)),
        "storeId": storeId,
        "_id": id,
      };
}
