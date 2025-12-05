import 'dart:convert';

class SubProductSearchResult {
  String? message;
  List<Datum>? data;

  SubProductSearchResult({
    this.message,
    this.data,
  });

  SubProductSearchResult copyWith({
    String? message,
    List<Datum>? data,
  }) =>
      SubProductSearchResult(
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory SubProductSearchResult.fromRawJson(String str) =>
      SubProductSearchResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubProductSearchResult.fromJson(Map<String, dynamic> json) =>
      SubProductSearchResult(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  String? id;
  String? product;
  String? category;
  String? subcategory;
  List<Style>? styles;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Datum({
    this.id,
    this.product,
    this.category,
    this.subcategory,
    this.styles,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  Datum copyWith({
    String? id,
    String? product,
    String? category,
    String? subcategory,
    List<Style>? styles,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) =>
      Datum(
        id: id ?? this.id,
        product: product ?? this.product,
        category: category ?? this.category,
        subcategory: subcategory ?? this.subcategory,
        styles: styles ?? this.styles,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        v: v ?? this.v,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        product: json["product"],
        category: json["category"],
        subcategory: json["subcategory"],
        styles: json["styles"] == null
            ? []
            : List<Style>.from(json["styles"]!.map((x) => Style.fromJson(x))),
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
        "product": product,
        "category": category,
        "subcategory": subcategory,
        "styles": styles == null
            ? []
            : List<dynamic>.from(styles!.map((x) => x.toJson())),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Style {
  String? catStyleName;
  String? catStyleNumber;
  bool? flag;
  List<dynamic>? storesIdentities;
  String? id;
  String? styleImage;

  Style({
    this.catStyleName,
    this.catStyleNumber,
    this.flag,
    this.storesIdentities,
    this.id,
    this.styleImage,
  });

  Style copyWith({
    String? catStyleName,
    String? catStyleNumber,
    bool? flag,
    List<dynamic>? storesIdentities,
    String? id,
    String? styleImage,
  }) =>
      Style(
        catStyleName: catStyleName ?? this.catStyleName,
        catStyleNumber: catStyleNumber ?? this.catStyleNumber,
        flag: flag ?? this.flag,
        storesIdentities: storesIdentities ?? this.storesIdentities,
        id: id ?? this.id,
        styleImage: styleImage ?? this.styleImage,
      );

  factory Style.fromRawJson(String str) => Style.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Style.fromJson(Map<String, dynamic> json) => Style(
        catStyleName: json["catStyleName"],
        catStyleNumber: json["catStyleNumber"],
        flag: json["flag"],
        storesIdentities: json["storesIdentities"] == null
            ? []
            : List<dynamic>.from(json["storesIdentities"]!.map((x) => x)),
        id: json["_id"],
        styleImage: json["styleImage"],
      );

  Map<String, dynamic> toJson() => {
        "catStyleName": catStyleName,
        "catStyleNumber": catStyleNumber,
        "flag": flag,
        "storesIdentities": storesIdentities == null
            ? []
            : List<dynamic>.from(storesIdentities!.map((x) => x)),
        "_id": id,
        "styleImage": styleImage,
      };
}
